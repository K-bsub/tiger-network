# =============================================================================
# check_dois.R
# Task 21.5, rc1 (2026-12-03): check each DOI in docs/references.md at its
# registry. Not a pipeline stage. It reads only docs/references.md and writes
# no file. Run from the project root (renv active):
#   Rscript scripts/check_dois.R
# Optional: set the environment variable CROSSREF_MAILTO to an e-mail address
# to use the Crossref "polite" pool. The script works without it.
# For each DOI it prints one line: the line(s) in references.md, where the
# DOI was found (doi.org link, "DOI" text, inside another URL, plain text),
# the registry (Crossref, DataCite, another agency, not found), year, first
# author, title, journal or publisher, volume(issue) or version, pages or
# article number, type, and each notice (retraction, correction, expression
# of concern, withdrawal; "is-preprint-of" for a preprint). Console text only:
# DOIs, titles and notices, for the chat.
# Requests: one to three for each DOI, with PAUSE_S seconds between them
# (about 2 to 3 minutes for about 90 DOIs).
# =============================================================================
library(here)

REFS      <- here("docs", "references.md")
CR_BASE   <- "https://api.crossref.org/works/"
DC_BASE   <- "https://api.datacite.org/dois/"
HDL_BASE  <- "https://doi.org/api/handles/"
PAUSE_S   <- 0.5
MAILTO    <- Sys.getenv("CROSSREF_MAILTO", "")
UA        <- paste0("tiger-network/check_dois.R (R ", getRversion(), ")",
                    if (nzchar(MAILTO)) paste0("; mailto:", MAILTO) else "")
NOTICE_RX <- "retract|withdraw|concern|correct|erratum|corrigendum|removal"
TITLE_RX  <- paste0("^\\s*(retracted|retraction|withdrawn|withdrawal|",
                    "expression of concern|correction|erratum|corrigendum)\\b")

# ---- helpers -----------------------------------------------------------------
count_chr <- function(x, ch) {
  lengths(regmatches(x, gregexpr(ch, x, fixed = TRUE)))
}

# Remove punctuation that ends the sentence or the Markdown, not the DOI.
clean_doi <- function(x) {
  repeat {
    y <- sub("[.,;:*]+$", "", x)
    if (endsWith(y, ")") && count_chr(y, "(") < count_chr(y, ")"))
      y <- substr(y, 1L, nchar(y) - 1L)
    if (endsWith(y, "]") && count_chr(y, "[") < count_chr(y, "]"))
      y <- substr(y, 1L, nchar(y) - 1L)
    if (identical(y, x)) return(y)
    x <- y
  }
}

# Encode each part of the DOI; keep the slashes.
enc_doi <- function(doi) {
  parts <- strsplit(doi, "/", fixed = TRUE)[[1]]
  paste(vapply(parts, URLencode, character(1), reserved = TRUE),
        collapse = "/")
}

or_empty <- function(x) {
  if (is.null(x)) "" else paste(unlist(x), collapse = " ")
}
first <- function(x) if (length(x)) or_empty(x[[1]]) else ""

extract_dois <- function(lines) {
  pat <- "10\\.[0-9]{4,9}/[^[:space:]\"<>`]+"
  out <- list()
  for (i in seq_along(lines)) {
    m <- gregexpr(pat, lines[i], perl = TRUE)[[1]]
    if (m[1] == -1L) next
    len <- attr(m, "match.length")
    for (k in seq_along(m)) {
      raw    <- substr(lines[i], m[k], m[k] + len[k] - 1L)
      before <- substr(lines[i], max(1L, m[k] - 25L), m[k] - 1L)
      src <- if (grepl("doi\\.org/$", before, ignore.case = TRUE)) "doi.org"
             else if (grepl("doi:?\\s*$", before, ignore.case = TRUE)) "doi"
             else if (grepl("/$", before)) "url"
             else "text"
      out[[length(out) + 1L]] <- data.frame(
        line = i, doi = clean_doi(raw), src = src, stringsAsFactors = FALSE)
    }
  }
  if (!length(out)) stop("No DOI found in ", REFS, call. = FALSE)
  d <- do.call(rbind, out)
  d$key <- tolower(d$doi)
  # A match inside a URL that only extends a DOI found elsewhere
  # (for example "<doi>.full.pdf") is not a separate DOI.
  bk   <- unique(d$key[d$src != "url"])
  cand <- c(paste0(bk, "."), paste0(bk, "/"))
  ext  <- d$src == "url" &
          vapply(d$key, function(k) any(startsWith(k, cand)), logical(1))
  d    <- d[!ext, , drop = FALSE]
  keys <- unique(d$key)
  join <- function(col, sep) {
    vapply(keys, function(k) paste(unique(d[[col]][d$key == k]),
                                   collapse = sep), character(1))
  }
  data.frame(doi   = d$doi[match(keys, d$key)],
             lines = join("line", ","),
             src   = join("src", "+"),
             stringsAsFactors = FALSE, row.names = NULL)
}

