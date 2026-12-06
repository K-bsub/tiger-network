# =============================================================================
# 00_functions_site.R
# The site functions of Decision 28 (2026-11-21) for Stage 4, Week 18.
# scripts/11_build_site.R sources this file (process choice f1 of task 18.4).
# The settings are the SITE_* values of R/00_config.R; no value of the
# analysis is written here as a literal.
#
# Task 18.5 (2026-11-21): STEP 18.1 — the copies, the table files and the
# publish check before each write (Decision 28 points 1, 2, 6 and 8;
# process choices n1, l1, w2, d1, t1, h1 of task 18.4).
#   site_check_config()     the SITE_* block: a named list of TRUE/FALSE
#   site_path()             a path in site/ from its parts
#   site_read_table()       a committed CSV file, each field as text
#   site_fmt_values()       the numbers of a table on a page (d1)
#   site_md_escape()        the text of a cell for a pipe table
#   site_md_table()         a pipe table (the lines), in a responsive div
#   site_table_block()      the lines of an include file: the table and the
#                           link to the full CSV file
#   site_links_block()      the lines of the link list of a page
#   site_links_all()        the lines of the list of all committed tables
#   site_shift_headings()   each Markdown heading down by n levels
#   site_check_suppressed() the check of Decision 22 point 9 on a page table
#   site_scan_files()       the files in site/ that the check refuses
#   site_page_refs()        the figures, the images, the frames, the
#                           include files and the {{< var >}} keys that a
#                           page holds
#   site_write_if_changed() write lines only if the file differs
#   site_copy_if_changed()  copy a file only if the copy differs (MD5)
#   site_self_test()        the hand-made case of STEP 18.1 (h1)
# Task 19.3 (2026-11-26; Decision 29; ck1 and vy1 of task 19.2):
#   site_vars_growth()      the numbers (and two lists of names, mb1) of the
#                           captions of fig_01 and fig_02
#                           from tbl_01 and tbl_02 (text)
#   site_variables_lines()  the lines of site/_variables.yml
#   (changed) site_check_config(), site_scan_files(), site_page_refs()
# Task 20.2 (2026-11-28; vy1; task 20.1):
#   site_vars_fig03()       the numbers and the lists of names of the caption
#                           of fig_03, from tbl_01, tbl_03, tbl_03b, tbl_13
#                           and tbl_14_pinch_variant_comparison (text)
# Task 20.3 (2026-11-28; vy1; ca1 of task 20.3):
#   site_doi()              a GBIF DOI from the notes of tbl_00
#   site_vars_fig04()       the numbers of the captions of fig_04 and fig_05
#                           (tbl_16_sdm_*, tbl_00; SDM_CELL_AREA_KM2)
#   site_vars_fig06()       the numbers of the caption of fig_06 (tbl_18,
#                           tbl_00)
# Task 20.4 (2026-11-29; vy1; nz1 of task 20.4):
#   site_vars_fig07()       the numbers of the captions of fig_07 and fig_08
#                           (tbl_19_sdmres_compare, _compare_summary, _pairs,
#                           _qa)
# A8 of task 21.2 (2026-12-05):
#   site_vars_text()        the keys of the sentences of the page texts (the
#                           growth by landscape complex, the sets and the
#                           pendant nodes, the cleaning count, the pair rule)
# Task 21.5 (2026-12-04; rl2 with rg1, uv1 and rf1 of task 21.5):
#   site_refs_parse()       the entries of docs/references.md: the tag, the
#                           note (verified or not), the citation, the DOI
#   site_refs_fold(), site_refs_sort_key()   the sort key of a citation
#   site_refs_select()      the listed works: verified, not dup, in order
#   site_refs_autolink()    a web address as a link of Markdown
#   site_refs_lines()       the lines of site/tables/_references.md
#   site_vars_refs()        the keys refs.n_listed and refs.n_not_verified
#   site_refs_check()       the guards of the list
# Tasks 21.5 and 21.6 (2026-12-04), STEP 18.2: site_qa_section_items(),
#   site_qa_yml_value() (check n, rl2), site_qa_note_count() (check o, dn1);
#   (changed) site_qa_page() gives the text of the bold elements
#
# SENSITIVE DATA (docs/sensitive-data-policy.md; Decision 28 point 8): the
# functions read committed outputs only (outputs/figures, outputs/tables).
# No function reads a file under data/. A table on a page passes
# assert_publishable_table() (R/00_functions_sensitive.R) before it is
# written. The functions print nothing; the script prints names and counts.
# =============================================================================

# ---- The SITE_* block --------------------------------------------------------
site_check_config <- function() {
  pages <- names(SITE_PAGES)
  tp <- vapply(SITE_TABLES_PAGE, function(x) x$page, character(1))
  list(
    "SITE_PAGES: named, unique keys and files, each file a .qmd" =
      !is.null(pages) && !anyDuplicated(pages) &&
      !anyDuplicated(SITE_PAGES) && all(grepl("\\.qmd$", SITE_PAGES)),
    "SITE_FIGURES: unique files; each page a key of SITE_PAGES; kind chart or map" =
      !anyDuplicated(SITE_FIGURES$file) &&
      all(SITE_FIGURES$page %in% pages) &&
      all(SITE_FIGURES$kind %in% c("chart", "map")),
    "SITE_FIGURES: no file name holds 'tiger'" =
      !any(grepl("tiger", SITE_FIGURES$file, ignore.case = TRUE)),
    "SITE_TABLES_PAGE: named; each page a key; each has columns" =
      !is.null(names(SITE_TABLES_PAGE)) && all(tp %in% pages) &&
      all(vapply(SITE_TABLES_PAGE, function(x) length(x$columns) > 0,
                 logical(1))),
    "SITE_TABLES_LINK: unique names; each page a key; not also on a page" =
      !anyDuplicated(SITE_TABLES_LINK$name) &&
      all(SITE_TABLES_LINK$page %in% pages) &&
      !any(SITE_TABLES_LINK$name %in% names(SITE_TABLES_PAGE)),
    "SITE_NOTES: each page a key" = all(SITE_NOTES$page %in% pages),
    "SITE_SUPPRESSED_TABLES: each is a table on a page" =
      all(SITE_SUPPRESSED_TABLES %in% names(SITE_TABLES_PAGE)),
    "SITE_TABLE_MAX_ROWS and SITE_SIGNIF: whole numbers above 0" =
      SITE_TABLE_MAX_ROWS >= 1 && SITE_SIGNIF >= 1 &&
      SITE_TABLE_MAX_ROWS == round(SITE_TABLE_MAX_ROWS) &&
      SITE_SIGNIF == round(SITE_SIGNIF),
    "SITE_REPO_URL: an https URL with no trailing slash" =
      grepl("^https://", SITE_REPO_URL) && !grepl("/$", SITE_REPO_URL),
    "SITE_MAPS: unique files, each figure on SITE_FIGURES (Decision 29; ck1)" =
      !anyDuplicated(SITE_MAPS$file) &&
      all(SITE_MAPS$figure %in% SITE_FIGURES$file) &&
      all(grepl("\\.html$", SITE_MAPS$file)),
    "SITE_VARIABLES_FILE: a .yml file at the top of site/ (vy1)" =
      grepl("^_[a-z_]+\\.yml$", SITE_VARIABLES_FILE),
    "SITE_BANNED_EXT holds csv, gpkg, tif and rds" =
      all(c("csv", "gpkg", "tif", "rds") %in% SITE_BANNED_EXT),
    "task 20.5: the frame class, the loading and the patterns are texts; SITE_QA_MAX_SITE_BYTES above 0 (fa1, pz1)" =
      all(vapply(list(SITE_QA_FRAME_CLASS, SITE_QA_FRAME_LOADING,
                      SITE_QA_CHART_STYLE_RE, SITE_QA_RULE_RE),
                 function(x) is.character(x) && length(x) == 1L && nzchar(x),
                 logical(1))) &&
      is.numeric(SITE_QA_MAX_SITE_BYTES) && SITE_QA_MAX_SITE_BYTES > 0
  )
}

# A path in site/ from its parts (site_dir: DIR_SITE, or a test folder).
site_path <- function(site_dir, ...) file.path(site_dir, ...)

# ---- Read and format ------------------------------------------------------------
# A committed CSV file with each field as text: "NA" is NA; an empty field
# stays ""; "<3" stays "<3". The column names are kept as they are.
site_read_table <- function(path) {
  if (!file.exists(path)) {
    stop("site_read_table(): file not found: ", path, call. = FALSE)
  }
  utils::read.csv(path, colClasses = "character", na.strings = "NA",
                  check.names = FALSE, stringsAsFactors = FALSE,
                  encoding = "UTF-8")
}

# The numbers of a table on a page (d1 of task 18.4). x: a character vector.
# A value that is a number: a whole number stays a whole number; another
# number gets `signif` significant digits, with no exponent. NA -> "NA". A
# value that is not a number (text, TRUE, FALSE, "<3", "") stays as it is.
site_fmt_values <- function(x, signif = SITE_SIGNIF) {
  out <- ifelse(is.na(x), "NA", x)
  num <- suppressWarnings(as.numeric(x))
  is_num <- !is.na(x) & !is.na(num) & is.finite(num) &
    !toupper(trimws(x)) %in% c("TRUE", "FALSE")
  for (i in which(is_num)) {
    v <- num[i]
    out[i] <- if (v == round(v)) {
      format(round(v), scientific = FALSE, trim = TRUE)
    } else {
      format(signif(v, signif), scientific = FALSE, trim = TRUE,
             drop0trailing = TRUE)
    }
  }
  out
}

# The text of a cell for a pipe table: no line break, "|" escaped.
site_md_escape <- function(x) {
  x <- gsub("[\r\n]+", " ", x)
  gsub("|", "\\|", x, fixed = TRUE)
}

# A pipe table from a data frame of text (already formatted). A column is
# right-aligned if each value that is not "NA" or "" is a number. The table
# is in a div of the class table-responsive (a wide table scrolls on a
# narrow screen). Returns the lines.
site_md_table <- function(df) {
  nm <- names(df)
  right <- vapply(df, function(v) {
    w <- v[!v %in% c("NA", "")]
    length(w) > 0 && all(!is.na(suppressWarnings(as.numeric(w))))
  }, logical(1))
  head <- paste0("| ", paste(site_md_escape(nm), collapse = " | "), " |")
  sep <- paste0("|", paste(ifelse(right, "---:", ":---"), collapse = "|"), "|")
  rows <- vapply(seq_len(nrow(df)), function(i) {
    paste0("| ", paste(site_md_escape(unlist(df[i, ], use.names = FALSE)),
                       collapse = " | "), " |")
  }, character(1))
  c("::: {.table-responsive}", "", head, sep, rows, "", ":::")
}

# The lines of the include file of a table on a page: the table, then the
# line with the counts and the link to the full CSV file.
site_table_block <- function(df_shown, name, n_cols_all, repo_url) {
  url <- paste0(repo_url, "/outputs/tables/", name, ".csv")
  c(site_md_table(df_shown), "",
    paste0("Rows: ", nrow(df_shown), ". Columns shown: ", ncol(df_shown),
           " of ", n_cols_all, ". Full table: [`", name, ".csv`](", url, ")."),
    "")
}

# The lines of the link list of a page: one item per table, with its rows.
# links: a data frame with name and rows.
site_links_block <- function(links, repo_url) {
  c(vapply(seq_len(nrow(links)), function(i) {
    paste0("- [`", links$name[i], ".csv`](", repo_url, "/outputs/tables/",
           links$name[i], ".csv) \u2014 ", format(links$rows[i], big.mark = ","),
           " rows")
  }, character(1)), "")
}

# The lines of the list of all committed tables: files, a character vector
# of file names in outputs/tables/ (sorted here in byte order, so that the
# file is the same in each locale).
site_links_all <- function(files, repo_url) {
  files <- sort(files, method = "radix")   # byte order in each locale
  c(paste0("Files: ", length(files), "."), "",
    paste0("- [`", files, "`](", repo_url, "/outputs/tables/", files, ")"),
    "")
}

# Each Markdown heading ("#" to "######" at the start of a line, then a
# space) goes down by n levels, to at most 6.
site_shift_headings <- function(lines, n = SITE_NOTES_HEADING_SHIFT) {
  hit <- grepl("^#{1,6} ", lines)
  for (i in which(hit)) {
    k <- attr(regexpr("^#+", lines[i]), "match.length")
    lines[i] <- paste0(strrep("#", min(6L, k + n)), substring(lines[i], k + 1))
  }
  lines
}

# ---- The checks ------------------------------------------------------------------
# Decision 22 point 9 on a table on a page. csv: the table as read (text);
# shown: the formatted table of the page (the same rows, the shown columns).
# Returns a named list of TRUE/FALSE.
site_check_suppressed <- function(csv, shown, mark = SITE_SUPPRESSED_MARK,
                                  cols_pattern = SITE_SUPPRESSED_COLS) {
  cols <- names(shown)
  in_csv <- vapply(cols, function(cn) sum(csv[[cn]] %in% mark), numeric(1))
  in_page <- vapply(cols, function(cn) sum(shown[[cn]] %in% mark),
                    numeric(1))
  kept <- all(vapply(cols, function(cn) {
    identical(which(csv[[cn]] %in% mark), which(shown[[cn]] %in% mark))
  }, logical(1)))
  sup_cols <- grep(cols_pattern, cols, value = TRUE)
  no_small <- all(vapply(sup_cols, function(cn) {
    !any(shown[[cn]] %in% c("1", "2"))
  }, logical(1)))
  list(
    "the same rows as the CSV file (no total row)" =
      nrow(shown) == nrow(csv),
    "each mark of the CSV file stays in its row" =
      kept && sum(in_csv) == sum(in_page),
    "no shown count column holds 1 or 2" = no_small
  )
}

# The files in site_dir that the check refuses (Decision 28 point 8): a
# banned file type, or a widget file that is not on the allow-list (the
# files of SITE_MAPS in site/widgets/; Decision 29, ck1 of task 19.2). The
# render folders are not read. Returns the paths relative to site_dir.
site_scan_files <- function(site_dir, banned = SITE_BANNED_EXT,
                            allowed = file.path(SITE_WIDGET_DIR, SITE_MAPS$file),
                            widget_ext = SITE_WIDGET_EXT,
                            skip = SITE_SKIP_DIRS) {
  f <- list.files(site_dir, recursive = TRUE, all.files = TRUE,
                  include.dirs = FALSE)
  top <- sub("/.*$", "", f)
  f <- f[!top %in% skip & !grepl("(^|/)(_site|\\.quarto|site_libs)/", f)]
  ext <- tolower(tools::file_ext(f))
  bad <- ext %in% banned | (ext %in% widget_ext & !f %in% allowed)
  f[bad]
}

# The references that a page holds; the HTML comments are not read.
# Returns a list:
#   figures  : each file of SITE_FIG_DIR in a link or an image, `](figures/x)`
#   images   : each file of SITE_FIG_DIR in an image, `![...](figures/x)`
#   frames   : each file of SITE_WIDGET_DIR in a frame, `<iframe src="widgets/x"`
#   includes : each file of SITE_TABLE_DIR in an include shortcode
#   vars     : each key of a var shortcode, `{{< var a.b >}}`
site_page_refs <- function(page_path, fig_dir = SITE_FIG_DIR,
                           table_dir = SITE_TABLE_DIR,
                           widget_dir = SITE_WIDGET_DIR) {
  txt <- readLines(page_path, warn = FALSE, encoding = "UTF-8")
  txt <- paste(txt, collapse = "\n")
  txt <- gsub("(?s)<!--.*?-->", "", txt, perl = TRUE)
  grab <- function(re) {
    m <- regmatches(txt, gregexpr(re, txt, perl = TRUE))[[1]]
    if (length(m) == 0) return(character(0))
    sub(re, "\\1", m, perl = TRUE)
  }
  list(
    figures  = grab(paste0("\\]\\(", fig_dir, "/([^)\\s]+)\\)")),
    images   = grab(paste0("!\\[[^\\]]*\\]\\(", fig_dir, "/([^)\\s]+)\\)")),
    frames   = grab(paste0("<iframe[^>]*\\ssrc=\"", widget_dir, "/([^\"]+)\"")),
    includes = grab(paste0("\\{\\{< include ", table_dir, "/([^ ]+) >\\}\\}")),
    vars     = grab("\\{\\{< var ([A-Za-z0-9_.]+) >\\}\\}"))
}

# ---- The numbers of the captions (vy1 of task 19.2) ----------------------------------
# The keys and the values (text, with a thousands mark) of the captions of
# fig_01 and fig_02, from the committed tables only.
#   t01    : tbl_01_reserve_growth.csv as text (site_read_table())
#   t02    : tbl_02_regional_rollup.csv as text
#   t07    : tbl_07_census_join_check.csv as text (unit_name,
#            geometry_present) (mb1, task 19.3)
#   metric : SITE_VARS_METRIC (the metric of fig_01)
#   rounds : CENSUS_SERIES_YEARS
# Returns a named character vector; the names are the keys ("fig01.n_ranked").
# A list of names is in byte order, ", " between names, or "none".
#   fig01.no_panel    the reserves with no value in a landscape complex with
#                     no reserve with a value (the chart has no panel for
#                     that complex)
#   fig02.n_not_drawn, fig02.not_drawn   the reserves with no polygon
# It stops if the landscape rows and the state rows of tbl_02 give other
# totals (they must agree: scripts/05 STEP 7), or if geometry_present is not
# TRUE or FALSE.
site_vars_growth <- function(t01, t02, t07, metric = SITE_VARS_METRIC,
                             rounds = CENSUS_SERIES_YEARS) {
  names_or_none <- function(x) {
    if (length(x) == 0) "none" else paste(sort(x, method = "radix"),
                                          collapse = ", ")
  }
  num <- function(x) suppressWarnings(as.numeric(x))
  n <- function(x) format(x, big.mark = ",", scientific = FALSE, trim = TRUE)
  if (!metric %in% names(t01)) {
    stop("site_vars_growth(): tbl_01 has no column ", metric, call. = FALSE)
  }
  has_v <- !is.na(num(t01[[metric]]))
  n_ranked <- sum(has_v)
  no_panel <- t01$unit_name[!has_v & !t01$landscape_complex %in%
                              t01$landscape_complex[has_v]]
  gp <- toupper(t07$geometry_present)
  if (!all(c("unit_name", "geometry_present") %in% names(t07)) ||
      !all(gp %in% c("TRUE", "FALSE"))) {
    stop("site_vars_growth(): tbl_07 needs unit_name and a geometry_present ",
         "of TRUE or FALSE in each row.", call. = FALSE)
  }
  out <- c("fig01.n_reserves" = n(nrow(t01)),
           "fig01.n_ranked" = n(n_ranked),
           "fig01.n_not_ranked" = n(nrow(t01) - n_ranked),
           "fig01.no_panel" = names_or_none(no_panel),
           "fig02.n_not_drawn" = n(sum(gp == "FALSE")),
           "fig02.not_drawn" = names_or_none(t07$unit_name[gp == "FALSE"]))
  lc <- t02[t02$unit_level == "landscape_complex", , drop = FALSE]
  sr <- t02[t02$unit_level == "state", , drop = FALSE]
  for (yr in rounds) {
    pc <- paste0("pop_", yr); nc <- paste0("n_pop_", yr)
    if (!all(c(pc, nc) %in% names(t02))) {
      stop("site_vars_growth(): tbl_02 has no column ", pc, " or ", nc,
           call. = FALSE)
    }
    tot <- sum(num(lc[[pc]]), na.rm = TRUE)
    cnt <- sum(num(lc[[nc]]), na.rm = TRUE)
    if (tot != sum(num(sr[[pc]]), na.rm = TRUE) ||
        cnt != sum(num(sr[[nc]]), na.rm = TRUE)) {
      stop("site_vars_growth(): the landscape rows and the state rows of ",
           "tbl_02 give other totals for ", yr, ".", call. = FALSE)
    }
    out[paste0("fig02.total_", yr)] <- n(tot)
    out[paste0("fig02.n_", yr)] <- n(cnt)
  }
  out
}

# The keys and the values (text, with a thousands mark) of the caption of
# fig_03 (task 20.2, 2026-11-28; Decision 28 point 5; vy1), from the
# committed tables only.
#   t01  : tbl_01_reserve_growth.csv (the reserves: a reserve that is not in
#          tbl_03 is not in the network)
#   t03  : tbl_03_reserve_network.csv (one row for each network reserve)
#   t03b : tbl_03b_pinch_points.csv (one row for each pinch point)
#   t13  : tbl_13_network_links.csv (link_role, is_bridge)
#   t14p : tbl_14_pinch_variant_comparison.csv (tests, choice_label)
#   edge_roles : MAP_FIG03_EDGE_ROLES
# Returns a named character vector; the names are the keys ("fig03.n_nodes").
# A list of names is in byte order, ", " between names, or "none".
# It stops if a test of t14p has two labels.
site_vars_fig03 <- function(t01, t03, t03b, t13, t14p,
                            edge_roles = MAP_FIG03_EDGE_ROLES) {
  n <- function(x) format(x, big.mark = ",", scientific = FALSE, trim = TRUE)
  b <- function(v) toupper(trimws(v)) == "TRUE"
  names_or_none <- function(x) {
    if (length(x) == 0) "none" else paste(sort(x, method = "radix"),
                                          collapse = ", ")
  }
  ed <- t13[t13$link_role %in% edge_roles, , drop = FALSE]
  tier <- as.integer(t03b$pinch_tier)
  cell <- t03b$grid10_id
  per_cell <- table(cell)
  t1 <- table(t03b$state[tier == 1L])
  t1 <- t1[order(names(t1), method = "radix")]
  tests <- unique(t14p$tests)
  lab <- vapply(tests, function(z) {
    v <- unique(t14p$choice_label[t14p$tests == z])
    if (length(v) != 1L) {
      stop("site_vars_fig03(): the test ", z, " of tbl_14 has ", length(v),
           " labels.", call. = FALSE)
    }
    v
  }, character(1))
  c("fig03.n_nodes" = n(length(unique(t03$node_id))),
    "fig03.n_reserves" = n(nrow(t03)),
    "fig03.n_links" = n(nrow(ed)),
    "fig03.n_bridges" = n(sum(b(ed$is_bridge))),
    "fig03.n_linchpin_nodes" = n(length(unique(t03$node_id[b(t03$linchpin)]))),
    "fig03.n_pinch" = n(nrow(t03b)),
    "fig03.n_tier1" = n(sum(tier == 1L)),
    "fig03.n_tier2" = n(sum(tier == 2L)),
    "fig03.n_tier3" = n(sum(tier == 3L)),
    "fig03.n_cells10" = n(length(per_cell)),
    "fig03.n_cells10_two" = n(sum(per_cell > 1L)),
    "fig03.tier1_states" = if (length(t1) == 0) "none" else
      paste0(names(t1), " (", as.integer(t1), ")", collapse = ", "),
    "fig03.variants" = paste(paste(tests, lab), collapse = "; "),
    "fig03.not_in_network" = names_or_none(
      t01$unit_name[!t01$unit_id %in% t03$unit_id]))
}

# The GBIF DOI of a row of tbl_00_data_audit.csv (the text "DOI <doi>." in
# the column notes; task 20.3). It stops if the row or the DOI is not found.
site_doi <- function(t00, dataset_id) {
  nt <- t00$notes[t00$dataset_id == dataset_id]
  m <- regmatches(nt, regexpr("DOI 10\\.[0-9]+/[A-Za-z0-9._-]*[A-Za-z0-9]", nt))
  if (length(nt) != 1L || length(m) != 1L) {
    stop("site_doi(): no DOI for ", dataset_id, " in tbl_00.", call. = FALSE)
  }
  sub("^DOI ", "", m)
}