http_get <- function(url) {
  h <- curl::new_handle(useragent = UA, timeout = 30, followlocation = TRUE)
  for (attempt in 1:3) {
    r <- tryCatch(curl::curl_fetch_memory(url, handle = h),
                  error = function(e) e)
    if (inherits(r, "error")) {
      if (attempt == 3)
        return(list(status = NA_integer_, body = conditionMessage(r)))
      Sys.sleep(5 * attempt)
      next
    }
    if (r$status_code %in% c(429L, 503L) && attempt < 3) {
      Sys.sleep(10 * attempt)
      next
    }
    body <- rawToChar(r$content)
    Encoding(body) <- "UTF-8"
    return(list(status = r$status_code, body = body))
  }
}

parse_crossref <- function(body) {
  m  <- jsonlite::fromJSON(body, simplifyVector = FALSE)$message
  dp <- m$issued$`date-parts`
  year <- if (length(dp) && length(dp[[1]]) && !is.null(dp[[1]][[1]]))
    as.character(dp[[1]][[1]]) else ""
  au <- m$author
  a1 <- if (length(au)) {
    if (!is.null(au[[1]]$family)) au[[1]]$family else or_empty(au[[1]]$name)
  } else ""
  if (length(au) > 1) a1 <- paste0(a1, " +", length(au) - 1)
  title <- first(m$title)
  if (length(m$subtitle) && nzchar(first(m$subtitle)))
    title <- paste0(title, ": ", first(m$subtitle))
  iss   <- or_empty(m$issue)
  vi    <- paste0(or_empty(m$volume),
                  if (nzchar(iss)) paste0("(", iss, ")") else "")
  pages <- if (!is.null(m$page)) or_empty(m$page)
           else or_empty(m$`article-number`)
  notes <- character(0)
  for (u in m$`updated-by`) {
    srcu  <- if (!is.null(u$source)) paste0("[", u$source, "]") else ""
    notes <- c(notes, trimws(paste("updated-by", or_empty(u$type),
                                   or_empty(u$DOI), srcu)))
  }
  for (u in m$`update-to`)
    notes <- c(notes, paste("update-to", or_empty(u$type), or_empty(u$DOI)))
  rel <- m$relation
  for (nm in names(rel)) {
    if (grepl(NOTICE_RX, nm) || nm == "is-preprint-of")
      for (x in rel[[nm]]) notes <- c(notes, paste(nm, or_empty(x$id)))
  }
  if (grepl(TITLE_RX, title, ignore.case = TRUE, perl = TRUE))
    notes <- c(notes, "the title marks a notice")
  list(year = year, author = a1, title = title,
       venue = first(m$`container-title`), vi = vi, pages = pages,
       type = or_empty(m$type), notes = notes)
}

parse_datacite <- function(body) {
  a  <- jsonlite::fromJSON(body, simplifyVector = FALSE)$data$attributes
  cr <- a$creators
  a1 <- if (length(cr)) {
    if (!is.null(cr[[1]]$familyName)) cr[[1]]$familyName
    else or_empty(cr[[1]]$name)
  } else ""
  if (length(cr) > 1) a1 <- paste0(a1, " +", length(cr) - 1)
  pub <- if (is.list(a$publisher)) or_empty(a$publisher$name)
         else or_empty(a$publisher)
  ver <- or_empty(a$version)
  notes <- character(0)
  for (r in a$relatedIdentifiers) {
    rt <- or_empty(r$relationType)
    if (rt %in% c("IsObsoletedBy", "IsPreviousVersionOf"))
      notes <- c(notes, paste(rt, or_empty(r$relatedIdentifier)))
  }
  list(year   = or_empty(a$publicationYear), author = a1,
       title  = if (length(a$titles)) or_empty(a$titles[[1]]$title) else "",
       venue  = pub,
       vi     = if (nzchar(ver)) paste0("v", sub("^[vV]", "", ver)) else "",
       pages  = "", type = or_empty(a$types$resourceTypeGeneral),
       notes  = notes)
}