# The keys and the values of the captions of fig_04 and fig_05 (task 20.3,
# 2026-11-28; Decision 25 point 5; vy1), from the committed tables (text),
# and SDM_CELL_AREA_KM2 (ca1 of task 20.3: scripts/12 checks it against the
# model cells). A number that is not a whole number gets SITE_SIGNIF
# significant digits (d1 of task 18.4).
#   t00  : tbl_00_data_audit.csv (the GBIF DOIs)
#   t16c, t16v, t16s, t16p, t16r : tbl_16_sdm_counts, _cv, _sensitivity,
#          _prediction and _reserve_check
# Returns a named character vector ("fig04.n_model_cells", ...). It stops if
# a value is not in its table.
site_vars_fig04 <- function(t00, t16c, t16v, t16s, t16p, t16r,
                            area = SDM_CELL_AREA_KM2) {
  n <- function(x) format(as.numeric(x), big.mark = ",", scientific = FALSE,
                          trim = TRUE)
  one <- function(t, g, i, col = "value") {
    v <- t[[col]][t$group == g & t$item == i]
    if (length(v) != 1L || is.na(v)) {
      stop("site_vars_fig04(): no value ", g, " / ", i, call. = FALSE)
    }
    v
  }
  folds <- t16v$fold[grepl("^[0-9]+$", t16v$fold)]
  mean_row <- t16v[t16v$fold == "mean", , drop = FALSE]
  if (nrow(mean_row) != 1L || nrow(t16s) < 2L) {
    stop("site_vars_fig04(): tbl_16_sdm_cv needs one row mean; ",
         "tbl_16_sdm_sensitivity two runs.", call. = FALSE)
  }
  c("fig04.n_model_cells" = n(one(t16c, "grid", "model_cells")),
    "fig04.area_min" = n(area[["min"]]),
    "fig04.area_max" = n(area[["max"]]),
    "fig04.n_pres_cells" = n(one(t16c, "presence", "cells_model")),
    "fig04.n_bg_cells" = n(one(t16c, "background", "cells_model")),
    "fig04.overlap_1" = site_fmt_values(t16s$top_overlap[1]),
    "fig04.overlap_2" = site_fmt_values(t16s$top_overlap[2]),
    "fig04.n_folds" = n(length(folds)),
    "fig04.boyce" = site_fmt_values(mean_row$boyce),
    "fig04.auc" = site_fmt_values(mean_row$auc_test),
    "fig04.n_hatch" = n(one(t16p, "range", "cells_outside")),
    "fig04.r1_reading" = one(t16r, "r1", "result", "reading"),
    "fig04.r1_rho" = site_fmt_values(one(t16r, "r1", "rho")),
    "fig04.r1_n" = n(one(t16r, "r1", "n")),
    "fig04.r1_p" = site_fmt_values(one(t16r, "r1", "p_value")),
    "fig04.doi_tiger" = site_doi(t00, "gbif_occ"),
    "fig04.doi_mammals" = site_doi(t00, "gbif_effort"))
}

# The keys and the values of the caption of fig_06 (task 20.3; Decision 26
# point 7; vy1), from tbl_18_gistar.csv and tbl_00 (text).
#   gistar : the Gi* of the figure (GISTAR_PUB_FIG_GISTAR)
# The cold note (the PNG caption of scripts/09 STEP 16.2): if no cell is
# cold at the main band, the count of the cold cells at each QA band of a
# distance. Returns a named character vector ("fig06.n_hot", ...).
site_vars_fig06 <- function(t00, t18, gistar = GISTAR_PUB_FIG_GISTAR) {
  n <- function(x) format(as.numeric(x), big.mark = ",", scientific = FALSE,
                          trim = TRUE)
  one <- function(g, b, grp, i) {
    v <- t18$value[t18$gistar == g & t18$band == b & t18$group == grp &
                     t18$item == i]
    if (length(v) != 1L || is.na(v)) {
      stop("site_vars_fig06(): no value ", g, " / ", b, " / ", grp, " / ", i,
           call. = FALSE)
    }
    v
  }
  band_km <- one("all", "-", "settings", "band_km")
  main <- paste0("band", band_km, "_km")
  cls <- vapply(c("hot", "cold", "not_significant", "few_neighbours"),
                function(k) one(gistar, main, "class", k), character(1))
  qa <- setdiff(unique(t18$band[t18$gistar == gistar &
                                  t18$group == "qa_band"]), "-")
  share <- vapply(qa, function(b) {
    as.character(round(100 * as.numeric(one(gistar, b, "qa_band",
                                            "hot_same_class_share"))))
  }, character(1))
  band_txt <- function(b) {
    if (identical(b, "queen")) "the queen neighbors" else
      paste0("a band of ", sub("^band([0-9.]+)_km$", "\\1", b), " km")
  }
  qa_km <- qa[grepl("^band[0-9.]+_km$", qa)]
  cold_note <- if (as.numeric(cls[["cold"]]) == 0) {
    paste0("No cell is cold at ", band_km, " km; with ",
           paste(vapply(qa_km, function(b) {
             paste0(band_txt(b), " (QA), ", n(one(gistar, b, "class", "cold")),
                    " cells are cold")
           }, character(1)), collapse = "; with "), ".")
  } else ""
  c("fig06.n_model_cells" = n(one("all", "-", "settings", "model_cells")),
    "fig06.n_input_cells" = n(one(gistar, "-", "input", "cells_model")),
    "fig06.band_km" = n(band_km),
    "fig06.min_nb" = n(one("all", "-", "settings", "min_neighbours")),
    "fig06.nb_max" = n(one("all", main, "neighbours", "max")),
    "fig06.fdr_q" = site_fmt_values(one("all", "-", "settings", "fdr_q")),
    "fig06.n_hot" = n(cls[["hot"]]),
    "fig06.n_cold" = n(cls[["cold"]]),
    "fig06.n_not_sig" = n(cls[["not_significant"]]),
    "fig06.n_few" = n(cls[["few_neighbours"]]),
    "fig06.cold_note" = cold_note,
    "fig06.qa_shares" = paste(paste0(share, " % with ", vapply(qa, band_txt,
                                                               character(1))),
                              collapse = " and "),
    "fig06.doi_mammals" = site_doi(t00, "gbif_effort"))
}

# The keys and the values of the captions of fig_07 and fig_08 (task 20.4,
# 2026-11-29; Decision 27 point 10; vy1; nz1 of task 20.4), from the
# committed tables (text). The shared values (the model cells, the area,
# the hatch, the DOIs) are the keys fig04.*.
#   t19c, t19s, t19p, t19q : tbl_19_sdmres_compare, _compare_summary,
#                            _pairs and _qa
# Returns a named character vector ("fig07.n_s2", ...).
site_vars_fig07 <- function(t19c, t19s, t19p, t19q,
                            surface = "main", variant = "negexp8",
                            no_current_row = MAP_FIG07_NO_CURRENT_ROW) {
  n <- function(x) format(as.numeric(x), big.mark = ",", scientific = FALSE,
                          trim = TRUE)
  sm <- t19s[t19s$surface == surface, , drop = FALSE]
  sv <- t19s[t19s$surface == variant, , drop = FALSE]
  cm <- t19c[t19c$surface == surface, , drop = FALSE]
  if (nrow(sm) != 1L || nrow(sv) != 1L || nrow(cm) == 0) {
    stop("site_vars_fig07(): tbl_19_sdmres_compare_summary needs one row ",
         "for ", surface, " and for ", variant, ".", call. = FALSE)
  }
  v <- t19q$value[t19q$check == no_current_row]
  zero <- regmatches(v, regexpr("^[0-9,]+(?= cells?\\b)", v, perl = TRUE))
  if (length(v) != 1L || length(zero) != 1L) {
    stop("site_vars_fig07(): no count in the row \"", no_current_row,
         "\" of tbl_19_sdmres_qa.csv (nz1).", call. = FALSE)
  }
  n_c02 <- as.numeric(sm$contiguous_02_excluded)
  n_np <- as.numeric(sm$no_path_excluded)
  excluded <- paste0(
    if (n_c02 == 1) "1 pair with a Stage-2 path has" else
      paste(n(n_c02), "pairs with a Stage-2 path have"),
    " no path here: the two reserves share a 0.2\u00b0 cell.",
    if (n_np > 0) paste0(" ", n(n_np), if (n_np == 1) " pair has" else
      " pairs have", " no route through model cells.") else "")
  c("fig07.n_solved" = n(sum(t19p$surface == surface & t19p$status == "path")),
    "fig07.n_zero" = n(gsub(",", "", zero)),
    "fig07.n_s2" = n(sm$stage2_paths),
    "fig07.n_cmp" = n(sm$pairs_compared),
    "fig07.excluded" = excluded,
    "fig07.lab_main" = sm$label,
    "fig07.n_mat" = n(sum(toupper(trimws(cm$material_pair)) == "TRUE",
                          na.rm = TRUE)),
    "fig07.rho" = site_fmt_values(sm$spearman_rho),
    "fig07.lab_neg" = sv$label)
}

# ---- The keys of the page texts (A8 of task 21.2, 2026-12-05) --------------------------
#   t02   : tbl_02_regional_rollup (text): the rows of unit_level
#           "landscape_complex" and "state"
#   t03   : tbl_03_reserve_network (text): node_id, set_id, pendant
#   t15c  : tbl_15_occ_cleaning (text): set, step_order, records_in,
#           records_out
#   t19ps : tbl_19_sdmres_phase2_summary (text): group, item, surface, value,
#           reading
# Returns a named character vector (a thousands mark):
#   growth.change_total, growth.n_change   the sum of change_abs over the
#           landscape complexes, and of n_change_abs (the reserves with an
#           estimate at both ends of their own series)
#   growth.<p>_abs, growth.<p>_pct         for each prefix p of `regions`
#   fig03.n_sets, fig03.n_pendant          the sets of joined nodes, and the
#           pendant nodes (each node once)
#   fig04.n_raw, fig04.n_clean             the tiger records in India before
#           the cleaning rule (the first step, records_in) and after it (the
#           last step, records_out)
#   fig07.p2_label, fig07.p2_n_in, fig07.p2_n_pairs   the pair rule of
#           phase 2 on `surface`: the label, the pairs of Decision 17 among
#           the pairs of lowest effective resistance, and their number
# It stops if the landscape rows and the state rows give other sums of
# change_abs or n_change_abs, or the sum is not above 0 (the texts say
# "gained" and "grew"); a region of `regions` has no row or a change that is
# not above 0, or a landscape complex with a value is not in `regions` (the
# text names each complex with a value); a node has two rows with other values of set_id or pendant;
# the clean count is above the raw count; the label is not "agrees" or
# "differs" or does not agree with the value of label_agrees; the number of
# the lowest pairs is not the number of the pairs of Decision 17.
site_vars_text <- function(t02, t03, t15c, t19ps, regions = SITE_VARS_REGIONS,
                           surface = SITE_VARS_P2_SURFACE) {
  num <- function(x) suppressWarnings(as.numeric(x))
  fmt <- function(x) format(x, big.mark = ",", scientific = FALSE, trim = TRUE)
  halt <- function(...) stop("site_vars_text(): ", ..., call. = FALSE)
  lc <- t02[t02$unit_level == "landscape_complex", , drop = FALSE]
  st <- t02[t02$unit_level == "state", , drop = FALSE]
  tot <- c(lc = sum(num(lc$change_abs), na.rm = TRUE),
           st = sum(num(st$change_abs), na.rm = TRUE))
  nch <- c(lc = sum(num(lc$n_change_abs), na.rm = TRUE),
           st = sum(num(st$n_change_abs), na.rm = TRUE))
  if (nrow(lc) == 0 || tot[["lc"]] != tot[["st"]] || nch[["lc"]] != nch[["st"]] ||
      tot[["lc"]] <= 0) {
    halt("the landscape and the state rows of tbl_02 give other sums of ",
         "change_abs or n_change_abs, or the sum is not above 0.")
  }
  has_val <- lc$region[!is.na(num(lc$change_abs))]
  if (!all(has_val %in% regions)) {
    halt("a landscape complex with a value is not in SITE_VARS_REGIONS: ",
         paste(setdiff(has_val, regions), collapse = ", "), ".")
  }
  out <- c("growth.change_total" = fmt(tot[["lc"]]),
           "growth.n_change" = fmt(nch[["lc"]]))
  for (p in names(regions)) {
    r <- lc[lc$region == regions[[p]], , drop = FALSE]
    a <- num(r$change_abs); pc <- num(r$change_pct)
    if (nrow(r) != 1L || is.na(a) || is.na(pc) || a <= 0 || pc <= 0) {
      halt("the region ", regions[[p]], " needs one row with a change ",
           "above 0.")
    }
    out[paste0("growth.", p, "_abs")] <- fmt(a)
    out[paste0("growth.", p, "_pct")] <- site_fmt_values(r$change_pct)
  }
  nd <- unique(t03[!is.na(t03$node_id) & nzchar(t03$node_id),
                   c("node_id", "set_id", "pendant"), drop = FALSE])
  if (nrow(nd) == 0 || anyDuplicated(nd$node_id)) {
    halt("each node of tbl_03 needs one set_id and one pendant value.")
  }
  out["fig03.n_sets"] <- fmt(length(unique(nd$set_id[!is.na(nd$set_id)])))
  out["fig03.n_pendant"] <- fmt(sum(toupper(nd$pendant) == "TRUE",
                                    na.rm = TRUE))
  tg <- t15c[t15c$set == "tiger", , drop = FALSE]
  so <- num(tg$step_order)
  raw <- num(tg$records_in[so == min(so)])
  cln <- num(tg$records_out[so == max(so)])
  if (length(raw) != 1L || length(cln) != 1L || is.na(raw) || is.na(cln) ||
      cln > raw) {
    halt("tbl_15_occ_cleaning needs one first and one last step of the ",
         "tiger set, with records_out not above records_in.")
  }
  out["fig04.n_raw"] <- fmt(raw)
  out["fig04.n_clean"] <- fmt(cln)
  pr <- t19ps[t19ps$group == "pair_rule" & t19ps$surface == surface, ,
              drop = FALSE]
  one <- function(item) {
    v <- pr[pr$item == item, , drop = FALSE]
    if (nrow(v) != 1L) halt("no single row ", item, " of ", surface, ".")
    v
  }
  lab <- one("label_agrees")
  n_in <- num(one("decision17_in_lowest")$value)
  n_low <- num(one("lowest_pairs")$value)
  n_d17 <- num(t19ps$value[t19ps$group == "pairs" &
                             t19ps$item == "decision17_pairs"])
  ok_lab <- lab$reading %in% c("agrees", "differs") &&
    identical(lab$reading == "agrees", isTRUE(num(lab$value) == 1))
  if (!ok_lab || length(n_d17) != 1L || is.na(n_in) || is.na(n_low) ||
      !isTRUE(n_low == n_d17) || n_in > n_low) {
    halt("the pair rule of tbl_19_sdmres_phase2_summary: the label, or the ",
         "counts, do not agree.")
  }
  out["fig07.p2_label"] <- lab$reading
  out["fig07.p2_n_in"] <- fmt(n_in)
  out["fig07.p2_n_pairs"] <- fmt(n_low)
  out
}

# The lines of site/_variables.yml: one block for each first part of the
# keys, the keys in byte order, each value as a quoted text.
site_variables_lines <- function(vars) {
  if (is.null(names(vars)) || anyDuplicated(names(vars)) ||
      !all(grepl("^[a-z0-9_]+\\.[a-z0-9_]+$", names(vars)))) {
    stop("site_variables_lines(): each key must be unique, of the form ",
         "a.b (lower case, digits, _).", call. = FALSE)
  }
  vars <- vars[sort(names(vars), method = "radix")]
  grp <- sub("\\..*$", "", names(vars))
  key <- sub("^[^.]*\\.", "", names(vars))
  esc <- function(x) gsub("\"", "\\\\\"", gsub("\\\\", "\\\\\\\\", x))
  out <- c("# Written by scripts/11_build_site.R STEP 18.1 (vy1 of task 19.2) from",
           "# the committed tables and docs/references.md (rl2 of task 21.5).",
           "# Do not edit it by hand.")
  for (g in unique(grp)) {
    i <- which(grp == g)
    out <- c(out, paste0(g, ":"),
             paste0("  ", key[i], ": \"", esc(unname(vars[i])), "\""))
  }
  out
}

# ---- Write and copy ---------------------------------------------------------------
# Write lines (UTF-8, LF) to path only if the file does not exist or its
# content differs. Returns "written" or "same". A file that is the same
# keeps its time stamp (STEP 18.2 compares the time stamps).
site_write_if_changed <- function(lines, path) {
  # The comparison is on the bytes (UTF-8): a text with a non-ASCII
  # character and the same text read from the file have different encoding
  # marks in R, so identical() on the two strings is FALSE.
  new <- charToRaw(enc2utf8(paste0(paste(lines, collapse = "\n"), "\n")))
  if (file.exists(path)) {
    old <- readBin(path, "raw", n = file.info(path)$size)
    if (identical(old, new)) return("same")
  }
  dir.create(dirname(path), recursive = TRUE, showWarnings = FALSE)
  writeBin(new, path)
  "written"
}

# Copy src to dst only if dst does not exist or its MD5 differs; then check
# the MD5 of the copy. Returns "copied" or "same".
site_copy_if_changed <- function(src, dst) {
  if (!file.exists(src)) {
    stop("site_copy_if_changed(): file not found: ", src, call. = FALSE)
  }
  md5 <- function(p) unname(tools::md5sum(p))
  if (file.exists(dst) && identical(md5(src), md5(dst))) return("same")
  dir.create(dirname(dst), recursive = TRUE, showWarnings = FALSE)
  ok <- file.copy(src, dst, overwrite = TRUE)
  if (!ok || !identical(md5(src), md5(dst))) {
    stop("site_copy_if_changed(): the copy of ", basename(src),
         " differs from its source.", call. = FALSE)
  }
  "copied"
}

# ---- The reference list (task 21.5, 2026-12-04; rl2 with rg1, uv1, rf1) -------------
# The entries of docs/references.md. lines: the lines of the file. An entry
# is a paragraph (the lines between blank lines) that does not start with "#"
# or "*(" and that holds a note "Verified <date>" or "Not verified" (task
# 21.5: each entry has one). Returns a data frame, one row for each entry:
#   line     : the line of the file where the paragraph starts
#   tag      : the type of the tag line (SITE_REFS_TAG_RE) if it is the
#              first line of the paragraph, else NA
#   n_tags   : the count of the tag lines of the paragraph
#   status   : "verified", or "not verified" if the paragraph holds "Not
#              verified"
#   both     : TRUE if the paragraph holds the two kinds of note
#   citation : the text before the first note "*(" (and before a middle dot
#              just before it), the tag lines left out, on one line
#   doi      : the first DOI of the citation (after "doi.org/"), in lower
#              case, or NA
# The attribute "stray_tags" is the count of the tag lines in the paragraphs
# that are not entries.
site_refs_parse <- function(lines, tag_re = SITE_REFS_TAG_RE) {
  lines <- sub("\r$", "", lines)
  blank <- !nzchar(trimws(lines))
  start <- !blank & c(TRUE, blank[-length(blank)])
  pid <- cumsum(start)
  pid[blank] <- NA_integer_
  is_tag <- grepl(tag_re, lines, perl = TRUE)
  re_v <- "Verified\\s+[0-9]{4}-[0-9]{2}-[0-9]{2}"
  re_n <- "Not\\s+verified"
  rows <- list()
  stray <- 0L
  for (k in unique(pid[!is.na(pid)])) {
    idx <- which(pid %in% k)
    tg <- is_tag[idx]
    body <- lines[idx][!tg]
    txt <- paste(body, collapse = " ")
    first <- if (length(body) > 0) trimws(body[1]) else ""
    v <- grepl(re_v, txt, perl = TRUE)
    nv <- grepl(re_n, txt, perl = TRUE)
    if (!(v || nv) || startsWith(first, "#") || startsWith(first, "*(")) {
      stray <- stray + sum(tg)
      next
    }
    cut <- regexpr("\\s*(\u00b7\\s*)?\\*\\(", txt, perl = TRUE)
    cit <- if (cut > 0) substr(txt, 1, cut - 1) else txt
    cit <- trimws(gsub("\\s+", " ", cit, perl = TRUE))
    d <- regmatches(cit, regexpr("doi\\.org/10\\.[0-9]{4,9}/\\S+", cit,
                                 perl = TRUE))
    doi <- if (length(d) == 1L) {
      tolower(sub("[.,;)]+$", "", sub("^doi\\.org/", "", d)))
    } else NA_character_
    rows[[length(rows) + 1L]] <- data.frame(
      line = idx[1],
      tag = if (tg[1]) sub(tag_re, "\\1", lines[idx[1]], perl = TRUE) else
        NA_character_,
      n_tags = sum(tg), status = if (nv) "not verified" else "verified",
      both = v && nv, citation = cit, doi = doi, stringsAsFactors = FALSE)
  }
  out <- if (length(rows) > 0) do.call(rbind, rows) else
    data.frame(line = integer(0), tag = character(0), n_tags = integer(0),
               status = character(0), both = logical(0),
               citation = character(0), doi = character(0),
               stringsAsFactors = FALSE)
  attr(out, "stray_tags") <- stray
  out
}

# The letters of fold["from"] as the letters of fold["to"] (the sort key).
site_refs_fold <- function(x, fold = SITE_REFS_FOLD) {
  chartr(fold[["from"]], fold[["to"]], x)
}

# The sort key of a citation: the marks of Markdown and the quotes removed,
# the letters folded, lower case, each other character a space (ASCII only,
# so that the order in byte order is the same in each locale).
site_refs_sort_key <- function(x, fold = SITE_REFS_FOLD) {
  x <- gsub("[*`\"'\\\\]", "", x, perl = TRUE)
  x <- tolower(site_refs_fold(x, fold))
  trimws(gsub("[^a-z0-9]+", " ", x, perl = TRUE))
}

# The listed works (uv1, rg1): the verified entries with a type of groups (a
# tag "dup" is not listed), in the order of the groups; in each group in
# byte order of the sort key. Adds the column key.
site_refs_select <- function(refs, groups = SITE_REFS_GROUPS,
                             fold = SITE_REFS_FOLD) {
  sel <- refs[refs$status == "verified" & refs$tag %in% names(groups), ,
              drop = FALSE]
  sel$key <- site_refs_sort_key(sel$citation, fold)
  sel <- sel[order(match(sel$tag, names(groups)), sel$key,
                   method = "radix"), , drop = FALSE]
  rownames(sel) <- NULL
  sel
}

# Each web address of a text as an automatic link of Markdown, <address>. A
# full stop, a comma, a semicolon or a colon at the end of an address, and a
# ")" at the end with no "(" for it, stay outside the link.
site_refs_autolink <- function(x) {
  one <- function(s) {
    m <- gregexpr("https?://[^\\s<>]+", s, perl = TRUE)
    u <- regmatches(s, m)[[1]]
    if (length(u) == 0) return(s)
    fixed <- vapply(u, function(v) {
      tail <- ""
      repeat {
        last <- substring(v, nchar(v))
        n_open <- nchar(gsub("[^(]", "", v))
        n_close <- nchar(gsub("[^)]", "", v))
        if (last %in% c(".", ",", ";", ":") ||
            (last == ")" && n_close > n_open)) {
          tail <- paste0(last, tail)
          v <- substring(v, 1, nchar(v) - 1)
        } else break
      }
      paste0("<", v, ">", tail)
    }, character(1), USE.NAMES = FALSE)
    regmatches(s, m) <- list(fixed)
    s
  }
  vapply(x, one, character(1), USE.NAMES = FALSE)
}

# The lines of the include file of the list: for each group with a listed
# work, a heading with the label of the group, then one list item for each
# work. sel: from site_refs_select().
site_refs_lines <- function(sel, groups = SITE_REFS_GROUPS,
                            heading = SITE_REFS_HEADING) {
  out <- character(0)
  for (g in names(groups)) {
    i <- which(sel$tag == g)
    if (length(i) == 0) next
    out <- c(out, paste(heading, groups[[g]]), "",
             paste0("- ", site_refs_autolink(sel$citation[i])), "")
  }
  out
}

# The keys of the Data page (uv1): the count of the listed works and the
# count of the entries that are not verified.
site_vars_refs <- function(refs, sel) {
  c("refs.n_listed" = format(nrow(sel), big.mark = ","),
    "refs.n_not_verified" = format(sum(refs$status == "not verified"),
                                   big.mark = ","))
}