handle_exists <- function(doi) {
  r <- http_get(paste0(HDL_BASE, enc_doi(doi)))
  if (is.na(r$status)) return(NA)
  j <- tryCatch(jsonlite::fromJSON(r$body), error = function(e) NULL)
  if (is.null(j) || is.null(j$responseCode)) return(NA)
  isTRUE(j$responseCode == 1)
}

empty_rec <- function() {
  list(year = "", author = "", title = "", venue = "", vi = "", pages = "",
       type = "", notes = character(0))
}

check_one <- function(doi) {
  q <- if (nzchar(MAILTO))
    paste0("?mailto=", URLencode(MAILTO, reserved = TRUE)) else ""
  r <- http_get(paste0(CR_BASE, enc_doi(doi), q))
  Sys.sleep(PAUSE_S)
  if (isTRUE(r$status == 200L)) {
    rec <- tryCatch(parse_crossref(r$body), error = function(e) NULL)
    if (!is.null(rec)) return(c(list(reg = "Crossref"), rec))
  }
  cr_note <- if (is.na(r$status)) "Crossref: no answer"
             else if (r$status != 404L) paste("Crossref: HTTP", r$status)
             else ""
  r2 <- http_get(paste0(DC_BASE, enc_doi(doi)))
  Sys.sleep(PAUSE_S)
  if (isTRUE(r2$status == 200L)) {
    rec <- tryCatch(parse_datacite(r2$body), error = function(e) NULL)
    if (!is.null(rec)) {
      if (nzchar(cr_note)) rec$notes <- c(rec$notes, cr_note)
      return(c(list(reg = "DataCite"), rec))
    }
  }
  ex <- handle_exists(doi)
  Sys.sleep(PAUSE_S)
  rec <- empty_rec()
  if (nzchar(cr_note)) rec$notes <- cr_note
  reg <- if (isTRUE(ex)) "other agency (exists)"
         else if (identical(ex, FALSE)) "NOT FOUND"
         else "ERROR (no answer)"
  c(list(reg = reg), rec)
}

# ---- main --------------------------------------------------------------------
main <- function() {
  d <- extract_dois(readLines(REFS, encoding = "UTF-8", warn = FALSE))
  cat(sprintf("check_dois.R | %s | %d DOIs in docs/references.md | %s\n",
              format(Sys.time(), "%Y-%m-%d %H:%M"), nrow(d),
              if (nzchar(MAILTO)) "mailto set" else "mailto not set"))
  cat("[n] doi L<lines> (<where>) | registry | year | first author | title |",
      "journal or publisher | vol(issue) pages | type | notices\n")
  fmt <- paste("[%02d] %s L%s (%s) | %s | %s | %s | %s | %s | %s %s | %s |",
               "notices: %s\n")
  res <- vector("list", nrow(d))
  for (i in seq_len(nrow(d))) {
    x <- check_one(d$doi[i])
    res[[i]] <- x
    nts <- if (length(x$notes)) paste(x$notes, collapse = "; ") else "none"
    cat(sprintf(fmt, i, d$doi[i], d$lines[i], d$src[i], x$reg, x$year,
                x$author, x$title, x$venue, x$vi, x$pages, x$type, nts))
    flush.console()
  }
  reg <- vapply(res, `[[`, character(1), "reg")
  cat("\nSUMMARY\n")
  print(table(registry = reg))
  has_note <- vapply(res, function(x) length(x$notes) > 0, logical(1))
  cat("\nDOIs with a notice:", if (any(has_note)) "" else "none", "\n")
  for (i in which(has_note))
    cat(sprintf("  %s (L%s): %s\n", d$doi[i], d$lines[i],
                paste(res[[i]]$notes, collapse = "; ")))
  ok  <- c("Crossref", "DataCite", "other agency (exists)")
  bad <- which(!reg %in% ok)
  cat("\nDOIs not found or with no answer:",
      if (length(bad)) "" else "none", "\n")
  for (i in bad)
    cat(sprintf("  %s (L%s, found as: %s): %s\n",
                d$doi[i], d$lines[i], d$src[i], reg[i]))
  invisible(res)
}

if (sys.nframe() == 0L) main()