# The guards of the list (rl2, uv1, rf1). refs: site_refs_parse(); sel:
# site_refs_select(). Returns a named list of TRUE/FALSE.
site_refs_check <- function(refs, sel, groups = SITE_REFS_GROUPS,
                            dup = SITE_REFS_DUP, fold = SITE_REFS_FOLD,
                            degree_re = SITE_QA_DEGREE_RE) {
  listed_doi <- sel$doi[!is.na(sel$doi)]
  dup_doi <- refs$doi[refs$tag %in% dup & !is.na(refs$doi)]
  no_url <- gsub("https?://\\S+", "", sel$citation, perl = TRUE)
  head30 <- substr(site_refs_fold(gsub("[*`\\\\]", "", sel$citation,
                                       perl = TRUE), fold), 1, 30)
  list(
    "rl2: the file holds entries, and the list holds works" =
      nrow(refs) > 0 && nrow(sel) > 0,
    "rl2: each entry has one tag, on its first line" =
      all(refs$n_tags == 1L & !is.na(refs$tag)),
    "rl2: no tag line outside an entry" =
      identical(attr(refs, "stray_tags"), 0L),
    "rl2: each tag is a group of SITE_REFS_GROUPS or the tag dup" =
      all(refs$tag %in% c(names(groups), dup)),
    "uv1: each entry holds one kind of note (Verified or Not verified)" =
      !any(refs$both),
    "uv1: the list holds verified entries only" =
      all(sel$status == "verified"),
    "rl2: each work once (no DOI and no citation twice in the list)" =
      !anyDuplicated(listed_doi) && !anyDuplicated(sel$citation),
    "rl2: each dup entry with a DOI has a listed entry with that DOI" =
      all(dup_doi %in% listed_doi),
    "rl2: each listed citation has 20 characters or more, no note and no '@' outside a web address" =
      all(nchar(sel$citation) >= 20L) &&
      !any(grepl("\\*\\(|Verified|Not verified", sel$citation, perl = TRUE)) &&
      !any(grepl("@", no_url, fixed = TRUE)),
    "rl2: no listed citation holds a decimal degree" =
      !any(grepl(degree_re, sel$citation, perl = TRUE)),
    "rl2: the first 30 characters of each listed citation are ASCII after the fold (the sort)" =
      !any(grepl("[^\\x{01}-\\x{7f}]", head30, perl = TRUE))
  )
}

# ---- The hand-made case of STEP 18.1 (h1 of task 18.4) ----------------------------
# Made-up values and files only, in a temporary folder. Returns a data
# frame: check, pass.
site_self_test <- function() {
  tmp <- tempfile("sitetest_"); dir.create(tmp)
  on.exit(unlink(tmp, recursive = TRUE))
  # d1: the numbers.
  v_in  <- c("3", "0.123456", "1234.567", NA, "<3", "TRUE", "-100",
             "1e-05", "", "text | with bar", "59.70", "-0.0004567")
  v_out <- site_fmt_values(v_in, 3L)
  v_exp <- c("3", "0.123", "1230", "NA", "<3", "TRUE", "-100", "0.00001",
             "", "text | with bar", "59.7", "-0.000457")
  # A made-up table and its expected lines.
  df <- data.frame(name = c("A", "B|C"), n = c("2", "10"),
                   share = c("0.5", "NA"), stringsAsFactors = FALSE)
  md <- site_md_table(df)
  md_exp <- c("::: {.table-responsive}", "",
              "| name | n | share |", "|:---|---:|---:|",
              "| A | 2 | 0.5 |", "| B\\|C | 10 | NA |", "", ":::")
  blk <- site_table_block(df, "tbl_99_test", 5L, "https://example.org/r")
  # The publish check of a table (assert_publishable_table()).
  refused <- function(x) {
    tryCatch({ assert_publishable_table(x, name = "test"); FALSE },
             error = function(e) TRUE)
  }
  ok_tab  <- data.frame(unit_name = "A", value = 1)
  bad_xy  <- data.frame(unit_name = "A", x = 1)
  bad_grd <- data.frame(unit_name = "A", grid10_x_km = 1)
  # Decision 22 point 9.
  csv <- data.frame(unit_name = c("A", "B", "C"),
                    tiger_1km_records = c("0", "<3", "5"),
                    other = c("1", "2", "3"), stringsAsFactors = FALSE)
  good <- csv
  lost <- csv; lost$tiger_1km_records[2] <- "2"
  total <- rbind(csv, data.frame(unit_name = "Total",
                                 tiger_1km_records = "7", other = "6"))
  s_good  <- site_check_suppressed(csv, good, "<3", "^tiger_")
  s_lost  <- site_check_suppressed(csv, lost, "<3", "^tiger_")
  s_total <- site_check_suppressed(csv, total, "<3", "^tiger_")
  # The scan of a site folder.
  sd <- file.path(tmp, "site"); dir.create(file.path(sd, "figures"),
                                           recursive = TRUE)
  dir.create(file.path(sd, "_site")); dir.create(file.path(sd, ".quarto"))
  writeLines("x", file.path(sd, "page.qmd"))
  writeLines("x", file.path(sd, "figures", "fig_99.png"))
  writeLines("x", file.path(sd, "_site", "page.html"))
  writeLines("x", file.path(sd, ".quarto", "cache.json"))
  scan_clean <- site_scan_files(sd, c("csv", "gpkg"), character(0),
                                c("html", "json"), c("_site", ".quarto"))
  writeLines("x", file.path(sd, "figures", "layer.gpkg"))
  writeLines("x", file.path(sd, "map.html"))
  scan_bad <- site_scan_files(sd, c("csv", "gpkg"), character(0),
                              c("html", "json"), c("_site", ".quarto"))
  dir.create(file.path(sd, "widgets"))
  writeLines("x", file.path(sd, "widgets", "m.html"))
  writeLines("x", file.path(sd, "widgets", "n.html"))
  scan_allow <- site_scan_files(sd, c("csv", "gpkg"), "widgets/m.html",
                                c("html", "json"), c("_site", ".quarto"))
  # Write and copy only if changed; the time stamp of an unchanged file.
  f1 <- file.path(tmp, "a.md")
  w1 <- site_write_if_changed(c("x", "y \u2014 \u00e9"), f1)
  t1 <- file.info(f1)$mtime
  Sys.sleep(1.1)
  w2 <- site_write_if_changed(c("x", "y \u2014 \u00e9"), f1)
  t2 <- file.info(f1)$mtime
  w3 <- site_write_if_changed(c("x", "z"), f1)
  src <- file.path(tmp, "src.bin"); dst <- file.path(tmp, "out", "src.bin")
  writeBin(as.raw(0:255), src)
  c1 <- site_copy_if_changed(src, dst)
  c2 <- site_copy_if_changed(src, dst)
  # Headings and page references.
  hs <- site_shift_headings(c("# A", "## B", "text #1", "###### F"), 2L)
  pg <- file.path(tmp, "p.qmd")
  writeLines(c("<!-- ![x](figures/old.png) -->",
               "![label](figures/fig_01_a.png){fig-alt=\"t\"}", "",
               "{{< include tables/_tbl_01_a.md >}}", ""), pg)
  refs <- site_page_refs(pg, "figures", "tables")
  pg2 <- file.path(tmp, "p2.qmd")
  writeLines(c("<!-- a note over two lines: ![x](figures/old.png)",
               "<iframe src=\"widgets/old.html\"></iframe> -->",
               "```{=html}",
               "<iframe src=\"widgets/fig_02_b.html\" title=\"t\" loading=\"lazy\"></iframe>",
               "```", "",
               "A count: {{< var fig01.n_ranked >}}.", "",
               "[Static version (PNG)](figures/fig_02_b.png)", ""), pg2)
  refs2 <- site_page_refs(pg2, "figures", "tables", "widgets")
  # vy1: the numbers of the captions and the lines of the YAML file.
  t01 <- data.frame(unit_name = c("A", "B", "C", "D"),
                    landscape_complex = c("x", "x", "x", "y"),
                    change_pct = c("10", NA, "-5", NA), stringsAsFactors = FALSE)
  t07 <- data.frame(unit_name = c("Q", "A", "P"),
                    geometry_present = c("FALSE", "TRUE", "FALSE"),
                    stringsAsFactors = FALSE)
  t07_bad <- t07; t07_bad$geometry_present[1] <- NA
  t02 <- data.frame(unit_level = c("landscape_complex", "landscape_complex",
                                   "state", "state"),
                    pop_2014 = c("1000", "586", "1500", "86"),
                    n_pop_2014 = c("1", "2", "2", "1"),
                    stringsAsFactors = FALSE)
  vg <- site_vars_growth(t01, t02, t07, "change_pct", 2014L)
  vg0 <- site_vars_growth(t01[1:3, ], t02, t07[2, ], "change_pct", 2014L)
  t02_bad <- t02; t02_bad$pop_2014[3] <- "1499"
  vg_bad <- tryCatch({ site_vars_growth(t01, t02_bad, t07, "change_pct", 2014L)
                       FALSE }, error = function(e) TRUE)
  vg_bad7 <- tryCatch({ site_vars_growth(t01, t02, t07_bad, "change_pct", 2014L)
                        FALSE }, error = function(e) TRUE)
  yl <- site_variables_lines(c("b.x" = "1", "a.y" = "q\"r"))
  # (2026-11-28, task 20.2) The caption of fig_03 from made-up tables.
  v3 <- site_vars_fig03(
    t01 = data.frame(unit_id = c("1", "2", "3", "9"),
                     unit_name = c("A", "B", "C", "Z"), stringsAsFactors = FALSE),
    t03 = data.frame(unit_id = c("1", "2", "3"), node_id = c("1", "1", "2"),
                     linchpin = c("TRUE", "TRUE", "FALSE"), stringsAsFactors = FALSE),
    t03b = data.frame(pinch_tier = c("1", "2", "3"), grid10_id = c("5", "5", "6"),
                      state = c("S2", "S1", "S1"), stringsAsFactors = FALSE),
    t13 = data.frame(link_role = c("edge", "edge", "block"),
                     is_bridge = c("TRUE", "FALSE", NA), stringsAsFactors = FALSE),
    t14p = data.frame(tests = c("g", "r", "r"),
                      choice_label = c("sensitive", "robust", "robust"),
                      stringsAsFactors = FALSE),
    edge_roles = "edge")
  v3_bad <- tryCatch({
    site_vars_fig03(data.frame(unit_id = "1", unit_name = "A"),
                    data.frame(unit_id = "1", node_id = "1", linchpin = "FALSE"),
                    data.frame(pinch_tier = "1", grid10_id = "1", state = "S"),
                    data.frame(link_role = "edge", is_bridge = "FALSE"),
                    data.frame(tests = c("r", "r"), choice_label = c("robust", "sensitive")),
                    edge_roles = "edge")
    FALSE }, error = function(e) TRUE)
  # (2026-11-28, task 20.3) The captions of fig_04-fig_06 from made-up
  # tables.
  t00 <- data.frame(dataset_id = c("gbif_occ", "gbif_effort"),
                    notes = c("Via 01. DOI 10.1/dl.ab1. 5 records.",
                              "Mammals. DOI 10.1/dl.cd2. 7 points."),
                    stringsAsFactors = FALSE)
  g3 <- function(g, i, v) data.frame(group = g, item = i, value = v,
                                     stringsAsFactors = FALSE)
  v4 <- site_vars_fig04(
    t00,
    t16c = g3(c("grid", "presence", "background"),
              c("model_cells", "cells_model", "cells_model"),
              c("6969", "104", "1486")),
    t16v = data.frame(fold = c("1", "2", "mean", "sd"),
                      boyce = c("0.7", "0.6", "0.668258", "0.1"),
                      auc_test = c("0.8", "0.7", "0.74925", "0.1"),
                      stringsAsFactors = FALSE),
    t16s = data.frame(top_overlap = c("0.93113", "0.89598"),
                      stringsAsFactors = FALSE),
    t16p = g3("range", "cells_outside", "32"),
    t16r = data.frame(group = "r1", item = c("rho", "n", "p_value", "result"),
                      value = c("0.3787", "51", "0.0061378", NA),
                      reading = c("", "", "", "agrees"),
                      stringsAsFactors = FALSE),
    area = c(min = 404, max = 489))
  t18 <- data.frame(
    gistar = c("all", "all", "all", "all", "all", rep("e", 8)),
    band = c("-", "-", "-", "-", "band50_km", "-", rep("band50_km", 4),
             "queen", "band75_km", "band75_km"),
    group = c(rep("settings", 4), "neighbours", "input", rep("class", 4),
              "qa_band", "qa_band", "class"),
    item = c("model_cells", "band_km", "min_neighbours", "fdr_q", "max",
             "cells_model", "hot", "cold", "not_significant", "few_neighbours",
             "hot_same_class_share", "hot_same_class_share", "cold"),
    value = c("6969", "50", "8", "0.05", "20", "1486", "654", "0", "6275",
              "40", "0.3899", "0.9617", "1408"),
    stringsAsFactors = FALSE)
  v6 <- site_vars_fig06(t00, t18, gistar = "e")
  doi_bad <- tryCatch({ site_doi(t00, "none"); FALSE }, error = function(e) TRUE)
  # (2026-11-29, task 20.4) The captions of fig_07 and fig_08 from made-up
  # tables.
  t19s <- data.frame(surface = c("main", "negexp8"), stage2_paths = "97",
                     pairs_compared = "94", contiguous_02_excluded = "3",
                     no_path_excluded = c("1", "0"),
                     spearman_rho = c("0.758314", "0.88"),
                     label = c("differs", "sensitive"), stringsAsFactors = FALSE)
  t19c7 <- data.frame(surface = c("main", "main", "main", "negexp8"),
                      material_pair = c("TRUE", "FALSE", NA, "TRUE"),
                      stringsAsFactors = FALSE)
  t19p <- data.frame(surface = c("main", "main", "main", "negexp8"),
                     status = c("path", "path", "contiguous_02", "path"),
                     stringsAsFactors = FALSE)
  t19q <- data.frame(check = c("x", "fig_07: the cells with no current are in the lowest class"),
                     value = c("9 rows", "13 cells"), stringsAsFactors = FALSE)
  v7 <- site_vars_fig07(t19c7, t19s, t19p, t19q,
                        no_current_row = "fig_07: the cells with no current are in the lowest class")
  v7_bad <- tryCatch({
    site_vars_fig07(t19c7, t19s, t19p, transform(t19q, value = "none"),
                    no_current_row = "fig_07: the cells with no current are in the lowest class")
    FALSE }, error = function(e) TRUE)
  links <- site_links_block(data.frame(name = "tbl_99_b", rows = 3080),
                            "https://example.org/r")
  la <- site_links_all(c("b.csv", "a.md"), "https://example.org/r")
  # (2026-12-05, A8 of task 21.2) The keys of the page texts.
  t02a <- data.frame(unit_level = c("landscape_complex", "landscape_complex",
                                    "state", "state"),
                     region = c("aa", "bb", "S1", "S2"),
                     change_abs = c("1200", "30", "1000", "230"),
                     n_change_abs = c("3", "2", "4", "1"),
                     change_pct = c("59.71", "13.2", "1", "2"),
                     stringsAsFactors = FALSE)
  t03a <- data.frame(node_id = c("1", "1", "2", "3"), set_id = c("1", "1", "1", "2"),
                     pendant = c("FALSE", "FALSE", "TRUE", "TRUE"),
                     stringsAsFactors = FALSE)
  t15a <- data.frame(set = c("tiger", "tiger", "tiger", "background"),
                     step_order = c("0", "1", "2", "0"),
                     records_in = c("4606", "4000", "500", "9"),
                     records_out = c("4000", "500", "300", "9"),
                     stringsAsFactors = FALSE)
  t19a <- data.frame(group = c("pairs", "pair_rule", "pair_rule", "pair_rule",
                               "pair_rule"),
                     item = c("decision17_pairs", "lowest_pairs",
                              "decision17_in_lowest", "label_agrees",
                              "label_agrees"),
                     surface = c("", "main", "main", "main", "other"),
                     value = c("106", "106", "51", "0", "1"),
                     reading = c("", "", "", "differs", "agrees"),
                     stringsAsFactors = FALSE)
  vt <- site_vars_text(t02a, t03a, t15a, t19a, c(x = "aa", y = "bb"), "main")
  t02b <- t02a; t02b$change_abs[3] <- "999"
  vt_bad <- tryCatch({ site_vars_text(t02b, t03a, t15a, t19a,
                                      c(x = "aa", y = "bb"), "main"); FALSE },
                     error = function(e) TRUE)
  t19b <- t19a; t19b$reading[4] <- "agrees"
  vt_bad2 <- tryCatch({ site_vars_text(t02a, t03a, t15a, t19b,
                                       c(x = "aa", y = "bb"), "main"); FALSE },
                      error = function(e) TRUE)
  vt_bad3 <- tryCatch({ site_vars_text(t02a, t03a, t15a, t19a, c(x = "aa"),
                                       "main"); FALSE },
                      error = function(e) TRUE)
  # (2026-12-04, task 21.5; rl2, uv1) The reference list of a made-up file:
  # a legend note, headings, a paper, a dup of it, a forum post, a paper with
  # a mark on its first letter and an address with brackets, an entry that is
  # not verified, and a paragraph with no note.
  rg <- c(paper = "P", forum = "F")
  rtag <- "^<!-- ref: ([a-z]+) -->$"
  rl <- c("# References", "",
          "*(A legend note: an entry gets Verified 2026-12-01.)*", "",
          "## A section", "",
          "<!-- ref: paper -->",
          "Zeta, A. (2020). A paper. *J*, 1, 2.",
          "https://doi.org/10.1234/ABC. *(Verified 2026-12-01: x.)*", "",
          "<!-- ref: dup -->",
          "Zeta, A., et al. (2020). A paper. https://doi.org/10.1234/abc \u00b7",
          "*(A note.)* *(Verified 2026-12-02: y.)*", "",
          "<!-- ref: forum -->",
          "iNat forum. \"A thread.\" https://forum.example.org/t/1 \u00b7 *(Note.)*",
          "*(Verified 2026-12-02: z.)*", "",
          "<!-- ref: paper -->",
          "\u00c9cole, B. (2019). *A book* (web page, https://example.org/a_(b)). Press.",
          "*(Verified 2026-12-03: w.)*", "",
          "<!-- ref: paper -->",
          "Alpha, C. (2018). Not checked. *(Not verified: no record.)*", "",
          "A paragraph with no note.", "")
  rr <- site_refs_parse(rl, rtag)
  rs <- site_refs_select(rr, rg, SITE_REFS_FOLD)
  rlines <- site_refs_lines(rs, rg, "###")
  rv <- site_vars_refs(rr, rs)
  rc <- site_refs_check(rr, rs, rg, "dup", SITE_REFS_FOLD, SITE_QA_DEGREE_RE)
  rl_bad <- c(rl, "<!-- ref: paper -->", "",
              "<!-- ref: book -->", "Beta, D. (2017). A paper with a long title.",
              "*(Verified 2026-12-01.)*", "",
              "Gamma, E. (2016). An entry with no tag at all.",
              "*(Verified 2026-12-01.)*", "",
              "<!-- ref: paper -->", "Delta, F. (2015). An entry with two notes.",
              "*(Verified 2026-12-01.)* *(Not verified: a reason.)*", "")
  rr_bad <- site_refs_parse(rl_bad, rtag)
  rc_bad <- site_refs_check(rr_bad, site_refs_select(rr_bad, rg, SITE_REFS_FOLD),
                            rg, "dup", SITE_REFS_FOLD, SITE_QA_DEGREE_RE)
  chk <- list(
    "d1: whole numbers stay; others get 3 significant digits; text, NA, <3, TRUE stay" =
      identical(v_out, v_exp),
    "table: the expected pipe table, right-aligned numbers, '|' escaped" =
      identical(md, md_exp),
    "table block: the table, then rows, columns and the link" =
      identical(blk[length(blk) - 1],
                "Rows: 2. Columns shown: 3 of 5. Full table: [`tbl_99_test.csv`](https://example.org/r/outputs/tables/tbl_99_test.csv)."),
    "publish check: a plain table passes; an x column and a grid column are refused" =
      !refused(ok_tab) && refused(bad_xy) && refused(bad_grd),
    "Decision 22 point 9: a table with its marks passes" =
      all(unlist(s_good)),
    "Decision 22 point 9: a mark replaced by 2 is found" =
      !isTRUE(s_lost[[2]]) && !isTRUE(s_lost[[3]]),
    "Decision 22 point 9: a total row is found" = !isTRUE(s_total[[1]]),
    "scan: a clean folder gives no file; the render folders are not read" =
      length(scan_clean) == 0,
    "scan: a layer file and a widget file are found" =
      setequal(scan_bad, c("figures/layer.gpkg", "map.html")),
    "write: written, then the same (a non-ASCII text; time stamp kept), then written" =
      identical(c(w1, w2, w3), c("written", "same", "written")) &&
      identical(t1, t2),
    "copy: copied, then the same; the copy has the MD5 of its source" =
      identical(c(c1, c2), c("copied", "same")) &&
      identical(unname(tools::md5sum(src)), unname(tools::md5sum(dst))),
    "headings: down by 2 levels, at most 6; other lines stay" =
      identical(hs, c("### A", "#### B", "text #1", "###### F")),
    "page references: the figure and the include; a comment is not read" =
      identical(refs$figures, "fig_01_a.png") &&
      identical(refs$includes, "_tbl_01_a.md"),
    "page references: an image is an image; a frame, a PNG link and a var key; a comment over two lines is not read" =
      identical(refs$images, "fig_01_a.png") &&
      identical(refs2$figures, "fig_02_b.png") &&
      length(refs2$images) == 0 &&
      identical(refs2$frames, "fig_02_b.html") &&
      identical(refs2$vars, "fig01.n_ranked"),
    "scan: a widget file on the allow-list passes; another one is found" =
      setequal(scan_allow, c("figures/layer.gpkg", "map.html",
                             "widgets/n.html")),
    "vy1: the counts of fig_01; the totals of fig_02 with a thousands mark; other totals stop" =
      identical(unname(vg[c("fig01.n_reserves", "fig01.n_ranked",
                            "fig01.n_not_ranked", "fig02.total_2014",
                            "fig02.n_2014")]),
                c("4", "2", "2", "1,586", "3")) && vg_bad,
    "vy1 (mb1): no panel, not drawn; names in byte order, or none; a bad geometry_present stops" =
      identical(unname(vg[c("fig01.no_panel", "fig02.n_not_drawn",
                            "fig02.not_drawn")]), c("D", "2", "P, Q")) &&
      identical(unname(vg0[c("fig01.no_panel", "fig02.n_not_drawn",
                             "fig02.not_drawn")]), c("none", "0", "none")) &&
      vg_bad7,
    "vy1 (task 20.2): the counts of fig_03; the tier-1 states; the variant labels; a test with two labels stops" =
      identical(unname(v3[c("fig03.n_nodes", "fig03.n_reserves", "fig03.n_links",
                            "fig03.n_bridges", "fig03.n_linchpin_nodes",
                            "fig03.n_pinch", "fig03.n_tier1", "fig03.n_cells10",
                            "fig03.n_cells10_two", "fig03.tier1_states",
                            "fig03.variants", "fig03.not_in_network")]),
                c("2", "3", "2", "1", "1", "3", "1", "2", "1", "S2 (1)",
                  "g sensitive; r robust", "Z")) && v3_bad,
    "vy1 (task 20.3): the values of fig_04 and fig_05 (d1; the area of ca1; the DOIs of tbl_00) and of fig_06 (the cold note, the QA shares); no DOI stops" =
      identical(unname(v4[c("fig04.n_model_cells", "fig04.area_min",
                            "fig04.n_bg_cells", "fig04.overlap_1",
                            "fig04.n_folds", "fig04.boyce", "fig04.auc",
                            "fig04.n_hatch", "fig04.r1_reading",
                            "fig04.r1_rho", "fig04.r1_p", "fig04.doi_tiger",
                            "fig04.doi_mammals")]),
                c("6,969", "404", "1,486", "0.931", "2", "0.668", "0.749",
                  "32", "agrees", "0.379", "0.00614", "10.1/dl.ab1",
                  "10.1/dl.cd2")) &&
      identical(unname(v6[c("fig06.n_hot", "fig06.n_not_sig", "fig06.nb_max",
                            "fig06.fdr_q", "fig06.cold_note",
                            "fig06.qa_shares")]),
                c("654", "6,275", "20", "0.05",
                  "No cell is cold at 50 km; with a band of 75 km (QA), 1,408 cells are cold.",
                  "39 % with the queen neighbors and 96 % with a band of 75 km")) &&
      doi_bad,
    "vy1 (task 20.4): the values of fig_07 and fig_08 (the count of nz1 from tbl_19_sdmres_qa; the excluded pairs; the labels); a QA row with no count stops" =
      identical(unname(v7[c("fig07.n_solved", "fig07.n_zero", "fig07.n_s2",
                            "fig07.n_cmp", "fig07.excluded", "fig07.lab_main",
                            "fig07.n_mat", "fig07.rho", "fig07.lab_neg")]),
                c("2", "13", "97", "94",
                  "3 pairs with a Stage-2 path have no path here: the two reserves share a 0.2\u00b0 cell. 1 pair has no route through model cells.",
                  "differs", "1", "0.758", "sensitive")) && v7_bad,
    "vy1: the YAML lines: the groups and the keys in byte order, quoted values" =
      identical(yl[!startsWith(yl, "#")], c("a:", "  y: \"q\\\"r\"", "b:", "  x: \"1\"")),
    "link lists: the rows with a thousands mark; the files sorted" =
      identical(links[1], "- [`tbl_99_b.csv`](https://example.org/r/outputs/tables/tbl_99_b.csv) \u2014 3,080 rows") &&
      identical(la[3], "- [`a.md`](https://example.org/r/outputs/tables/a.md)"),
    "A8 (2026-12-05): the sums of tbl_02 with a thousands mark, the regions (one decimal for a percent), the sets and the pendant nodes, the cleaning counts, the pair rule; other sums, a complex with a value that the text does not name and a label that does not agree stop" =
      identical(unname(vt[c("growth.change_total", "growth.n_change",
                            "growth.x_abs", "growth.x_pct", "growth.y_abs",
                            "growth.y_pct", "fig03.n_sets", "fig03.n_pendant",
                            "fig04.n_raw", "fig04.n_clean", "fig07.p2_label",
                            "fig07.p2_n_in", "fig07.p2_n_pairs")]),
                c("1,230", "5", "1,200", "59.7", "30", "13.2", "2", "2",
                  "4,606", "300", "differs", "51", "106")) &&
      vt_bad && vt_bad2 && vt_bad3,
    "rl2: 5 entries (no legend, heading or plain paragraph); the tags; 1 not verified; the citation before the note; the DOI in lower case" =
      nrow(rr) == 5L &&
      identical(rr$tag, c("paper", "dup", "forum", "paper", "paper")) &&
      identical(rr$status, c(rep("verified", 4), "not verified")) &&
      identical(rr$citation[3], "iNat forum. \"A thread.\" https://forum.example.org/t/1") &&
      identical(rr$doi[1:2], c("10.1234/abc", "10.1234/abc")) && is.na(rr$doi[3]),
    "rl2: the list: the groups in order, the sort (a folded first letter), the links (a bracket and a full stop outside), no dup, no entry that is not verified; the keys" =
      identical(rlines, c(
        "### P", "",
        "- \u00c9cole, B. (2019). *A book* (web page, <https://example.org/a_(b)>). Press.",
        "- Zeta, A. (2020). A paper. *J*, 1, 2. <https://doi.org/10.1234/ABC>.", "",
        "### F", "",
        "- iNat forum. \"A thread.\" <https://forum.example.org/t/1>", "")) &&
      identical(unname(rv), c("3", "1")) &&
      identical(names(rv), c("refs.n_listed", "refs.n_not_verified")),
    "rl2: the guards pass on the made-up file; an entry with no tag, a stray tag, an unknown tag and two notes are found" =
      all(vapply(rc, isTRUE, logical(1))) &&
      !isTRUE(rc_bad[["rl2: each entry has one tag, on its first line"]]) &&
      !isTRUE(rc_bad[["rl2: no tag line outside an entry"]]) &&
      !isTRUE(rc_bad[["rl2: each tag is a group of SITE_REFS_GROUPS or the tag dup"]]) &&
      !isTRUE(rc_bad[["uv1: each entry holds one kind of note (Verified or Not verified)"]])
  )
  data.frame(check = names(chk),
             pass = vapply(chk, function(v) isTRUE(v), logical(1)),
             stringsAsFactors = FALSE, row.names = NULL)
}

# =============================================================================
# Task 18.6 (2026-11-21): STEP 18.2 — the QA of the rendered site (Decision
# 28 point 8; process choices q1, x1, c1 and v1 of task 18.6). A SECOND PATH:
# the site_qa_* functions do not call the site_* functions of STEP 18.1; they
# read the rendered HTML with xml2 (x1) and the CSV files with read.csv().
#   site_qa_files()      the files of a folder (relative paths); the render
#                        folders left out
#   site_qa_fresh()      the render is newer than each file of site/
#   site_qa_page()       one rendered page: the images (with alt text and
#                        caption), the tables, the links, the text, the HTML
#   site_qa_csv()        a committed CSV file, each field as text
#   site_qa_self_test()  the hand-made case of STEP 18.2 (made-up files)
# =============================================================================

# The files of dir as paths relative to dir, with the top folders of skip
# left out.
site_qa_files <- function(dir, skip = c(SITE_OUT_DIR, ".quarto")) {
  f <- list.files(dir, recursive = TRUE, all.files = TRUE, no.. = TRUE)
  f[!sub("/.*$", "", f) %in% skip]
}

# TRUE if <site_dir>/<out>/index.html is newer than each file of site_dir
# (the render folders left out). Returns list(fresh, reason).
site_qa_fresh <- function(site_dir, out = SITE_OUT_DIR) {
  idx <- file.path(site_dir, out, "index.html")
  if (!file.exists(idx)) {
    return(list(fresh = FALSE, reason = "no rendered site (no index.html)"))
  }
  f <- site_qa_files(site_dir, c(out, ".quarto"))
  mt <- file.mtime(file.path(site_dir, f))
  t_idx <- file.mtime(idx)
  late <- f[mt > t_idx]
  if (length(late) > 0) {
    return(list(fresh = FALSE, reason = paste0(
      length(late), " file(s) of site/ are newer than the render, for ",
      "example ", late[which.max(mt[mt > t_idx])])))
  }
  list(fresh = TRUE, reason = "")
}

# One rendered page (x1: xml2). Returns a list:
#   img     data frame: src, alt, caption (the figcaption of its figure)
#   frames  data frame: src, title, desc (the text of the element that
#           aria-describedby names), static (the href of the first link to
#           figures/ after the frame, in the same section and before the
#           next frame) (task 19.4, ck1); (2026-11-29, fa1 of task 20.5)
#           class, loading, style (the attributes of the frame; NA if
#           absent)
#   styles  (fa1 of task 20.5) the text of each <style> element, with each
#           run of white space as one space (site_qa_norm_css())
#   widgets the number of widgets in the page itself (an element of the
#           class html-widget, or a script with data-for) (task 19.4)
#   tables  list of list(header = text, cells = a character matrix)
#   links   the href of each link
#   text    the text of the body
#   html    the HTML as one text
site_qa_page <- function(path) {
  html <- paste(readLines(path, warn = FALSE, encoding = "UTF-8"),
                collapse = "\n")
  doc <- xml2::read_html(path, encoding = "UTF-8")   # Quarto writes UTF-8
  imgs <- xml2::xml_find_all(doc, "//img")
  cap <- vapply(imgs, function(im) {
    fc <- xml2::xml_find_first(im, "ancestor::figure[1]//figcaption")
    if (inherits(fc, "xml_missing")) NA_character_ else
      trimws(xml2::xml_text(fc))
  }, character(1))
  img <- data.frame(src = xml2::xml_attr(imgs, "src"),
                    alt = xml2::xml_attr(imgs, "alt"),
                    caption = cap, stringsAsFactors = FALSE)
  tabs <- lapply(xml2::xml_find_all(doc, "//table"), function(tb) {
    hd <- trimws(xml2::xml_text(xml2::xml_find_all(tb, ".//thead//th")))
    rows <- xml2::xml_find_all(tb, ".//tbody/tr")
    cells <- do.call(rbind, lapply(rows, function(r) {
      trimws(xml2::xml_text(xml2::xml_find_all(r, "./td")))
    }))
    if (is.null(cells)) cells <- matrix(character(0), 0, length(hd))
    list(header = hd, cells = cells)
  })
  links <- xml2::xml_attr(xml2::xml_find_all(doc, "//a[@href]"), "href")
  body <- xml2::xml_find_first(doc, "//body")
  path_of <- function(n) {
    if (inherits(n, "xml_missing")) NA_character_ else xml2::xml_path(n)
  }
  ifr <- xml2::xml_find_all(doc, "//iframe")
  fr_desc <- vapply(ifr, function(f) {
    id <- xml2::xml_attr(f, "aria-describedby")
    if (is.na(id) || !nzchar(id)) return(NA_character_)
    n <- xml2::xml_find_first(doc, sprintf("//*[@id='%s']", id))
    if (inherits(n, "xml_missing")) NA_character_ else trimws(xml2::xml_text(n))
  }, character(1))
  fr_static <- vapply(ifr, function(f) {
    a <- xml2::xml_find_first(f, "following::a[starts-with(@href, 'figures/')][1]")
    if (inherits(a, "xml_missing")) return(NA_character_)
    same_frame <- identical(path_of(xml2::xml_find_first(a, "preceding::iframe[1]")),
                            xml2::xml_path(f))
    same_sec <- identical(path_of(xml2::xml_find_first(a, "preceding::h2[1]")),
                          path_of(xml2::xml_find_first(f, "preceding::h2[1]")))
    if (same_frame && same_sec) xml2::xml_attr(a, "href") else NA_character_
  }, character(1))
  frames <- data.frame(src = xml2::xml_attr(ifr, "src"),
                       title = xml2::xml_attr(ifr, "title"),
                       desc = fr_desc, static = fr_static,
                       class = xml2::xml_attr(ifr, "class"),
                       loading = xml2::xml_attr(ifr, "loading"),
                       style = xml2::xml_attr(ifr, "style"),
                       stringsAsFactors = FALSE)
  styles <- site_qa_norm_css(xml2::xml_text(xml2::xml_find_all(doc, "//style")))
  n_wid <- length(xml2::xml_find_all(doc, paste0(
    "//*[contains(concat(' ', normalize-space(@class), ' '), ' html-widget ')]",
    " | //script[@data-for]")))
  # (2026-12-04, dn1 of task 21.1; task 21.6) the text of each bold element
  strong <- trimws(xml2::xml_text(xml2::xml_find_all(doc, "//body//strong")))
  list(img = img, frames = frames, styles = styles, widgets = n_wid,
       tables = tabs, links = links, strong = strong,
       text = if (inherits(body, "xml_missing")) "" else xml2::xml_text(body),
       html = html)
}

# ---- The frames and the sizes across the pages (task 20.5, 2026-11-29) ---------
# fa1: a CSS text with each run of white space as one space, trimmed.
site_qa_norm_css <- function(x) trimws(gsub("\\s+", " ", x))

# fa1: the CSS text of the first <style> block in the lines of
# site/_quarto.yml (the text of include-in-header; fh1 of task 20.1),
# normalized (site_qa_norm_css()). NA if there is no block.
site_qa_yml_css <- function(lines) {
  a <- grep("<style>", lines, fixed = TRUE)
  b <- grep("</style>", lines, fixed = TRUE)
  if (length(a) == 0 || length(b) == 0 || b[1] < a[1]) return(NA_character_)
  txt <- paste(lines[a[1]:b[1]], collapse = "\n")
  txt <- sub("^.*<style>", "", sub("</style>.*$", "", txt))
  site_qa_norm_css(txt)
}

# fa1: the .qmd files of a folder (not the render folders) whose lines hold
# a CSS rule of the class of the frames (pattern: SITE_QA_RULE_RE).
site_qa_qmd_rules <- function(site_dir, pattern = SITE_QA_RULE_RE,
                              skip = SITE_SKIP_DIRS) {
  f <- list.files(site_dir, pattern = "\\.qmd$", recursive = TRUE)
  f <- f[!vapply(strsplit(f, "/", fixed = TRUE),
                 function(p) any(p %in% skip), logical(1))]
  f[vapply(f, function(x) {
    any(grepl(pattern, readLines(file.path(site_dir, x), warn = FALSE,
                                 encoding = "UTF-8"), perl = TRUE))
  }, logical(1))]
}

# pz1: the bytes of a file, raw and as gzip (memCompress(); an estimate of
# the download from a server that compresses text). NA for a missing file.
site_qa_bytes <- function(path) {
  if (!file.exists(path)) return(c(raw = NA_real_, gzip = NA_real_))
  n <- file.size(path)
  c(raw = n, gzip = length(memCompress(readBin(path, "raw", n), "gzip")))
}

# pz1: the bytes of all files of a folder (all levels, dot files too).
site_qa_dir_bytes <- function(dir) {
  f <- list.files(dir, recursive = TRUE, all.files = TRUE, full.names = TRUE,
                  no.. = TRUE)
  sum(file.size(f[!dir.exists(f)]))
}

# A committed CSV file with each field as text ("NA" -> NA).
site_qa_csv <- function(path) {
  utils::read.csv(path, colClasses = "character", na.strings = "NA",
                  check.names = FALSE, stringsAsFactors = FALSE,
                  encoding = "UTF-8")
}

# ---- The reference list and the draft notes (2026-12-04, tasks 21.5 and 21.6) ----
# rl2 (check n): the text of each list item in the section with the id of a
# rendered page (a level-2 section of Quarto). NULL if the page or the
# section is not there.
site_qa_section_items <- function(path, id) {
  if (!file.exists(path)) return(NULL)
  doc <- xml2::read_html(path, encoding = "UTF-8")
  sec <- xml2::xml_find_all(doc, sprintf("//section[@id='%s']", id))
  if (length(sec) != 1L) return(NULL)
  trimws(xml2::xml_text(xml2::xml_find_all(sec[[1]], ".//li")))
}

# rl2 (check n): the value of a key "group.key" in the lines of
# site/_variables.yml (the form of site_variables_lines(): "group:", then
# '  key: "value"'). NA if the key is not there. A second path: it does not
# call the functions of STEP 18.1.
site_qa_yml_value <- function(lines, key) {
  g <- sub("\\..*$", "", key)
  k <- sub("^[^.]*\\.", "", key)
  a <- which(lines == paste0(g, ":"))
  if (length(a) != 1L) return(NA_character_)
  rest <- lines[-seq_len(a)]
  end <- which(!grepl("^\\s", rest))
  if (length(end) > 0) rest <- rest[seq_len(end[1] - 1L)]
  hit <- grep(paste0("^\\s+", k, ": \""), rest, value = TRUE)
  if (length(hit) != 1L) return(NA_character_)
  sub("\"$", "", sub(paste0("^\\s+", k, ": \""), "", hit))
}

# dn1 (check o): the count of the bold labels of labels in strong (the text
# of the bold elements of a page, site_qa_page()).
site_qa_note_count <- function(strong, labels = SITE_QA_NOTE_LABELS) {
  vapply(labels, function(l) sum(strong == l), integer(1))
}

# The hand-made case of STEP 18.2. Made-up files only. Returns a data frame:
# check, pass.
site_qa_self_test <- function() {
  tmp <- tempfile("siteqa_"); dir.create(tmp)
  on.exit(unlink(tmp, recursive = TRUE))
  sd <- file.path(tmp, "site"); out <- file.path(sd, "_site")
  dir.create(file.path(out, "figures"), recursive = TRUE)
  dir.create(file.path(sd, ".quarto"))
  writeLines("p", file.path(sd, "page.qmd"))
  writeLines("c", file.path(sd, ".quarto", "cache.json"))
  Sys.sleep(1.1)
  page <- c("<html><head><meta charset=\"utf-8\"></head><body><main>",
            "<figure class=\"figure\"><p><img src=\"figures/f.png\" alt=\"A map.\"></p>",
            "<figcaption>Static stand-in.</figcaption></figure>",
            "<p><img src=\"figures/g.png\" alt=\"\"></p>",
            "<table><thead><tr><th>unit_name</th><th>tiger_n</th></tr></thead>",
            "<tbody><tr><td>A</td><td>0</td></tr><tr><td>B</td><td>&lt;3</td></tr></tbody></table>",
            "<p><a href=\"https://example.org/r/outputs/tables/t.csv\">t</a> at 21.1234\u00b0 N</p>",
            "</main></body></html>")
  writeLines(page, file.path(out, "index.html"), useBytes = TRUE)
  writeLines(c("<html><head><style>",
               ".tn-map { border: 0;", "   height: 620px; }", "</style></head>",
               "<body><h2>A</h2>",
               "<iframe class=\"tn-map other\" src=\"widgets/m.html\" title=\"T\" aria-describedby=\"d1\" loading=\"lazy\"></iframe>",
               "<div id=\"d1\"><p><strong>Description.</strong> D</p></div>",
               "<p><a href=\"figures/m.png\">Static version (PNG)</a></p>",
               "<iframe src=\"widgets/n.html\" style=\"border:0;aspect-ratio:0.75;\"></iframe>",
               "<h2>B</h2><p><a href=\"figures/z.png\">z</a></p>",
               "<div class=\"leaflet html-widget\"></div></body></html>"),
             file.path(out, "map.html"))
  pg <- site_qa_page(file.path(out, "index.html"))
  pw <- site_qa_page(file.path(out, "map.html"))
  # (2026-12-04, tasks 21.5 and 21.6) the items of a section (rl2), a key of
  # the YAML file (rl2) and the bold labels of the notes (dn1).
  rp <- file.path(tmp, "refs.html")
  writeLines(c("<html><head><meta charset=\"utf-8\"></head><body><main>",
               "<p><strong>Placeholder</strong> x</p>",
               "<section id=\"references\" class=\"level2\"><h2>References</h2>",
               "<p><strong>Draft (chat)</strong> y</p>",
               "<section id=\"p\" class=\"level3\"><h3>P</h3>",
               "<ul><li>A, 2020.</li><li>B, 2019.</li></ul></section></section>",
               "<section id=\"all\" class=\"level2\"><ul><li>t.csv</li></ul></section>",
               "</main></body></html>"), rp)
  pr <- site_qa_page(rp)
  items <- site_qa_section_items(rp, "references")
  yv <- c("# a comment", "fig01:", "  n_ranked: \"48\"", "refs:",
          "  n_listed: \"1,205\"", "  n_not_verified: \"1\"")
  fr1 <- site_qa_fresh(sd, "_site")
  Sys.sleep(1.1)
  writeLines("p2", file.path(sd, "page.qmd"))
  fr2 <- site_qa_fresh(sd, "_site")
  # (2026-11-29, fa1 and pz1 of task 20.5) the CSS rule, the .qmd files and
  # the sizes.
  qy <- c("    include-in-header:", "      - text: |", "          <style>",
          "          .tn-map { border: 0; height: 620px; }", "          </style>")
  css <- site_qa_yml_css(qy)
  css2 <- site_qa_yml_css(sub("620px", "600px", qy, fixed = TRUE))
  qd <- file.path(tmp, "qmd"); dir.create(file.path(qd, "_site"), recursive = TRUE)
  writeLines("<iframe class=\"tn-map\" src=\"widgets/m.html\"></iframe>",
             file.path(qd, "a.qmd"))
  writeLines(c("<style>", " .tn-map{height:1px}", "</style>"),
             file.path(qd, "b.qmd"))
  writeLines("<style>.tn-map { }</style>", file.path(qd, "_site", "c.qmd"))
  bd <- file.path(tmp, "bytes"); dir.create(file.path(bd, "sub"), recursive = TRUE)
  writeBin(charToRaw(strrep("a", 1000)), file.path(bd, "f.html"))
  writeBin(charToRaw(strrep("b", 10)), file.path(bd, "sub", "g.txt"))
  writeBin(charToRaw("ccccc"), file.path(bd, ".h"))
  by1 <- site_qa_bytes(file.path(bd, "f.html"))
  by0 <- site_qa_bytes(file.path(bd, "none.html"))
  tb <- pg$tables[[1]]
  yml <- c("      - name: Set up Quarto", "        uses: quarto-dev/quarto-actions/setup@v2",
           "        with:", "          version: 1.10.18")
  ver_ok  <- any(grepl("^\\s*version:\\s*\"?1\\.10\\.18\"?\\s*$", yml))
  ver_bad <- any(grepl("^\\s*version:\\s*\"?1\\.10\\.18\"?\\s*$",
                       sub("1.10.18", "1.10.19", yml, fixed = TRUE)))
  chk <- list(
    "files: the render folders are not listed" =
      identical(site_qa_files(sd, c("_site", ".quarto")), "page.qmd"),
    "fresh: TRUE after the render; FALSE when a site file is newer" =
      isTRUE(fr1$fresh) && !isTRUE(fr2$fresh) && grepl("page.qmd", fr2$reason),
    "page: two images; the alt text and the caption of the first; none for the second" =
      nrow(pg$img) == 2 && identical(pg$img$alt[1], "A map.") &&
      identical(pg$img$caption[1], "Static stand-in.") &&
      identical(pg$img$alt[2], "") && is.na(pg$img$caption[2]),
    "page: the table header, its 2 rows and the mark <3 in row 2" =
      identical(tb$header, c("unit_name", "tiger_n")) && nrow(tb$cells) == 2 &&
      identical(which(tb$cells[, 2] == "<3"), 2L),
    "page: the link to the repository" =
      identical(pg$links, "https://example.org/r/outputs/tables/t.csv"),
    "positions: the degree text is found; 0.2 degrees, 0.123 NA and 0.456 are not" =
      grepl(SITE_QA_DEGREE_RE, pg$text, perl = TRUE) &&
      !grepl(SITE_QA_DEGREE_RE,
             "cells of 0.2\u00b0, a value of 0.123 NA and 0.456 in a table",
             perl = TRUE),
    "positions: grid10_x_km, lon and x are position columns; unit_name is not" =
      all(grepl(SITE_QA_POSITION_COLS, c("grid10_x_km", "lon", "x"),
                perl = TRUE)) &&
      !grepl(SITE_QA_POSITION_COLS, "unit_name", perl = TRUE),
    "frames: the src, the title, the description and the PNG link of a frame; none for a bare frame or a link in the next section" =
      nrow(pw$frames) == 2 && nrow(pg$frames) == 0 &&
      identical(unname(unlist(pw$frames[1, c("src", "title", "desc", "static")])),
                c("widgets/m.html", "T", "Description. D", "figures/m.png")) &&
      all(is.na(unlist(pw$frames[2, c("title", "desc", "static")]))),
    "frames (fa1): the class, the loading and the style of a frame; NA for an attribute that is absent" =
      identical(pw$frames$class, c("tn-map other", NA)) &&
      identical(pw$frames$loading, c("lazy", NA)) && is.na(pw$frames$style[1]) &&
      grepl(SITE_QA_CHART_STYLE_RE, pw$frames$style[2], perl = TRUE) &&
      !grepl(SITE_QA_CHART_STYLE_RE, "border:0;width:100%", perl = TRUE),
    "css (fa1): the rule of _quarto.yml is in the page once, with other white space; a changed rule is not; a .qmd file with a rule of the class is found (a class attribute is not; the render folder is not read)" =
      identical(css, ".tn-map { border: 0; height: 620px; }") &&
      sum(pw$styles == css) == 1L && sum(pw$styles == css2) == 0L &&
      length(pg$styles) == 0L && is.na(site_qa_yml_css("no style")) &&
      identical(site_qa_qmd_rules(qd), "b.qmd"),
    "sizes (pz1): the bytes and the gzip bytes of a file (NA for a missing file); the bytes of a folder with its dot files" =
      identical(unname(by1[["raw"]]), 1000) && by1[["gzip"]] > 0 &&
      by1[["gzip"]] < 100 && all(is.na(by0)) &&
      identical(site_qa_dir_bytes(bd), 1015),
    "widgets: a widget in the page itself is found; the plain page has none" =
      pw$widgets == 1L && pg$widgets == 0L,
    "version: the pinned line is found; another version is not" =
      ver_ok && !ver_bad,
    "rl2 (check n): the items of a section with its subsections, not those of another section; NULL for no section; a key of the YAML file; NA for no key" =
      identical(items, c("A, 2020.", "B, 2019.")) &&
      is.null(site_qa_section_items(rp, "nothing")) &&
      identical(site_qa_yml_value(yv, "refs.n_listed"), "1,205") &&
      identical(site_qa_yml_value(yv, "fig01.n_ranked"), "48") &&
      is.na(site_qa_yml_value(yv, "refs.n_other")),
    "dn1 (check o): the bold labels of the notes are counted; another bold text is not" =
      identical(unname(site_qa_note_count(pr$strong,
                                          c("Placeholder", "Draft (chat)"))),
                c(1L, 1L)) &&
      identical(unname(site_qa_note_count(pw$strong,
                                          c("Placeholder", "Draft (chat)"))),
                c(0L, 0L))
  )
  data.frame(check = names(chk),
             pass = vapply(chk, function(v) isTRUE(v), logical(1)),
             stringsAsFactors = FALSE, row.names = NULL)
}
