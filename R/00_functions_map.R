# =============================================================================
# 00_functions_map.R
# The map and chart functions of Decision 29 (2026-11-26) for Stage 4, Week
# 19. scripts/12_build_maps.R sources this file (sc1 of task 19.2). The
# settings are the MAP_* and SITE_* values of R/00_config.R; no value of the
# analysis is written here as a literal.
#
# Task 19.3 (2026-11-26): STEP 19.1 — the interactive fig_01 (a ggiraph
# chart, ch1) and fig_02 (a leaflet map, mt1 and fg1), each a self-contained
# HTML file in site/widgets/ (nm1), with the check K1 (i) of Decision 29
# point 13 on the widget object before the save.
#   map_check_config()    the MAP_* block and SITE_MAPS: a named list of
#                         TRUE/FALSE
#   map_read_constants()  the values of the top-level literal assignments
#                         of a script (the colours of scripts/05)
#   map_round_sfc()       each coordinate of an sfc to `digits` decimals
#   map_keys()            the text key "lng,lat" of each point
#   map_sfc_keys()        the keys of the vertices of an sfc
#   map_widget_points()   each lng/lat pair in the calls of a leaflet widget
#   map_call_points()     (task 20.2, kp1) the points of each call, with its
#                         pane: the lng/lat objects and the marker arrays
#   map_keys_by_pane_ok() (task 20.2, kp1) the allowed points by pane
#   map_bounds()          the bounds of a map: wider if narrow, rounded
#                         outward
#   map_fit_js()          the JavaScript of the fit (the tools record); the
#                         fit keeps the controls off the bounds (mp1)
#   map_hover_html()      the hover text of each row (hv1); since
#                         2026-12-05 (hl2) the label of each field
#   map_field_label()     (hl2, task 21.4) the label of each field
#   map_text_ok()         TRUE for a text with no decimal degree (as check h)
#   map_check_leaflet()   K1 (i) on a leaflet widget
#   map_save_widget()     save a widget to a temporary file, check its size,
#                         and write it only if its bytes change
#   map_fig01_data()      the bars, the facets and the stripes of fig_01
#   map_fig01_chart()     the girafe widget of fig_01
#   map_bin_pop()         the classes of fig_02 (as scripts/05 STEP 6)
#   map_rounds_js()       the JavaScript of the rounds of fig_02 (fs2)
#   map_fig02_map()       the leaflet widget of fig_02 (no text box: mb1;
#                         the outlines once: fs2)
#   map_self_test()       the hand-made case of STEP 19.1 (made-up values)
#
# Task 19.4 (2026-11-26): STEP 19.2 — K1 (ii), the second path, on the
# saved files (the JSON in the file; the source layers and tables read
# again):
#   map_qa_read()         one saved file: the HTML, the size, the MD5, the
#                         JSON of the widget
#   map_qa_points()       the lng/lat pairs of the parsed JSON
#   map_qa_call_points(), map_qa_pane_ok()   (task 20.2, kp1) the points of
#                         each call with its pane (the marker arrays too),
#                         and the allowed points by pane: a second path
#   map_qa_strings()      each text of the parsed JSON
#   map_qa_external()     the references to another place in the HTML
#   map_qa_keys()         the allowed points of a layer (rounded keys)
#   map_qa_unescape(), map_qa_tip_fields()   a hover text as fields (since
#                         2026-12-05, hl2: a label maps back to its field)
#   map_qa_leaflet()      the checks of each map file
#   map_qa_fig02()        the checks of the map file of fig_02 (fs2)
#   map_qa_chart()        the checks of the chart file of fig_01
#   map_qa_self_test()    the hand-made case of STEP 19.2 (made-up files)
#
# SENSITIVE DATA (docs/sensitive-data-policy.md; Decision 29): fig_01 and
# fig_02 are tier T0 (the census and the reserve outlines). No function
# reads a tiger record, a model layer or a Gi* layer. The functions print
# nothing; the script prints names and counts.
#
# Task 20.2 (2026-11-28): the map of fig_03 and its QA; see the section
# "Task 20.2" at the end of this file. The K1 functions of Week 19 read the
# marker arrays (leaflet writes the points of addCircleMarkers() as the
# arrays lat and lng, not as lng/lat objects) and accept a list of allowed
# points for each pane (kp1 of task 20.1).
# =============================================================================

# ---- The MAP_* block -------------------------------------------------------------
map_check_config <- function() {
  maps <- SITE_MAPS
  stems <- sub("\\.html$", "", maps$file)
  fig_stems <- tools::file_path_sans_ext(maps$figure)
  list(
    "SITE_MAPS: unique files, each figure on SITE_FIGURES, kind chart or map" =
      !anyDuplicated(maps$file) && all(maps$figure %in% SITE_FIGURES$file) &&
      all(maps$kind %in% c("chart", "map")),
    "SITE_MAPS: each file is the stem of its PNG file + .html (nm1)" =
      all(grepl("\\.html$", maps$file)) && identical(stems, fig_stems),
    "SITE_MAPS: the kind of each file is the kind of its figure" =
      identical(maps$kind,
                SITE_FIGURES$kind[match(maps$figure, SITE_FIGURES$file)]),
    "MAP_DIGITS: a whole number from 4 to 7" =
      MAP_DIGITS == round(MAP_DIGITS) && MAP_DIGITS >= 4 && MAP_DIGITS <= 7,
    "MAP_MAX_BYTES and MAP_CHECK_TOL_DEG above 0" =
      MAP_MAX_BYTES > 0 && MAP_CHECK_TOL_DEG > 0,
    "MAP_MAX_ZOOM: a value for each map of SITE_MAPS, each above MAP_MIN_ZOOM" =
      all(stems[maps$kind == "map"] %in% names(MAP_MAX_ZOOM)) &&
      all(MAP_MAX_ZOOM > MAP_MIN_ZOOM),
    "MAP_BASEMAP is an Esri provider (bm1)" = grepl("^Esri\\.", MAP_BASEMAP),
    "MAP_FIG01_HOVER: the columns of the page table of tbl_01 (hv1)" =
      identical(MAP_FIG01_HOVER,
                SITE_TABLES_PAGE[[MAP_FIG01_TABLE]]$columns),
    "MAP_FIG02_FIRST is one of MAP_FIG02_ROUNDS" =
      MAP_FIG02_FIRST %in% MAP_FIG02_ROUNDS,
    "MAP_FIG02_SOURCES: one line of text; MAP_FIG02_LEGEND_WIDTH_PX above 0" =
      is.character(MAP_FIG02_SOURCES) && length(MAP_FIG02_SOURCES) == 1L &&
      nzchar(MAP_FIG02_SOURCES) && MAP_FIG02_LEGEND_WIDTH_PX > 0,
    "MAP_FILL_OPACITY above 0 and at most 1; MAP_FIG03_RESERVE_FILL is a name of MAP_CONNECT_NAMES (fo1, cf2)" =
      is.numeric(MAP_FILL_OPACITY) && length(MAP_FILL_OPACITY) == 1L &&
      MAP_FILL_OPACITY > 0 && MAP_FILL_OPACITY <= 1 &&
      MAP_FIG03_RESERVE_FILL %in% MAP_CONNECT_NAMES,
    "task 20.3: SDM_CELL_AREA_KM2 holds min <= max; the widths of the cells and the hatch above 0; the halo a hex colour; the ticks of fig_05 from 0 to 1 (ca1, co1, ht1)" =
      is.numeric(SDM_CELL_AREA_KM2) &&
      identical(names(SDM_CELL_AREA_KM2), c("min", "max")) &&
      SDM_CELL_AREA_KM2[["min"]] <= SDM_CELL_AREA_KM2[["max"]] &&
      all(MAP_CELL_WEIGHT > 0) && all(MAP_HATCH_WEIGHT > 0) &&
      map_hex_ok(MAP_HATCH_HALO) && all(MAP_FIG05_TICKS >= 0 & MAP_FIG05_TICKS <= 1),
    "task 20.5: MAP_R13_OFF_KM above 0 and one of MAP_R13_BANDS_KM; the bands above 0, in order (r1)" =
      is.numeric(MAP_R13_OFF_KM) && length(MAP_R13_OFF_KM) == 1L &&
      MAP_R13_OFF_KM > 0 && is.numeric(MAP_R13_BANDS_KM) &&
      all(MAP_R13_BANDS_KM > 0) && !is.unsorted(MAP_R13_BANDS_KM, strictly = TRUE) &&
      MAP_R13_OFF_KM %in% MAP_R13_BANDS_KM,
    "hl2 (task 21.4): MAP_HOVER_LABELS named and unique; no label holds ':' or an HTML character, or is the name of a field or a fixed hover label" =
      map_labels_ok(MAP_HOVER_LABELS),
    "2026-12-05: MAP_CELL_OPACITY above 0 and at most 1; MAP_LEGEND_OPEN_MIN_PX above 0; MAP_LEGEND_BUTTON a plain word; MAP_FIG01_TEXT_PT and MAP_FIG01_WRAP named, above 0 (nw1 (iii), ft1)" =
      is.numeric(MAP_CELL_OPACITY) && length(MAP_CELL_OPACITY) == 1L &&
      MAP_CELL_OPACITY > 0 && MAP_CELL_OPACITY <= 1 &&
      is.numeric(MAP_LEGEND_OPEN_MIN_PX) && MAP_LEGEND_OPEN_MIN_PX > 0 &&
      grepl("^[A-Za-z ]+$", MAP_LEGEND_BUTTON) &&
      setequal(names(MAP_FIG01_TEXT_PT), c("title", "subtitle", "strip",
                                           "axis_y", "axis_x", "axis_title",
                                           "legend", "caption")) &&
      all(MAP_FIG01_TEXT_PT > 0) &&
      setequal(names(MAP_FIG01_WRAP), c("subtitle", "caption")) &&
      all(MAP_FIG01_WRAP > 0),
    "fv1 (task 21.7): MAP_FOCUS_OUTLINE a width in px, solid, and a hex color; MAP_FOCUS_OFFSET a length in px" =
      is.character(MAP_FOCUS_OUTLINE) && length(MAP_FOCUS_OUTLINE) == 1L &&
      grepl("^[0-9]+px solid #[0-9a-fA-F]{6}$", MAP_FOCUS_OUTLINE) &&
      is.character(MAP_FOCUS_OFFSET) && length(MAP_FOCUS_OFFSET) == 1L &&
      grepl("^-?[0-9]+px$", MAP_FOCUS_OFFSET)
  )
}

# hl2 (task 21.4, 2026-12-05): TRUE if the labels of hover fields are named,
# unique, with no ":" and no HTML character (< > & "), and no label is the
# name of a field (of labels or of a hover list) or a fixed label of a cell.
map_labels_ok <- function(labels) {
  fields <- unique(c(names(labels), MAP_FIG01_HOVER, MAP_FIG02_HOVER,
                     MAP_FIG03_HOVER_NODE, MAP_FIG03_HOVER_PATH,
                     MAP_FIG03_HOVER_PINCH, MAP_FIG07_HOVER_S2,
                     MAP_FIG08_HOVER_SDM, MAP_FIG08_HOVER_S2, "note"))
  fixed <- c(unname(MAP_FIG45_HOVER), MAP_FIG06_HOVER, MAP_FIG07_HOVER_CELL,
             "pinch point")
  is.character(labels) && length(labels) > 0 && !is.null(names(labels)) &&
    all(nzchar(names(labels))) && !anyDuplicated(names(labels)) &&
    all(nzchar(labels)) && !anyDuplicated(labels) &&
    !any(grepl("[:<>&\"]", labels)) &&
    !any(labels %in% fields) && !any(labels %in% fixed)
}

# hl2 (task 21.4, 2026-12-05): the label of each field for a hover text
# (MAP_HOVER_LABELS), or the name of the field if it has no label.
map_field_label <- function(fields, labels = MAP_HOVER_LABELS) {
  out <- fields
  hit <- fields %in% names(labels)
  out[hit] <- unname(labels[fields[hit]])
  out
}

# ---- Constants of another script ---------------------------------------------------
# The values of the top-level assignments `name <- value` of a script, for
# the names given, evaluated in the order of the file in one environment
# (so that a value can use an earlier one). The script is parsed, not run.
# Each name must be assigned exactly once at the top level. Returns a named
# list.
map_read_constants <- function(path, names, parent = globalenv()) {
  if (!file.exists(path)) {
    stop("map_read_constants(): file not found: ", path, call. = FALSE)
  }
  ex <- parse(path, keep.source = FALSE)
  env <- new.env(parent = parent)
  found <- character(0)
  for (e in ex) {
    if (is.call(e) && length(e) == 3L &&
        (identical(e[[1]], as.name("<-")) || identical(e[[1]], as.name("="))) &&
        is.name(e[[2]])) {
      nm <- as.character(e[[2]])
      if (nm %in% names) {
        if (nm %in% found) {
          stop("map_read_constants(): ", nm, " is assigned more than once ",
               "at the top level of ", basename(path), ".", call. = FALSE)
        }
        assign(nm, eval(e[[3]], env), envir = env)
        found <- c(found, nm)
      }
    }
  }
  miss <- setdiff(names, found)
  if (length(miss) > 0) {
    stop("map_read_constants(): not assigned at the top level of ",
         basename(path), ": ", paste(miss, collapse = ", "), call. = FALSE)
  }
  mget(names, envir = env)
}

# ---- Coordinates ------------------------------------------------------------------
# Each coordinate of an sfc (longitude and latitude) to `digits` decimals.
# The geometry type and the CRS do not change.
map_round_sfc <- function(g, digits = MAP_DIGITS) {
  crs <- sf::st_crs(g)
  out <- lapply(g, function(x) {
    cl <- class(x)
    y <- unclass(x)
    y <- if (is.list(y)) {
      rapply(y, function(m) round(m, digits), how = "replace")
    } else {
      round(y, digits)
    }
    class(y) <- cl
    y
  })
  sf::st_sfc(out, crs = crs)
}

# The text key "lng,lat" of each point, with `digits` decimals.
map_keys <- function(lng, lat, digits = MAP_DIGITS) {
  sprintf("%.*f,%.*f", digits, lng, digits, lat)
}

# The keys of the vertices of an sfc (or an sf).
map_sfc_keys <- function(g, digits = MAP_DIGITS) {
  co <- sf::st_coordinates(g)
  unique(map_keys(co[, "X"], co[, "Y"], digits))
}

# The points of each call of a leaflet widget (the R object), kp1 of task
# 20.1 (2026-11-28): each lng/lat pair of a list with the numeric elements
# `lng` and `lat`, at any depth (the form of the polygons and the lines of
# leaflet), and for a call of `marker_methods` the two plain arrays of its
# first two arguments (lat, then lng: the form of addCircleMarkers() in
# leaflet 2.2.3, R/layers.R). The pane of a call is the element `pane` of a
# list among its arguments (the options; pn1), or NA.
# Returns a data frame: call (the index of the call), method, pane, lng, lat.
map_call_points <- function(w, marker_methods = MAP_MARKER_METHODS) {
  acc <- list()
  for (i in seq_along(w$x$calls)) {
    cl <- w$x$calls[[i]]
    pts <- list()
    walk <- function(o) {
      if (is.list(o)) {
        if (all(c("lng", "lat") %in% names(o)) && is.numeric(o$lng) &&
            is.numeric(o$lat)) {
          pts[[length(pts) + 1L]] <<- cbind(lng = as.numeric(o$lng),
                                            lat = as.numeric(o$lat))
        } else {
          for (e in o) walk(e)
        }
      }
    }
    walk(cl$args)
    if (cl$method %in% marker_methods && length(cl$args) >= 2L &&
        is.numeric(cl$args[[1]]) && is.numeric(cl$args[[2]])) {
      pts[[length(pts) + 1L]] <- cbind(lng = as.numeric(cl$args[[2]]),
                                       lat = as.numeric(cl$args[[1]]))
    }
    pane <- NA_character_
    for (a in cl$args) {
      if (is.list(a) && !is.null(a$pane) && is.character(a$pane)) {
        pane <- a$pane[1]; break
      }
    }
    if (length(pts) > 0) {
      m <- do.call(rbind, pts)
      acc[[length(acc) + 1L]] <- data.frame(
        call = i, method = cl$method, pane = pane, lng = m[, "lng"],
        lat = m[, "lat"], stringsAsFactors = FALSE)
    }
  }
  if (length(acc) == 0) {
    return(data.frame(call = integer(0), method = character(0),
                      pane = character(0), lng = numeric(0), lat = numeric(0),
                      stringsAsFactors = FALSE))
  }
  do.call(rbind, acc)
}

# Each lng/lat pair in the calls of a leaflet widget (map_call_points()).
# Returns a matrix: lng, lat.
map_widget_points <- function(w) {
  p <- map_call_points(w)
  cbind(lng = p$lng, lat = p$lat)
}

# The bounds of the map: the bounding box of the sfc objects (lng/lat), made
# wider to min_span if narrower, then rounded outward to `digits` decimals.
# Returns c(lng1, lat1, lng2, lat2).
map_bounds <- function(gs, min_span = MAP_MIN_SPAN_DEG, digits = MAP_DIGITS) {
  bb <- do.call(rbind, lapply(gs, function(g) as.numeric(sf::st_bbox(g))))
  b <- c(min(bb[, 1]), min(bb[, 2]), max(bb[, 3]), max(bb[, 4]))
  for (k in 1:2) {
    span <- b[k + 2] - b[k]
    if (span < min_span) {
      mid <- (b[k] + b[k + 2]) / 2
      b[k] <- mid - min_span / 2
      b[k + 2] <- mid + min_span / 2
    }
  }
  # Outward rounding; the 1e-6 keeps a value that is already on the grid
  # of `digits` (79.975 is stored as 79.97499999...) on that grid.
  f <- 10^digits
  c(floor(b[1:2] * f + 1e-6) / f, ceiling(b[3:4] * f - 1e-6) / f)
}

# The JavaScript of htmlwidgets::onRender() for the fit (the Leaflet recipe
# of the tools record): wait for the real size of the frame, then fit the
# bounds so that no control covers them in the first view (mp1, task 19.3,
# 2026-11-26). Each control is in a corner of the map, so a band at the left
# and the right (h), or a band at the top and the bottom (v), keeps the
# bounds free of the controls; the fit uses the bands that give the larger
# scale before the zoom limits (a wide frame: h; a narrow frame: v), so the
# choice also holds when both fits stop at the minimum zoom. The attribution
# line is in the bottom band of both. The choice is written to the
# attribute data-fit of the map element (for the tests). data = list(b =
# c(lng1, lat1, lng2, lat2), pad = pixels).
map_fit_js <- function() {
  paste(
    "function(el, x, data) {",
    "  var map = this, tries = 0, b = data.b, pad = data.pad, legSet = false;",
    "  var box = L.latLngBounds([[b[1], b[0]], [b[3], b[2]]]);",
    # fv1 (task 21.7, 2026-12-05): a visible outline when the map has the
    # keyboard focus (MAP_FOCUS_OUTLINE, MAP_FOCUS_OFFSET); one style
    # element for each page of a map file.
    "  if (!document.getElementById('tn-focus')) {",
    "    var st = document.createElement('style');",
    "    st.id = 'tn-focus';",
    paste0("    st.textContent = 'div.leaflet-container:focus-visible { outline: ",
           MAP_FOCUS_OUTLINE, " !important; outline-offset: ", MAP_FOCUS_OFFSET,
           "; }';"),
    "    document.head.appendChild(st);",
    "  }",
    "  function bands() {",
    "    var c = el.getBoundingClientRect(), s = {l: 0, r: 0, t: 0, b: 0, a: 0};",
    "    var ctl = el.querySelectorAll('.leaflet-control');",
    "    for (var i = 0; i < ctl.length; i++) {",
    "      var r = ctl[i].getBoundingClientRect(), p = ctl[i].parentNode.classList;",
    "      if (r.width === 0 || r.height === 0) continue;",
    "      if (ctl[i].classList.contains('leaflet-control-attribution')) {",
    "        s.a = Math.max(s.a, c.bottom - r.top);",
    "        continue;",
    "      }",
    "      if (p.contains('leaflet-left'))   s.l = Math.max(s.l, r.right - c.left);",
    "      if (p.contains('leaflet-right'))  s.r = Math.max(s.r, c.right - r.left);",
    "      if (p.contains('leaflet-top'))    s.t = Math.max(s.t, r.bottom - c.top);",
    "      if (p.contains('leaflet-bottom')) s.b = Math.max(s.b, c.bottom - r.top);",
    "    }",
    "    s.b = Math.max(s.b, s.a);",
    "    return s;",
    "  }",
    # nw1 (iii) (2026-12-05): a button that shows or hides the legend (the
    # control of the class legend); the legend shows at the load only in a
    # frame of MAP_LEGEND_OPEN_MIN_PX or wider. It runs before bands(), so
    # the fit leaves room only for a legend that shows.
    "  function legend() {",
    "    if (legSet) return;",
    "    legSet = true;",
    "    var leg = el.querySelector('.leaflet-control.legend');",
    "    if (!leg) return;",
    "    var box = L.DomUtil.create('div', 'leaflet-control leaflet-bar tn-legend-toggle');",
    "    var btn = L.DomUtil.create('button', '', box);",
    "    btn.type = 'button';",
    paste0("    btn.textContent = '", MAP_LEGEND_BUTTON, "';"),
    "    btn.title = 'Show or hide the legend';",
    "    btn.style.cssText = 'font:12px/1.2 sans-serif;padding:5px 8px;border:0;background:#fff;cursor:pointer;';",
    "    leg.parentNode.insertBefore(box, leg.nextSibling);",
    "    L.DomEvent.disableClickPropagation(box);",
    "    function show(on) {",
    "      leg.style.display = on ? '' : 'none';",
    "      btn.setAttribute('aria-expanded', on ? 'true' : 'false');",
    "    }",
    paste0("    show(el.clientWidth >= ", MAP_LEGEND_OPEN_MIN_PX, ");"),
    "    L.DomEvent.on(btn, 'click', function () { show(leg.style.display === 'none'); });",
    "  }",
    "  function fit() {",
    "    if ((el.clientHeight > 0 && el.clientWidth > 0) || tries > 120) {",
    "      map.invalidateSize();",
    "      legend();",
    "      var s = bands();",
    "      var h = {paddingTopLeft: [s.l + pad, pad],",
    "               paddingBottomRight: [s.r + pad, s.a + pad]};",
    "      var v = {paddingTopLeft: [pad, s.t + pad],",
    "               paddingBottomRight: [pad, s.b + pad]};",
    "      var z0 = map.getZoom();",
    "      var p1 = map.project(box.getNorthWest(), z0);",
    "      var p2 = map.project(box.getSouthEast(), z0);",
    "      var bw = Math.max(Math.abs(p2.x - p1.x), 1);",
    "      var bh = Math.max(Math.abs(p2.y - p1.y), 1);",
    "      var W = el.clientWidth, H = el.clientHeight;",
    "      var sh = Math.min((W - s.l - s.r - 2 * pad) / bw, (H - s.a - 2 * pad) / bh);",
    "      var sv = Math.min((W - 2 * pad) / bw, (H - s.t - s.b - 2 * pad) / bh);",
    "      el.setAttribute('data-fit', sh >= sv ? 'h' : 'v');",
    "      map.fitBounds(box, sh >= sv ? h : v);",
    "    } else {",
    "      tries = tries + 1;",
    "      window.requestAnimationFrame(fit);",
    "    }",
    "  }",
    "  window.requestAnimationFrame(fit);",
    "}", sep = "\n")
}

# ---- Hover text --------------------------------------------------------------------
# One HTML text for each row of df (all columns text): the value of
# `title_col` in bold, then one line "field: value" for each of `fields`.
# Each value is escaped. The fields must be columns of df. (2026-12-05, hl2
# of task 21.4: a field with a label of `labels` shows the label.)
map_hover_html <- function(df, title_col, fields, labels = MAP_HOVER_LABELS) {
  miss <- setdiff(c(title_col, fields), names(df))
  if (length(miss) > 0) {
    stop("map_hover_html(): column(s) not in the data: ",
         paste(miss, collapse = ", "), call. = FALSE)
  }
  esc <- function(x) htmltools::htmlEscape(ifelse(is.na(x), "NA", x))
  vapply(seq_len(nrow(df)), function(i) {
    lines <- paste0(map_field_label(fields, labels), ": ",
                    esc(unlist(df[i, fields], use.names = FALSE)))
    paste0("<b>", esc(df[[title_col]][i]), "</b><br>",
           paste(lines, collapse = "<br>"))
  }, character(1))
}

# TRUE for each text with no decimal degree (the pattern of check h of
# STEP 18.2, SITE_QA_DEGREE_RE).
map_text_ok <- function(x) !grepl(SITE_QA_DEGREE_RE, x, perl = TRUE)

# kp1 (task 20.1): TRUE for each point whose key is in the list of its pane.
# A point with no pane, or with a pane that is not a name of `allowed`, is
# not allowed. keys, panes: one value for each point; allowed: a named list
# of keys (one element for each pane).
map_keys_by_pane_ok <- function(keys, panes, allowed) {
  ok <- logical(length(keys))
  for (p in unique(panes[!is.na(panes)])) {
    i <- which(panes == p)
    ok[i] <- if (p %in% names(allowed)) keys[i] %in% allowed[[p]] else FALSE
  }
  ok
}

# ---- K1 (i): the check of a leaflet widget before the save ---------------------------
#   w        : the leaflet widget
#   allowed  : the keys (map_keys()) of the points that may be in the map;
#              or (kp1 of task 20.1) a named list of keys, one element for
#              each pane
#   bounds   : c(lng1, lat1, lng2, lat2) of map_bounds()
#   methods  : the leaflet calls that this map may hold
#   texts    : each hover text and each text of a control
# Returns a named list of TRUE/FALSE.
map_check_leaflet <- function(w, allowed, bounds, methods, texts,
                              digits = MAP_DIGITS, tol = MAP_CHECK_TOL_DEG) {
  calls <- vapply(w$x$calls, function(cl) cl$method, character(1))
  cp <- map_call_points(w)
  pts <- cbind(lng = cp$lng, lat = cp$lat)
  keys <- map_keys(pts[, "lng"], pts[, "lat"], digits)
  # kp1 (task 20.1): `allowed` can be a list by pane; a point is allowed
  # only if its call is in a pane of the list and its key is in the list of
  # that pane. A character vector is one list for the whole map (fig_02).
  key_ok <- if (is.list(allowed)) {
    map_keys_by_pane_ok(keys, cp$pane, allowed)
  } else {
    keys %in% allowed
  }
  f <- 10^digits
  fb <- w$x$fitBounds
  hooks <- w$jsHooks$render
  hook_b <- if (length(hooks) == 1L) unlist(hooks[[1]]$data$b) else NULL
  lim <- w$x$limits
  list(
    "calls: each call of the map is on its list" =
      length(calls) > 0 && all(calls %in% methods),
    "coordinates: each point is a point of an allowed kind (Decision 29 point 13)" =
      nrow(pts) > 0 && all(key_ok),
    "coordinates: no point has more decimals than MAP_DIGITS (rd1)" =
      all(abs(pts * f - round(pts * f)) <= tol * f),
    "bounds: fitBounds holds the bounds of the map, as the last view" =
      !is.null(fb) &&
      isTRUE(all.equal(unlist(fb[1:4]), bounds[c(2, 1, 4, 3)], tolerance = 0)),
    "bounds: the fit of onRender holds the same bounds" =
      !is.null(hook_b) && isTRUE(all.equal(hook_b, bounds, tolerance = 0)),
    "limits: the data limits are the range of the points" =
      !is.null(lim) &&
      isTRUE(all.equal(range(lim$lng), range(pts[, "lng"]))) &&
      isTRUE(all.equal(range(lim$lat), range(pts[, "lat"]))),
    "texts: no decimal degree in a hover text or a control" =
      length(texts) > 0 && all(map_text_ok(texts))
  )
}

# ---- Save -------------------------------------------------------------------------
# Save a widget as one self-contained HTML file (mt1): first to a temporary
# folder, then a check of the size (sz1), then a write to `path` only if the
# bytes differ (a file that is the same keeps its time stamp). Returns
# list(status = "written" or "same", bytes).
map_save_widget <- function(w, path, title, background = "white",
                            max_bytes = MAP_MAX_BYTES) {
  if (!rmarkdown::pandoc_available()) {
    stop("map_save_widget(): pandoc is not available; saveWidget() needs it ",
         "for a self-contained file (mt1).", call. = FALSE)
  }
  tmp <- tempfile("mapsave_"); dir.create(tmp)
  on.exit(unlink(tmp, recursive = TRUE))
  f <- file.path(tmp, basename(path))
  htmlwidgets::saveWidget(w, f, selfcontained = TRUE,
                          libdir = file.path(tmp, "lib"),
                          background = background, title = title)
  bytes <- file.size(f)
  if (bytes > max_bytes) {
    stop("map_save_widget(): ", basename(path), " has ", bytes, " bytes, ",
         "more than MAP_MAX_BYTES (", max_bytes, "). No file was written. ",
         "Decision 29 point 2: the author decides.", call. = FALSE)
  }
  new <- readBin(f, "raw", n = bytes)
  if (file.exists(path)) {
    old <- readBin(path, "raw", n = file.size(path))
    if (identical(old, new)) return(list(status = "same", bytes = bytes))
  }
  dir.create(dirname(path), recursive = TRUE, showWarnings = FALSE)
  writeBin(new, path)
  list(status = "written", bytes = bytes)
}

# ---- fig_01: the chart (ch1) -------------------------------------------------------------
# The bars of fig_01 as in scripts/05 STEP 5, from tbl_01 read as text (all
# columns), with the metric RANK_METRIC (change_pct).
#   t01    : tbl_01_reserve_growth.csv as text (site_read_table())
#   k      : the constants of scripts/05 (map_read_constants())
#   fields : the hover fields (MAP_FIG01_HOVER)
# Returns a list: ranked (the bars), stripes, x_lim, n_ranked, n_not_ranked,
# n_facets, facets (the labels), no_panel (the names of the reserves with no
# value in a complex with no bar: the chart has no panel for them; byte
# order).
map_fig01_data <- function(t01, k, fields = MAP_FIG01_HOVER,
                           complexes = LANDSCAPE_COMPLEXES) {
  metric <- suppressWarnings(as.numeric(t01[[k$RANK_METRIC]]))
  bad <- !is.na(t01[[k$RANK_METRIC]]) & is.na(metric)
  if (any(bad)) {
    stop("map_fig01_data(): ", k$RANK_METRIC, " holds text that is not a ",
         "number.", call. = FALSE)
  }
  ok <- !is.na(metric)
  ranked <- t01[ok, , drop = FALSE]
  ranked$metric <- metric[ok]
  not_ranked <- t01[!ok, , drop = FALSE]
  ranked$growth_sign <- factor(
    ifelse(ranked$metric > 0, "Growing",
           ifelse(ranked$metric < 0, "Declining", "No change")),
    levels = c("Growing", "No change", "Declining"))
  lc_present <- complexes[complexes %in% ranked$landscape_complex]
  n_na <- as.integer(table(factor(not_ranked$landscape_complex,
                                  levels = lc_present)))
  pretty <- unname(k$lc_pretty[lc_present])
  lab <- ifelse(n_na > 0, sprintf("%s  (%d not ranked)", pretty, n_na), pretty)
  facet_map <- stats::setNames(lab, lc_present)
  ranked$facet <- factor(facet_map[ranked$landscape_complex],
                         levels = facet_map[lc_present])
  key <- paste(ranked$landscape_complex, ranked$unit_name, sep = "___")
  if (anyDuplicated(key)) {
    stop("map_fig01_data(): two bars share the key landscape + name: ",
         paste(unique(key[duplicated(key)]), collapse = ", "), call. = FALSE)
  }
  ranked$row_key <- stats::reorder(key, ranked$metric)
  shown <- as.data.frame(lapply(ranked[, fields, drop = FALSE],
                                site_fmt_values),
                         check.names = FALSE, stringsAsFactors = FALSE)
  ranked$tip <- map_hover_html(shown, "unit_name",
                               setdiff(fields, "unit_name"))
  ranked$bar_id <- as.character(ranked$unit_id)
  stripes <- data.frame(
    facet = factor(facet_map[lc_present], levels = facet_map[lc_present]),
    fill_band = ifelse(seq_along(lc_present) %% 2 == 1, k$PAPER_ALT, k$PAPER),
    stringsAsFactors = FALSE)
  x_min <- min(0, ranked$metric); x_max <- max(0, ranked$metric)
  x_pad <- (x_max - x_min) * 0.04
  list(ranked = ranked, stripes = stripes,
       x_lim = c(x_min - x_pad, x_max + x_pad),
       n_ranked = nrow(ranked), n_not_ranked = nrow(not_ranked),
       n_facets = length(lc_present), facets = unname(facet_map),
       no_panel = sort(not_ranked$unit_name[
         !not_ranked$landscape_complex %in% lc_present], method = "radix"))
}

# The girafe widget of fig_01 (ch1): the ggplot of scripts/05 STEP 5 with
# interactive bars.
#   font_file : MAP_FIG01_FONT_FILE. FALSE: no font file in the file; the
#               text uses the sans font of the reader's browser (the SVG
#               names the sans font of the machine that runs the script).
#               TRUE: Liberation Sans goes into the file (gdtools; about 2 MB
#               more), so that the text has the same size in each browser.
#               ggiraph 0.9.7 or later sends the Liberation fonts by default
#               (its argument `font_set`); with FALSE the script gives it an
#               empty font set. ggiraph 0.9.6 has no `font_set`.
map_fig01_chart <- function(d, k, element_id, font_file = MAP_FIG01_FONT_FILE) {
  if (font_file) gdtools::register_liberationsans()
  p <- ggplot2::ggplot(d$ranked, ggplot2::aes(x = metric, y = row_key)) +
    ggplot2::geom_rect(data = d$stripes, inherit.aes = FALSE,
                       ggplot2::aes(xmin = -Inf, xmax = Inf, ymin = -Inf,
                                    ymax = Inf, fill = I(fill_band))) +
    ggiraph::geom_col_interactive(
      ggplot2::aes(fill = growth_sign, tooltip = tip, data_id = bar_id),
      width = 0.72) +
    ggplot2::geom_vline(xintercept = 0, colour = k$INK, linewidth = 0.4) +
    # ft1 (2026-12-05): the panels in proportion to their bars, so that the
    # larger text of MAP_FIG01_TEXT_PT fits (ggplot2 4.0.0 or later).
    do.call(ggplot2::facet_wrap,
            c(list(ggplot2::vars(facet), ncol = 1, scales = "free_y",
                   strip.position = "top"),
              if ("space" %in% names(formals(ggplot2::facet_wrap)))
                list(space = "free_y"))) +
    ggplot2::scale_fill_manual(values = k$sign_pal, drop = FALSE,
                               name = NULL) +
    ggplot2::scale_y_discrete(labels = k$y_labeller) +
    ggplot2::scale_x_continuous(limits = d$x_lim) +
    ggplot2::labs(title = MAP_FIG01_TITLE,
                  subtitle = paste(strwrap(sprintf(MAP_FIG01_SUBTITLE,
                                                   k$metric_title),
                                           width = MAP_FIG01_WRAP[["subtitle"]]),
                                   collapse = "\n"),
                  x = k$metric_label, y = NULL,
                  caption = paste(strwrap(paste0("Caveat: ", k$EFFORT_CAVEAT),
                                          width = MAP_FIG01_WRAP[["caption"]]),
                                  collapse = "\n")) +
    k$theme_tiger +
    # ft1 (2026-12-05): the text sizes of the interactive chart (points).
    ggplot2::theme(
      plot.title    = ggplot2::element_text(size = MAP_FIG01_TEXT_PT[["title"]]),
      plot.subtitle = ggplot2::element_text(size = MAP_FIG01_TEXT_PT[["subtitle"]]),
      strip.text    = ggplot2::element_text(size = MAP_FIG01_TEXT_PT[["strip"]]),
      axis.text.y   = ggplot2::element_text(size = MAP_FIG01_TEXT_PT[["axis_y"]]),
      axis.text.x   = ggplot2::element_text(size = MAP_FIG01_TEXT_PT[["axis_x"]]),
      axis.title    = ggplot2::element_text(size = MAP_FIG01_TEXT_PT[["axis_title"]]),
      legend.text   = ggplot2::element_text(size = MAP_FIG01_TEXT_PT[["legend"]]),
      plot.caption  = ggplot2::element_text(size = MAP_FIG01_TEXT_PT[["caption"]]))
  if (font_file) {
    p <- p + ggplot2::theme(text = ggplot2::element_text(
      family = "Liberation Sans"))
  }
  h <- MAP_FIG01_HEIGHT_IN
  height <- max(h[["min"]], h[["base"]] + d$n_ranked * h[["per_bar"]] +
                  d$n_facets * h[["per_facet"]])
  args <- list(
    ggobj = p, width_svg = MAP_FIG01_WIDTH_IN, height_svg = height,
    # The SVG id must differ from the id of the widget (its container):
    # with one id for both, the script of ggiraph finds the container and
    # stops (task 19.3, the chat's test: "reading 'baseVal'").
    canvas_id = paste0("svg_", element_id),
    options = list(
      ggiraph::opts_tooltip(css = paste0(
        "background:#ffffff;color:", k$INK, ";padding:6px 8px;",
        "border:1px solid ", k$GRID, ";font-size:12px;",
        "font-family:Arial,'Liberation Sans',sans-serif;")),
      ggiraph::opts_hover(css = paste0("stroke:", k$INK, ";stroke-width:1;")),
      # No toolbar (no PNG button, no zoom, no fullscreen). `hidden` is given
      # by name: in the development version of ggiraph (0.9.8) the value
      # that saveaspng = FALSE sets is lost when the options merge.
      ggiraph::opts_toolbar(saveaspng = FALSE,
                            hidden = c("selection", "zoom", "misc")),
      ggiraph::opts_sizing(rescale = TRUE)))
  has_font_set <- "font_set" %in% names(formals(ggiraph::girafe))
  if (font_file) {
    if (has_font_set) {
      args$font_set <- gdtools::font_set(sans = gdtools::font_liberation("sans"))
    } else {
      args$dependencies <- list(gdtools::liberationsansHtmlDependency())
    }
  } else if (has_font_set) {
    args$font_set <- gdtools::font_set()
  }
  w <- do.call(ggiraph::girafe, args)
  w$elementId <- element_id
  # No page padding in the saved file (htmlwidgets puts 40 px by default),
  # so that the SVG fills the frame of its page (fr1).
  w$sizingPolicy$padding <- 0
  w$sizingPolicy$browser$padding <- 0
  list(widget = w, height_in = height, plot = p)
}

# ---- fig_02: the map (fg1) --------------------------------------------------------------
# The class of each value as in scripts/05 STEP 6: NA -> "No estimate"; a
# real 0 -> the first class ("0 (real)"); else the class of the fixed
# breaks. Returns a factor with the levels of the labels and "No estimate".
map_bin_pop <- function(x, breaks, labels) {
  lab <- as.character(cut(x, breaks = breaks, labels = labels, right = FALSE,
                          include.lowest = TRUE))
  lab[is.na(x)] <- "No estimate"
  factor(lab, levels = c(labels, "No estimate"))
}

# The JavaScript of htmlwidgets::onRender() for the rounds of fig_02 (fs2,
# task 19.4, 2026-11-26): the reserve outlines are in the file once, each
# with its id; the radio buttons (empty base groups, one for each round)
# change the fill colour, the hover label and the popup of each outline.
# The weight of an outline on hover (the highlight) is set here too, so
# that a mouse-out keeps the colour of the round. data: ids (the layer ids
# of the outlines), fill and tip (for each round, one value for each id, in
# the order of ids), first (the round shown first), w and hw (the weights).
map_rounds_js <- function() {
  paste(
    "function(el, x, data) {",
    "  var map = this, ids = data.ids;",
    "  function shape(id) { return map.layerManager.getLayer('shape', id); }",
    "  function show(yr) {",
    "    var f = data.fill[yr], t = data.tip[yr];",
    "    if (!f || !t) return;",
    "    for (var i = 0; i < ids.length; i++) {",
    "      var s = shape(ids[i]);",
    "      if (!s) continue;",
    "      s.setStyle({fillColor: f[i]});",
    "      if (s.getTooltip()) s.setTooltipContent(t[i]);",
    "      if (s.getPopup()) s.setPopupContent(t[i]);",
    "    }",
    "    el.setAttribute('data-round', yr);",
    "  }",
    "  for (var i = 0; i < ids.length; i++) {",
    "    var s = shape(ids[i]);",
    "    if (!s) continue;",
    "    s.on('mouseover', function() { this.setStyle({weight: data.hw}); this.bringToFront(); });",
    "    s.on('mouseout', function() { this.setStyle({weight: data.w}); });",
    "  }",
    "  map.on('baselayerchange', function(e) { show(e.name); });",
    "  show(data.first);",
    "}", sep = "\n")
}

# The leaflet widget of fig_02: the reserve outlines, the state lines, the
# radio buttons of the rounds (the round of `first` shows first) and the
# legend with the title of the map (a draft) as its heading. The data
# sources and the basemap are in the attribution line (T2 of Decision 29
# point 10). mb1 (task 19.3): no text box in the map; the caveat and the
# names of the reserves with no polygon are page text (the caption). fs2
# (task 19.4): the outlines are in the file once (layer id = unit_id); the
# colours and the hover texts of each round are data of the onRender hook
# (map_rounds_js()), with the fit (map_fit_js()) in the same one hook.
#   res     : the reserves with a polygon, in lng/lat, rounded (sf), with
#             unit_id, unit_name, state and pop_<year>
#   states  : the state polygons, in lng/lat, rounded (sfc or sf)
#   k       : the constants of scripts/05
# Returns a list: widget, bounds, texts, keys (the allowed points), classes
# (a table of the classes by round), methods.
map_fig02_map <- function(res, states, k, element_id,
                          rounds = MAP_FIG02_ROUNDS, first = MAP_FIG02_FIRST,
                          max_zoom = MAP_MAX_ZOOM[[element_id]]) {
  ramp <- c(k$POP_RAMP, "No estimate" = k$NO_ESTIMATE_COL)
  bounds <- map_bounds(list(sf::st_geometry(res), sf::st_geometry(states)))
  order_rounds <- c(first, setdiff(rev(rounds), first))
  ids <- as.character(res$unit_id)
  if (anyNA(ids) || anyDuplicated(ids)) {
    stop("map_fig02_map(): each reserve needs a unique unit_id.", call. = FALSE)
  }
  texts <- MAP_FIG02_SOURCES
  classes <- list(); fill <- list(); tips <- list()
  for (yr in order_rounds) {
    y <- as.character(yr)
    pop <- suppressWarnings(as.numeric(res[[paste0("pop_", yr)]]))
    cls <- map_bin_pop(pop, k$POP_BREAKS, k$POP_LABELS)
    classes[[y]] <- table(cls)
    hv <- data.frame(unit_name = res$unit_name, state = res$state,
                     round = y,
                     estimate = ifelse(is.na(pop), "No estimate",
                                       site_fmt_values(as.character(pop))),
                     class = as.character(cls), stringsAsFactors = FALSE)
    hv <- hv[, MAP_FIG02_HOVER]
    tips[[y]] <- map_hover_html(hv, "unit_name",
                                setdiff(MAP_FIG02_HOVER, "unit_name"))
    fill[[y]] <- unname(ramp[as.character(cls)])
    texts <- c(texts, tips[[y]])
  }
  f1 <- as.character(first)
  legend_title <- paste0(
    "<div style='max-width:", MAP_FIG02_LEGEND_WIDTH_PX,
    "px;white-space:normal;line-height:1.25;'>",
    htmltools::htmlEscape(MAP_FIG02_TITLE),
    "<br><span style='font-weight:normal;'>Tigers within reserve</span>",
    # ec1 of task 20.1 (proposal section 7): the line of the census caveat.
    "<br><span style='font-weight:normal;font-size:11px;'>",
    htmltools::htmlEscape(MAP_FIG02_CAVEAT), "</span></div>")
  texts <- c(texts, legend_title)
  hook_js <- paste0("function(el, x, data) {\n  (", map_fit_js(),
                    ").call(this, el, x, data);\n  (", map_rounds_js(),
                    ").call(this, el, x, data);\n}")
  m <- leaflet::leaflet(
    options = leaflet::leafletOptions(minZoom = MAP_MIN_ZOOM,
                                      maxZoom = max_zoom,
                                      zoomSnap = MAP_ZOOM_SNAP,
                                      zoomDelta = MAP_ZOOM_DELTA),
    elementId = element_id) |>
    leaflet::addProviderTiles(MAP_BASEMAP) |>
    leaflet::addPolygons(data = sf::st_geometry(states), fill = FALSE,
                         color = k$STATE_LINE, weight = 0.8, opacity = 1,
                         options = leaflet::pathOptions(
                           attribution = MAP_FIG02_SOURCES)) |>
    leaflet::addPolygons(
      data = sf::st_geometry(res), layerId = ids,
      fillColor = fill[[f1]], fillOpacity = MAP_FILL_OPACITY,
      color = k$INK, weight = MAP_FIG02_WEIGHT[["line"]], opacity = 1,
      label = lapply(tips[[f1]], htmltools::HTML), popup = tips[[f1]],
      labelOptions = leaflet::labelOptions(textsize = "12px",
                                           direction = "auto")) |>
    leaflet::addLayersControl(
      baseGroups = as.character(order_rounds),
      options = leaflet::layersControlOptions(collapsed = FALSE),
      position = "topright") |>
    leaflet::addLegend(position = "bottomright", colors = unname(ramp),
                       labels = names(ramp), opacity = 1,
                       title = legend_title) |>
    leaflet::fitBounds(bounds[1], bounds[2], bounds[3], bounds[4]) |>
    htmlwidgets::onRender(hook_js, data = list(
      b = bounds, pad = MAP_FIT_PAD_PX, ids = as.list(ids), first = f1,
      fill = lapply(fill, as.list), tip = lapply(tips, as.list),
      w = MAP_FIG02_WEIGHT[["line"]], hw = MAP_FIG02_WEIGHT[["hover"]]))
  keys <- unique(c(map_sfc_keys(res), map_sfc_keys(states)))
  list(widget = m, bounds = bounds, texts = texts, keys = keys,
       classes = classes, fill = fill, tips = tips, ids = ids,
       methods = c("addProviderTiles", "addPolygons", "addLayersControl",
                   "addLegend"))
}

# ---- The second path: the QA of the saved files (K1 (ii); task 19.4) -------------
# STEP 19.2 reads each saved file, not the widget object: the JSON of the
# widget in the file, the HTML around it, and the source layers and tables
# again. Each function returns TRUE/FALSE checks with a value (counts and
# names only; no coordinate goes to the console or to the QA table).

# One saved file: list(html, bytes, md5, ids (the data-for of each widget),
# json (the parsed JSON of each widget)).
map_qa_read <- function(path) {
  bytes <- file.size(path)
  html <- readChar(path, bytes, useBytes = TRUE)
  Encoding(html) <- "UTF-8"
  re <- '(?s)<script type="application/json" data-for="([^"]*)">(.*?)</script>'
  m <- regmatches(html, gregexpr(re, html, perl = TRUE))[[1]]
  ids <- sub(re, "\\1", m, perl = TRUE)
  json <- lapply(sub(re, "\\2", m, perl = TRUE), function(b) {
    jsonlite::fromJSON(b, simplifyVector = TRUE, simplifyDataFrame = FALSE,
                       simplifyMatrix = FALSE)
  })
  list(html = html, bytes = bytes, md5 = unname(tools::md5sum(path)),
       ids = ids, json = json)
}

# The lng/lat pairs of each object with the names lng and lat in a parsed
# JSON list. An object with lng and lat of different lengths, or not
# numbers, is counted in `bad`. Returns list(pts (a matrix lng, lat), bad).
map_qa_points <- function(o) {
  acc <- list(); bad <- 0L
  walk <- function(o) {
    if (!is.list(o)) return(invisible())
    nm <- names(o)
    if (!is.null(nm) && any(c("lng", "lat") %in% nm)) {
      if (all(c("lng", "lat") %in% nm) && is.numeric(o[["lng"]]) &&
          is.numeric(o[["lat"]]) && length(o[["lng"]]) == length(o[["lat"]])) {
        acc[[length(acc) + 1L]] <<- cbind(lng = o[["lng"]], lat = o[["lat"]])
      } else {
        bad <<- bad + 1L
      }
      return(invisible())
    }
    for (e in o) walk(e)
  }
  walk(o)
  pts <- if (length(acc) == 0) {
    matrix(numeric(0), 0, 2, dimnames = list(NULL, c("lng", "lat")))
  } else do.call(rbind, acc)
  list(pts = pts, bad = bad)
}

# The points of each call of a parsed JSON widget (kp1 of task 20.1; a
# second path to map_call_points()): the lng/lat objects of the arguments
# (map_qa_points()) and, for a call of `marker_methods`, the first two
# arguments as the arrays lat and lng (leaflet 2.2.3 writes the markers so).
# A marker call whose first two arguments are not two number arrays of one
# length is counted in `bad`. The pane of a call is the element `pane` of an
# object among its arguments. Returns list(pts = a data frame call, method,
# pane, lng, lat; bad).
map_qa_call_points <- function(calls, marker_methods = MAP_MARKER_METHODS) {
  acc <- list(); bad <- 0L
  for (i in seq_along(calls)) {
    cl <- calls[[i]]
    meth <- as.character(cl$method)
    args <- cl$args
    pane <- NA_character_
    for (a in args) {
      if (is.list(a) && !is.null(a[["pane"]])) {
        pane <- as.character(a[["pane"]])[1]; break
      }
    }
    wp <- map_qa_points(args)
    bad <- bad + wp$bad
    m <- wp$pts
    if (meth %in% marker_methods) {
      la <- if (length(args) >= 1L) args[[1]] else NULL
      ln <- if (length(args) >= 2L) args[[2]] else NULL
      if (is.numeric(la) && is.numeric(ln) && length(la) == length(ln) &&
          length(la) > 0) {
        m <- rbind(m, cbind(lng = as.numeric(ln), lat = as.numeric(la)))
      } else {
        bad <- bad + 1L
      }
    }
    if (nrow(m) > 0) {
      acc[[length(acc) + 1L]] <- data.frame(call = i, method = meth,
                                            pane = pane, lng = m[, 1],
                                            lat = m[, 2],
                                            stringsAsFactors = FALSE)
    }
  }
  pts <- if (length(acc) == 0) {
    data.frame(call = integer(0), method = character(0), pane = character(0),
               lng = numeric(0), lat = numeric(0), stringsAsFactors = FALSE)
  } else do.call(rbind, acc)
  list(pts = pts, bad = bad)
}

# TRUE for each point whose key is in the list of its pane (kp1; a second
# path to map_keys_by_pane_ok()).
map_qa_pane_ok <- function(keys, panes, allowed) {
  ok <- rep(FALSE, length(keys))
  have <- !is.na(panes) & panes %in% names(allowed)
  for (p in unique(panes[have])) {
    i <- which(panes == p & have)
    ok[i] <- keys[i] %in% allowed[[p]]
  }
  ok
}

# Each text of a parsed JSON list (the names not included).
map_qa_strings <- function(o) {
  unname(unlist(rapply(list(o), function(x) x, classes = "character",
                       how = "unlist")))
}

# The references of an HTML text to another place: a script, a style
# sheet or an image with a src or href that is not a data: URI, and each
# frame. The text inside a script is not read (the libraries hold tags as
# text, for example the credits of other basemaps).
map_qa_external <- function(html) {
  html <- gsub("(?s)(<script\\b[^>]*>).*?</script>", "\\1</script>", html,
               perl = TRUE)
  tags <- regmatches(html, gregexpr("<(script|link|iframe|img)\\b[^>]*>",
                                    html, perl = TRUE, ignore.case = TRUE))[[1]]
  ref <- grepl("\\b(src|href)\\s*=\\s*[\"']?(?!data:)[^\"'\\s>]+", tags,
               perl = TRUE, ignore.case = TRUE)
  is_frame <- grepl("^<iframe", tags, ignore.case = TRUE)
  substr(tags[ref | is_frame], 1, 60)
}

# The text keys "lng,lat" of the vertices of a layer (sf or sfc), in
# lng/lat and rounded to `digits` decimals: the allowed points of the file.
map_qa_keys <- function(g, digits = MAP_DIGITS) {
  xy <- sf::st_coordinates(sf::st_transform(sf::st_geometry(g), CRS_WGS84))
  xy <- round(xy[, c("X", "Y"), drop = FALSE], digits)
  unique(sprintf("%.*f,%.*f", digits, xy[, 1], digits, xy[, 2]))
}

# HTML entities back to text (one level).
map_qa_unescape <- function(x) {
  x <- gsub("&lt;", "<", x, fixed = TRUE)
  x <- gsub("&gt;", ">", x, fixed = TRUE)
  x <- gsub("&quot;", "\"", x, fixed = TRUE)
  x <- gsub("&#39;", "'", x, fixed = TRUE)
  gsub("&amp;", "&", x, fixed = TRUE)
}

# A hover text "<b>name</b><br>field: value<br>..." as a named character
# vector (".name" and the fields), the values unescaped. (2026-12-05, hl2:
# a label of `labels` (MAP_HOVER_LABELS) is named by its field.)
map_qa_tip_fields <- function(tip, labels = MAP_HOVER_LABELS) {
  parts <- strsplit(tip, "<br>", fixed = TRUE)[[1]]
  nm <- map_qa_unescape(sub("^<b>(.*)</b>$", "\\1", parts[1]))
  kv <- parts[-1]
  key <- sub(": .*$", "", kv)
  back <- match(key, unname(labels))
  key[!is.na(back)] <- names(labels)[back[!is.na(back)]]
  val <- map_qa_unescape(sub("^[^:]*: ", "", kv))
  c(.name = nm, stats::setNames(val, key))
}

# The checks of one saved leaflet map file that hold for each map.
#   rd      : map_qa_read() of the file
#   stem    : the name of the file without .html (the widget id)
#   allowed : the allowed points (map_qa_keys() of the source layers); or
#             (kp1 of task 20.1) a named list of keys, one element for each
#             pane
#   methods : the calls that the file may hold (MAP_QA_METHODS)
# Returns a data frame: group, check, value, pass.
map_qa_leaflet <- function(rd, stem, allowed, methods,
                           max_zoom = MAP_MAX_ZOOM[[stem]],
                           max_bytes = MAP_MAX_BYTES, digits = MAP_DIGITS,
                           tol = MAP_CHECK_TOL_DEG) {
  out <- list()
  add <- function(group, check, value, pass) {
    out[[length(out) + 1L]] <<- data.frame(
      group = group, check = check, value = as.character(value),
      pass = isTRUE(pass), stringsAsFactors = FALSE)
  }
  one <- length(rd$ids) == 1L && identical(rd$ids, stem)
  add("file", "one widget in the file, with the id of the file",
      paste(length(rd$ids), "widget(s)"), one)
  ext <- map_qa_external(rd$html)
  add("file", "self-contained: no script, style sheet, image or frame from another place",
      paste(length(ext), "reference(s)"), length(ext) == 0)
  add("file", "the size is at most MAP_MAX_BYTES (sz1)",
      paste(format(rd$bytes, big.mark = ","), "bytes"), rd$bytes <= max_bytes)
  add("file", "the MD5 of the file (read by check l of STEP 18.2)", rd$md5, TRUE)
  if (!one) return(do.call(rbind, out))
  j <- rd$json[[1]]
  calls <- vapply(j$x$calls, function(cl) as.character(cl$method), character(1))
  add("layers", "each call of the file is on MAP_QA_METHODS (no other layer)",
      paste(unique(calls), collapse = ", "),
      length(calls) > 0 && all(calls %in% methods))
  tiles <- Filter(function(cl) identical(cl$method, "addProviderTiles"), j$x$calls)
  add("layers", "one basemap, MAP_BASEMAP (bm1)",
      paste(vapply(tiles, function(cl) as.character(cl$args[[1]]), ""),
            collapse = ", "),
      length(tiles) == 1L && identical(as.character(tiles[[1]]$args[[1]]),
                                       MAP_BASEMAP))
  # The points (kp1 of task 20.1): the lng/lat objects and the marker arrays
  # of each call (map_qa_call_points()), and each lng/lat object of the
  # other parts of the file but the data limits (checked below).
  cp <- map_qa_call_points(j$x$calls)
  wo <- map_qa_points(list(j[setdiff(names(j), "x")],
                           j$x[setdiff(names(j$x), c("limits", "calls"))]))
  pts <- rbind(cbind(lng = cp$pts$lng, lat = cp$pts$lat), wo$pts)
  keys <- sprintf("%.*f,%.*f", digits, pts[, 1], digits, pts[, 2])
  n_call <- nrow(cp$pts)
  n_bad <- if (is.list(allowed)) {
    # One list for each pane: a point of a call with no pane of the list,
    # or outside a call, is not allowed.
    sum(!map_qa_pane_ok(keys[seq_len(n_call)], cp$pts$pane, allowed)) +
      nrow(wo$pts)
  } else {
    sum(!keys %in% allowed)
  }
  n_obj_bad <- cp$bad + wo$bad
  add("coordinates",
      "each point is a point of an allowed kind (Decision 29 point 13, K1 (ii))",
      paste0(format(nrow(pts), big.mark = ","), " points; ", n_bad,
             " not allowed; ", n_obj_bad, " objects that are not pairs"),
      nrow(pts) > 0 && n_bad == 0 && n_obj_bad == 0)
  f <- 10^digits
  n_dig <- sum(abs(pts * f - round(pts * f)) > tol * f)
  add("coordinates", "no point has more decimals than MAP_DIGITS (rd1)",
      paste(n_dig, "points"), n_dig == 0)
  fb <- suppressWarnings(as.numeric(unlist(j$x$fitBounds[1:4])))
  hooks <- j$jsHooks$render
  hb <- if (length(hooks) == 1L) suppressWarnings(as.numeric(unlist(hooks[[1]]$data$b))) else NULL
  box_ok <- length(fb) == 4 && !anyNA(fb) && length(hb) == 4 &&
    isTRUE(all.equal(hb, fb[c(2, 1, 4, 3)], tolerance = 0)) && nrow(pts) > 0
  if (box_ok) {
    r_lng <- range(pts[, 1]); r_lat <- range(pts[, 2])
    slack <- function(r, lo, hi) {
      (hi - lo) <= max(diff(r), MAP_MIN_SPAN_DEG) + 2 * 10^-digits + tol
    }
    box_ok <- hb[1] <= r_lng[1] + tol && hb[3] >= r_lng[2] - tol &&
      hb[2] <= r_lat[1] + tol && hb[4] >= r_lat[2] - tol &&
      slack(r_lng, hb[1], hb[3]) && slack(r_lat, hb[2], hb[4]) &&
      all(abs(hb * f - round(hb * f)) <= tol * f)
  }
  add("bounds",
      "fitBounds and the fit of onRender hold one box: it holds each point and is no wider than needed",
      if (box_ok) "the same box" else "not the same, or too wide", box_ok)
  lim <- j$x$limits
  lim_ok <- !is.null(lim) && nrow(pts) > 0 &&
    isTRUE(all.equal(range(as.numeric(lim$lng)), range(pts[, 1]))) &&
    isTRUE(all.equal(range(as.numeric(lim$lat)), range(pts[, 2])))
  add("bounds", "the data limits of the file are the range of the points",
      if (lim_ok) "the range" else "not the range", lim_ok)
  zo <- j$x$options
  add("zoom", "the minimum and the maximum zoom are MAP_MIN_ZOOM and MAP_MAX_ZOOM (Z2, zm1)",
      paste0(zo$minZoom %||% "none", " and ", zo$maxZoom %||% "none"),
      identical(as.numeric(zo$minZoom), as.numeric(MAP_MIN_ZOOM)) &&
        identical(as.numeric(zo$maxZoom), as.numeric(max_zoom)))
  txt <- map_qa_strings(j)
  n_deg <- sum(grepl(SITE_QA_DEGREE_RE, txt, perl = TRUE))
  add("texts", "no text of the file holds a decimal degree (as check h)",
      paste(n_deg, "of", length(txt), "texts"), n_deg == 0)
  do.call(rbind, out)
}

# The checks of the saved file of fig_02 that are its own (fs2, fg1, hv1).
#   rd     : map_qa_read() of the file
#   res    : the reserve layer as read (all reserves; unit_id, unit_name,
#            state, geometry_present, pop_<year>)
#   states : the state layer as read
#   k      : the constants of scripts/05
# Returns a data frame: group, check, value, pass.
map_qa_fig02 <- function(rd, res, states, k, rounds = MAP_FIG02_ROUNDS,
                         first = MAP_FIG02_FIRST, fields = MAP_FIG02_HOVER) {
  out <- list()
  add <- function(group, check, value, pass) {
    out[[length(out) + 1L]] <<- data.frame(
      group = group, check = check, value = as.character(value),
      pass = isTRUE(pass), stringsAsFactors = FALSE)
  }
  j <- rd$json[[1]]
  polys <- Filter(function(cl) identical(cl$method, "addPolygons"), j$x$calls)
  has <- as.logical(res$geometry_present) & !sf::st_is_empty(res)
  src <- res[has, ]
  n_feat <- function(cl) length(cl$args[[1]])
  st_call <- Filter(function(cl) isFALSE(cl$args[[4]]$fill), polys)
  add("layers", "the state lines: one layer, no fill, one feature for each feature of the state layer",
      paste(length(st_call), "layer(s);",
            if (length(st_call) == 1) n_feat(st_call[[1]]) else "-", "of",
            nrow(states), "features"),
      length(st_call) == 1L && n_feat(st_call[[1]]) == nrow(states))
  rs_call <- Filter(function(cl) !is.null(cl$args[[2]]), polys)
  rs_ids <- if (length(rs_call) == 1) as.character(unlist(rs_call[[1]]$args[[2]])) else character(0)
  add("layers", "the reserve outlines: one layer, once (fs2), one feature with its unit_id for each reserve with a polygon",
      paste(length(rs_call), "layer(s);", length(rs_ids), "of", nrow(src),
            "reserves"),
      length(polys) == 2L && length(rs_call) == 1L &&
        n_feat(rs_call[[1]]) == nrow(src) &&
        identical(rs_ids, as.character(src$unit_id)))
  lc <- Filter(function(cl) identical(cl$method, "addLayersControl"), j$x$calls)
  base <- if (length(lc) == 1) as.character(unlist(lc[[1]]$args[[1]])) else character(0)
  add("rounds", "the radio buttons: one for each round of MAP_FIG02_ROUNDS, MAP_FIG02_FIRST first (fg1)",
      paste(base, collapse = ", "),
      setequal(base, as.character(rounds)) && length(base) == length(rounds) &&
        identical(base[1], as.character(first)))
  hd <- if (length(j$jsHooks$render) == 1) j$jsHooks$render[[1]]$data else list()
  ramp <- c(k$POP_RAMP, "No estimate" = k$NO_ESTIMATE_COL)
  n_tip <- 0L; bad_tip <- 0L; bad_col <- 0L; bad_cls <- 0L
  for (yr in as.character(rounds)) {
    fl <- as.character(unlist(hd$fill[[yr]])); tp <- as.character(unlist(hd$tip[[yr]]))
    pop <- suppressWarnings(as.numeric(src[[paste0("pop_", yr)]]))
    if (length(fl) != nrow(src) || length(tp) != nrow(src)) {
      bad_tip <- bad_tip + nrow(src); next
    }
    for (i in seq_len(nrow(src))) {
      n_tip <- n_tip + 1L
      v <- map_qa_tip_fields(tp[i])
      est <- if (is.na(pop[i])) "No estimate" else NA_character_
      e_ok <- !is.na(v["estimate"]) &&
        (if (is.na(pop[i])) identical(unname(v["estimate"]), "No estimate") else
          isTRUE(suppressWarnings(as.numeric(gsub(",", "", v["estimate"]))) == pop[i]))
      ok <- identical(unname(v[".name"]), src$unit_name[i]) &&
        identical(unname(v["state"]), src$state[i]) &&
        identical(unname(v["round"]), yr) && e_ok &&
        identical(names(v)[-1], setdiff(fields, "unit_name"))
      if (!ok) bad_tip <- bad_tip + 1L
      cls_want <- if (is.na(pop[i])) "No estimate" else
        k$POP_LABELS[findInterval(pop[i], k$POP_BREAKS, rightmost.closed = TRUE)]
      if (!identical(unname(v["class"]), cls_want)) bad_cls <- bad_cls + 1L
      if (!identical(fl[i], unname(ramp[cls_want]))) bad_col <- bad_col + 1L
    }
  }
  add("rounds", "the hover texts: for each reserve and round, the name, the state, the round and the estimate of the layer (hv1, fs2)",
      paste(n_tip, "texts;", bad_tip, "not as the layer"),
      n_tip == nrow(src) * length(rounds) && bad_tip == 0)
  add("rounds", "the classes: each class of a hover text is the class of the estimate (the breaks of scripts/05)",
      paste(bad_cls, "not the class"), n_tip > 0 && bad_cls == 0)
  add("rounds", "the colours: each colour is the colour of the class in the legend of scripts/05",
      paste(bad_col, "not the colour"), n_tip > 0 && bad_col == 0)
  f1 <- as.character(first)
  arg_chr <- function(i) {
    if (length(rs_call) == 1) as.character(unlist(rs_call[[1]]$args[[i]])) else character(0)
  }
  fc1 <- if (length(rs_call) == 1) as.character(unlist(rs_call[[1]]$args[[4]]$fillColor)) else character(0)
  tip1 <- as.character(unlist(hd$tip[[f1]]))
  add("rounds", "the first view: the colours, the popups and the labels of the layer are those of MAP_FIG02_FIRST",
      f1, length(tip1) > 0 &&
        identical(fc1, as.character(unlist(hd$fill[[f1]]))) &&
        identical(arg_chr(5), tip1) && identical(arg_chr(7), tip1))
  lg <- Filter(function(cl) identical(cl$method, "addLegend"), j$x$calls)
  lg_ok <- length(lg) == 1L &&
    identical(as.character(unlist(lg[[1]]$args[[1]]$colors)), unname(ramp)) &&
    identical(as.character(unlist(lg[[1]]$args[[1]]$labels)), names(ramp))
  add("layers", "the legend: the classes and the colours of scripts/05, with No estimate",
      paste(length(ramp), "classes"), lg_ok)
  # ec1 of task 20.1 (T2; proposal section 7): the heading of the legend
  # holds the title and the line of the census caveat.
  lg_title <- if (length(lg) == 1L) map_qa_unescape(as.character(
    lg[[1]]$args[[1]]$title %||% "")) else ""
  cav_ok <- grepl(MAP_FIG02_TITLE, lg_title, fixed = TRUE) &&
    grepl(MAP_FIG02_CAVEAT, lg_title, fixed = TRUE)
  add("texts", "the heading of the legend holds the title and the line of the census caveat (T2, ec1)",
      if (cav_ok) "the title and the caveat" else "not found", cav_ok)
  do.call(rbind, out)
}

# The checks of the saved file of the chart fig_01 (ch1): one interactive
# bar for each reserve with a value, the hover text of each bar against
# tbl_01, no geometry.
#   rd     : map_qa_read() of the file
#   stem   : the name of the file without .html
#   t01    : tbl_01 as text; metric: the metric of the bars
# Returns a data frame: group, check, value, pass.
map_qa_chart <- function(rd, stem, t01, metric, fields = MAP_FIG01_HOVER,
                         max_bytes = MAP_MAX_BYTES) {
  out <- list()
  add <- function(group, check, value, pass) {
    out[[length(out) + 1L]] <<- data.frame(
      group = group, check = check, value = as.character(value),
      pass = isTRUE(pass), stringsAsFactors = FALSE)
  }
  one <- length(rd$ids) == 1L && identical(rd$ids, stem)
  add("file", "one widget in the file, with the id of the file",
      paste(length(rd$ids), "widget(s)"), one)
  ext <- map_qa_external(rd$html)
  add("file", "self-contained: no script, style sheet, image or frame from another place",
      paste(length(ext), "reference(s)"), length(ext) == 0)
  add("file", "the size is at most MAP_MAX_BYTES (sz1)",
      paste(format(rd$bytes, big.mark = ","), "bytes"), rd$bytes <= max_bytes)
  add("file", "the MD5 of the file (read by check l of STEP 18.2)", rd$md5, TRUE)
  if (!one) return(do.call(rbind, out))
  j <- rd$json[[1]]
  svg <- as.character(j$x$html %||% "")
  el <- regmatches(svg, gregexpr("<[a-z]+\\b[^>]*\\bdata-id='[^']*'[^>]*>", svg,
                                 perl = TRUE))[[1]]
  ids <- sub("^.*\\bdata-id='([^']*)'.*$", "\\1", el, perl = TRUE)
  tips <- ifelse(grepl("\\btitle='", el, perl = TRUE),
                 sub("^.*\\btitle='([^']*)'.*$", "\\1", el, perl = TRUE), NA)
  has_v <- !is.na(suppressWarnings(as.numeric(t01[[metric]])))
  want <- as.character(t01$unit_id[has_v])
  add("bars", "one interactive bar for each reserve of tbl_01 with a value, with its unit_id",
      paste(length(ids), "bars;", sum(has_v), "reserves with a value"),
      length(ids) == sum(has_v) && setequal(ids, want) && !anyDuplicated(ids))
  bad <- 0L
  for (i in seq_along(ids)) {
    r <- match(ids[i], as.character(t01$unit_id))
    # ggiraph writes the hover text escaped twice in the SVG of the file.
    v <- if (is.na(tips[i])) c(.name = NA) else
      map_qa_tip_fields(map_qa_unescape(map_qa_unescape(tips[i])))
    ok <- !is.na(r) && identical(unname(v[".name"]), t01$unit_name[r]) &&
      identical(names(v)[-1], setdiff(fields, "unit_name"))
    if (!ok) bad <- bad + 1L
  }
  add("bars", "each bar has a hover text with the name of its reserve and the fields of MAP_FIG01_HOVER (hv1)",
      paste(bad, "of", length(ids), "not as tbl_01"), length(ids) > 0 && bad == 0)
  wp <- map_qa_points(j)
  add("coordinates", "no geometry in the file: no lng/lat object (Decision 29 point 14)",
      paste(nrow(wp$pts) + wp$bad, "objects"), nrow(wp$pts) == 0 && wp$bad == 0)
  txt <- c(map_qa_strings(j), map_qa_unescape(map_qa_unescape(tips[!is.na(tips)])))
  n_deg <- sum(grepl(SITE_QA_DEGREE_RE, txt, perl = TRUE))
  add("texts", "no text of the file holds a decimal degree (as check h)",
      paste(n_deg, "texts"), n_deg == 0)
  do.call(rbind, out)
}

# The hand-made case of STEP 19.2. Made-up values and files in a temporary
# folder only. Returns a data frame: check, pass.
map_qa_self_test <- function() {
  tmp <- tempfile("mapqa_"); dir.create(tmp)
  on.exit(unlink(tmp, recursive = TRUE))
  sq <- sf::st_sfc(sf::st_polygon(list(rbind(
    c(77.12346, 20.98765), c(77.3, 20.98765), c(77.3, 21.2),
    c(77.12346, 21.2), c(77.12346, 20.98765)))), crs = CRS_WGS84)
  allowed <- map_qa_keys(sq, 5L)
  bx <- c(77.12346, 20.98765, 77.3, 21.2)
  # (2026-12-05) minZoom is MAP_MIN_ZOOM, as in the real maps: the check
  # "zoom" of map_qa_leaflet() compares it with MAP_MIN_ZOOM (it was a
  # literal 4, so the case failed when MAP_MIN_ZOOM became 3.5).
  w <- leaflet::leaflet(elementId = "t_map",
                        options = leaflet::leafletOptions(minZoom = MAP_MIN_ZOOM, maxZoom = 9)) |>
    leaflet::addProviderTiles(MAP_BASEMAP) |>
    leaflet::addPolygons(data = sq, label = "A: 1") |>
    leaflet::fitBounds(bx[1], bx[2], bx[3], bx[4]) |>
    htmlwidgets::onRender("function(el, x, data) {}",
                          data = list(b = bx, pad = 8L))
  f <- file.path(tmp, "t_map.html")
  map_save_widget(w, f, "t")
  meth <- c("addProviderTiles", "addPolygons")
  run <- function(path, ...) {
    q <- map_qa_leaflet(map_qa_read(path), "t_map", allowed, meth, max_zoom = 9, ...)
    stats::setNames(q$pass, paste(q$group, q$check))
  }
  ok <- run(f)
  html <- readChar(f, file.size(f), useBytes = TRUE)
  plant <- function(from, to, name) {
    p <- file.path(tmp, name)
    writeChar(sub(from, to, html, fixed = TRUE), p, eos = NULL, useBytes = TRUE)
    p
  }
  g <- function(r, pat) r[grepl(pat, names(r), fixed = TRUE)]
  r_pt  <- run(plant("77.3,77.3", "77.3,77.31", "p1.html"))
  r_dig <- run(plant("77.3,77.3", "77.3,77.300001", "p2.html"))
  r_deg <- run(plant('"A: 1"', '"A at 21.1234\u00b0 N"', "p3.html"))
  r_ext <- run(plant("</head>", "<script src=\"https://example.org/a.js\"></script></head>", "p4.html"))
  r_cal <- run(plant('"method":"addPolygons"', '"method":"addMarkers"', "p5.html"))
  r_big <- run(f, max_bytes = 10)
  # (2026-11-28, kp1 of task 20.1) A file with a marker layer in a pane: the
  # points of the markers are read; a moved marker and a marker that is
  # allowed only in another pane are found.
  wm <- leaflet::leaflet(elementId = "t_map",
                         options = leaflet::leafletOptions(minZoom = MAP_MIN_ZOOM, maxZoom = 9)) |>
    leaflet::addProviderTiles(MAP_BASEMAP) |>
    leaflet::addMapPane("pa", zIndex = 410) |>
    leaflet::addMapPane("pb", zIndex = 420) |>
    leaflet::addPolygons(data = sq, options = leaflet::pathOptions(pane = "pa")) |>
    leaflet::addCircleMarkers(lng = 77.2, lat = 21.1,
                              options = leaflet::pathOptions(pane = "pb")) |>
    leaflet::fitBounds(bx[1], bx[2], bx[3], bx[4]) |>
    htmlwidgets::onRender("function(el, x, data) {}",
                          data = list(b = bx, pad = 8L))
  fm <- file.path(tmp, "m_map.html")
  map_save_widget(wm, fm, "t")
  meth_m <- c("addProviderTiles", "createMapPane", "addPolygons", "addCircleMarkers")
  run_m <- function(path, al) {
    q <- map_qa_leaflet(map_qa_read(path), "t_map", al, meth_m, max_zoom = 9)
    stats::setNames(q$pass, paste(q$group, q$check))
  }
  al_ok <- list(pa = allowed, pb = "77.20000,21.10000")
  html_m <- readChar(fm, file.size(fm), useBytes = TRUE)
  fm2 <- file.path(tmp, "m2.html")
  writeChar(sub('"addCircleMarkers","args":[21.1,77.2',
                '"addCircleMarkers","args":[21.15,77.2', html_m, fixed = TRUE),
            fm2, eos = NULL, useBytes = TRUE)
  rm_ok <- run_m(fm, al_ok)
  rm_mv <- run_m(fm2, al_ok)
  rm_pn <- run_m(fm, list(pa = c(allowed, "77.20000,21.10000"), pb = allowed))
  cp_m <- map_qa_call_points(map_qa_read(fm)$json[[1]]$x$calls)$pts
  # A chart file by hand: one bar, its hover text escaped twice as ggiraph
  # writes it.
  t01 <- data.frame(unit_id = c("1", "2"), unit_name = c("A", "B"),
                    v = c("5", NA), stringsAsFactors = FALSE)
  tip <- "&amp;lt;b&amp;gt;A&amp;lt;/b&amp;gt;&amp;lt;br&amp;gt;v: 5"
  chart <- function(extra = "", name) {
    p <- file.path(tmp, name)
    js <- jsonlite::toJSON(list(x = list(html = paste0(
      "<svg><rect id='e1' title='", tip, "' data-id='1'/></svg>"))),
      auto_unbox = TRUE)
    js <- sub("}}$", paste0(extra, "}}"), js)
    writeLines(c("<html><head></head><body>",
                 paste0('<script type="application/json" data-for="t_chart">', js,
                        "</script>"), "</body></html>"), p)
    p
  }
  q_ok <- map_qa_chart(map_qa_read(chart("", "c1.html")), "t_chart", t01, "v",
                       fields = c("unit_name", "v"))
  q_geo <- map_qa_chart(map_qa_read(chart(',"g":{"lng":[77],"lat":[21]}', "c2.html")),
                        "t_chart", t01, "v", fields = c("unit_name", "v"))
  tf <- map_qa_tip_fields("<b>A &amp; B</b><br>state: X<br>class: &gt;200")
  chk <- list(
    "read and check: a made-up map file passes each check" =
      length(ok) >= 10 && all(ok),
    "a point that is not a vertex of the layers is found" =
      !all(g(r_pt, "point of an allowed kind")),
    "a coordinate with more decimals than MAP_DIGITS is found" =
      !all(g(r_dig, "more decimals")),
    "a decimal degree in a text is found" =
      !all(g(r_deg, "decimal degree")),
    "a script from another place is found" =
      !all(g(r_ext, "self-contained")),
    "a call that is not on the list is found" =
      !all(g(r_cal, "MAP_QA_METHODS")),
    "a file over the size limit is found" =
      !all(g(r_big, "MAP_MAX_BYTES")),
    "kp1: the marker of a file is read (lat, lng) with its pane; a moved marker, or one allowed only in another pane, is found" =
      sum(cp_m$method == "addCircleMarkers") == 1L &&
      identical(cp_m$pane[cp_m$method == "addCircleMarkers"], "pb") &&
      all(g(rm_ok, "allowed kind")) && !all(g(rm_mv, "allowed kind")) &&
      !all(g(rm_pn, "allowed kind")),
    "chart: one bar with its id and its hover text passes; a lng/lat object is found" =
      all(q_ok$pass) && !all(q_geo$pass[q_geo$group == "coordinates"]),
    "hover text: the name and the fields, unescaped" =
      identical(unname(tf), c("A & B", "X", ">200")) &&
      identical(names(tf), c(".name", "state", "class"))
  )
  data.frame(check = names(chk),
             pass = vapply(chk, function(v) isTRUE(v), logical(1)),
             stringsAsFactors = FALSE, row.names = NULL)
}

# ---- The hand-made case of STEP 19.1 ----------------------------------------------------
# Made-up values and layers only, in a temporary folder; no file of the
# project is read or written. Returns a data frame: check, pass.
map_self_test <- function() {
  tmp <- tempfile("maptest_"); dir.create(tmp)
  on.exit(unlink(tmp, recursive = TRUE))
  # map_read_constants(): order, reuse, a missing name, a name twice.
  src <- file.path(tmp, "s.R")
  writeLines(c("A <- 2", "f <- function() stop('not run')",
               "B <- c(x = A * 3)", "if (FALSE) C <- 9", "D <- paste('a', 'b')"),
             src)
  k <- map_read_constants(src, c("A", "B", "D"))
  miss <- tryCatch({ map_read_constants(src, c("A", "C")); FALSE },
                   error = function(e) TRUE)
  writeLines(c("A <- 1", "A <- 2"), src)
  twice <- tryCatch({ map_read_constants(src, "A"); FALSE },
                    error = function(e) TRUE)
  # Rounding and keys.
  sq <- sf::st_sfc(sf::st_polygon(list(rbind(
    c(77.1234567, 20.9876543), c(77.3, 20.9876543), c(77.3, 21.2),
    c(77.1234567, 21.2), c(77.1234567, 20.9876543)))), crs = 4326)
  ln <- sf::st_sfc(sf::st_linestring(rbind(c(78.000004, 22.5), c(79.25, 23))),
                   crs = 4326)
  sq5 <- map_round_sfc(sq, 5L); ln5 <- map_round_sfc(ln, 5L)
  co <- sf::st_coordinates(sq5)
  keys <- c(map_sfc_keys(sq5, 5L), map_sfc_keys(ln5, 5L))
  # Bounds: a narrow box gets wider; outward rounding.
  pt <- sf::st_sfc(sf::st_point(c(80, 25)), crs = 4326)
  bn <- map_bounds(list(pt), min_span = 0.05, digits = 5L)
  pt2 <- sf::st_sfc(sf::st_multipoint(rbind(c(77.123451, 20.1),
                                           c(79.000001, 22))), crs = 4326)
  bn2 <- map_bounds(list(pt2), min_span = 0.05, digits = 5L)
  # Hover text: escape, NA, the fields.
  hv <- map_hover_html(data.frame(n = c("A<b>", "B"), v = c("1", NA),
                                  stringsAsFactors = FALSE), "n", "v")
  no_col <- tryCatch({ map_hover_html(data.frame(n = "A"), "n", "v"); FALSE },
                     error = function(e) TRUE)
  # (2026-12-05, hl2) a field with a label, and the label read back.
  hl_lab <- c(cost_rkm = "path cost (resistance-km)")
  hv_l <- map_hover_html(data.frame(n = "A", cost_rkm = "12", v = "x",
                                    stringsAsFactors = FALSE), "n",
                         c("cost_rkm", "v"), hl_lab)
  hv_back <- map_qa_tip_fields(hv_l, hl_lab)
  hl_bad <- c(map_labels_ok(c(a = "x: y")), map_labels_ok(c(a = "x", b = "x")),
              map_labels_ok(c(a = "state")), map_labels_ok(c(a = "A & B")))
  # Classes of fig_02.
  cls <- map_bin_pop(c(NA, 0, 1, 20, 21, 250), c(0, 1, 21, 51, 101, 201, Inf),
                     c("0 (real)", "1-20", "21-50", "51-100", "101-200", ">200"))
  # A leaflet widget and the check K1 (i).
  w <- leaflet::leaflet(elementId = "t") |>
    leaflet::addPolygons(data = sq5, label = "A") |>
    leaflet::addPolylines(data = ln5) |>
    leaflet::fitBounds(77, 20, 80, 24) |>
    htmlwidgets::onRender("function(el, x, data) {}",
                          data = list(b = c(77, 20, 80, 24), pad = 8L))
  pts <- map_widget_points(w)
  ok <- map_check_leaflet(w, keys, c(77, 20, 80, 24),
                          c("addPolygons", "addPolylines"), c("A", "B"),
                          digits = 5L)
  bad_key <- map_check_leaflet(w, keys[-1], c(77, 20, 80, 24),
                               c("addPolygons", "addPolylines"), "A",
                               digits = 5L)
  bad_call <- map_check_leaflet(w, keys, c(77, 20, 80, 24), "addPolygons",
                                "A", digits = 5L)
  bad_text <- map_check_leaflet(w, keys, c(77, 20, 80, 24),
                                c("addPolygons", "addPolylines"),
                                "at 21.1234° N", digits = 5L)
  w6 <- leaflet::leaflet(elementId = "t6") |>
    leaflet::addPolylines(data = ln) |>
    leaflet::fitBounds(77, 20, 80, 24) |>
    htmlwidgets::onRender("function(el, x, data) {}",
                          data = list(b = c(77, 20, 80, 24), pad = 8L))
  bad_dig <- map_check_leaflet(w6, map_sfc_keys(ln, 5L), c(77, 20, 80, 24),
                               "addPolylines", "A", digits = 5L)
  # (2026-11-28, kp1 of task 20.1) A marker layer: its points are the arrays
  # lat and lng; with a list by pane, a point must be in the list of its pane.
  wm <- leaflet::leaflet(elementId = "tm") |>
    leaflet::addMapPane("pa", zIndex = 410) |>
    leaflet::addMapPane("pb", zIndex = 420) |>
    leaflet::addPolylines(data = ln5, options = leaflet::pathOptions(pane = "pa")) |>
    leaflet::addCircleMarkers(lng = c(77.3, 77.12346), lat = c(21.2, 20.98765),
                              options = leaflet::pathOptions(pane = "pb")) |>
    leaflet::fitBounds(77, 20, 80, 24) |>
    htmlwidgets::onRender("function(el, x, data) {}",
                          data = list(b = c(77, 20, 80, 24), pad = 8L))
  mcp <- map_call_points(wm)
  sq_keys <- map_sfc_keys(sq5, 5L); ln_keys <- map_sfc_keys(ln5, 5L)
  mk_ok <- map_check_leaflet(wm, list(pa = ln_keys, pb = sq_keys),
                             c(77, 20, 80, 24), c("createMapPane", "addPolylines",
                                                  "addCircleMarkers"), "A",
                             digits = 5L)
  mk_bad <- map_check_leaflet(wm, list(pa = ln_keys,
                                        pb = setdiff(sq_keys, "77.30000,21.20000")),
                              c(77, 20, 80, 24), c("createMapPane", "addPolylines",
                                                   "addCircleMarkers"), "A",
                              digits = 5L)
  mk_pane <- map_check_leaflet(wm, list(pa = c(ln_keys, sq_keys), pb = ln_keys),
                               c(77, 20, 80, 24), c("createMapPane", "addPolylines",
                                                    "addCircleMarkers"), "A",
                               digits = 5L)
  # The save: written, then the same bytes (the same time stamp), then the
  # size limit.
  f <- file.path(tmp, "w.html")
  s1 <- map_save_widget(w, f, "t")
  t1 <- file.info(f)$mtime
  Sys.sleep(1.1)
  s2 <- map_save_widget(w, f, "t")
  t2 <- file.info(f)$mtime
  too_big <- tryCatch({ map_save_widget(w, file.path(tmp, "x.html"), "t",
                                        max_bytes = 10); FALSE },
                      error = function(e) TRUE)
  html <- paste(readLines(f, warn = FALSE), collapse = "\n")
  chk <- list(
    "constants: the values in the order of the file; a value uses an earlier one" =
      identical(k$A, 2) && identical(k$B, c(x = 6)) && identical(k$D, "a b"),
    "constants: a missing name and a name assigned twice stop" =
      miss && twice,
    "rounding: 5 decimals; the type and the CRS stay" =
      isTRUE(all.equal(co[1, 1:2], c(X = 77.12346, Y = 20.98765))) &&
      inherits(sq5[[1]], "POLYGON") && sf::st_crs(sq5) == sf::st_crs(4326),
    "keys: the vertices of the polygon and the line, each once" =
      setequal(keys, c("77.12346,20.98765", "77.30000,20.98765",
                       "77.30000,21.20000", "77.12346,21.20000",
                       "78.00000,22.50000", "79.25000,23.00000")),
    "bounds: a narrow box gets the minimum span; rounded outward" =
      isTRUE(all.equal(bn, c(79.975, 24.975, 80.025, 25.025),
                       tolerance = 1e-12)) &&
      isTRUE(all.equal(bn2, c(77.12345, 20.1, 79.00001, 22),
                       tolerance = 1e-12)),
    "hover: the title in bold, a field line, NA, the escape" =
      identical(hv[1], "<b>A&lt;b&gt;</b><br>v: 1") &&
      identical(hv[2], "<b>B</b><br>v: NA") && no_col,
    "hover (hl2): a field with a label shows the label; the QA reads it back as its field; a label with ':', a label twice, a field name or '&' is refused" =
      identical(hv_l, "<b>A</b><br>path cost (resistance-km): 12<br>v: x") &&
      identical(names(hv_back), c(".name", "cost_rkm", "v")) &&
      identical(unname(hv_back), c("A", "12", "x")) &&
      !any(hl_bad) && map_labels_ok(MAP_HOVER_LABELS),
    "classes: NA, a real 0, the breaks" =
      identical(as.character(cls), c("No estimate", "0 (real)", "1-20", "1-20",
                                     "21-50", ">200")),
    "widget points: the 5 polygon and 2 line vertices" =
      nrow(pts) == 7L,
    "K1 (i): a widget of allowed points, calls and texts passes" =
      all(vapply(ok, isTRUE, logical(1))),
    "K1 (i): a point that is not allowed is found" =
      !isTRUE(bad_key[[2]]),
    "K1 (i): a call that is not on the list is found" =
      !isTRUE(bad_call[[1]]),
    "K1 (i): a decimal degree in a text is found" =
      !isTRUE(bad_text[[7]]),
    "K1 (i): a coordinate with more decimals than MAP_DIGITS is found" =
      !isTRUE(bad_dig[[3]]),
    "K1 (i), kp1: the points of a marker layer are read (lat, lng), with their pane" =
      sum(mcp$method == "addCircleMarkers") == 2L &&
      all(mcp$pane[mcp$method == "addCircleMarkers"] == "pb") &&
      all(vapply(mk_ok, isTRUE, logical(1))),
    "K1 (i), kp1: a marker point that is not allowed, or allowed only in another pane, is found" =
      !isTRUE(mk_bad[[2]]) && !isTRUE(mk_pane[[2]]),
    "save: written, then the same (time stamp kept); a file over the limit stops" =
      identical(c(s1$status, s2$status), c("written", "same")) &&
      identical(t1, t2) && too_big,
    "save: one self-contained file, no script from another place" =
      !dir.exists(file.path(tmp, "lib")) &&
      !grepl("<script[^>]+src=\"(?!data:)", html, perl = TRUE)
  )
  data.frame(check = names(chk),
             pass = vapply(chk, function(v) isTRUE(v), logical(1)),
             stringsAsFactors = FALSE, row.names = NULL)
}

# =============================================================================
# Task 20.2 (2026-11-28): STEP 20.1 — the map of fig_03 (Decision 29 points 3
# and 4: P4a, N1, R13; the process choices of task 20.1: ro1, oh1, hf1, tx1,
# lg2, mk1, pm1, lc2, pn1, rn1, cc1, rg1, kp1), and the second path of its QA
# (STEP 20.4).
#   map_reader()            the read guard of rg1 (in the form of fig_reader()
#                           of k1 of task 16.2, with a layer of a GeoPackage,
#                           a CSV file as text and the header of a GeoTIFF)
#   map_svg_line(), map_svg_circle(), map_svg_cell()   the symbols (lg2)
#   map_legend_html()       the legend of a map (lg2; the title as heading)
#   map_round_xy()          points of the analysis CRS to lng/lat, rounded
#   map_cell10_polys()      the outline of a 10 km cell: its 4 corners (N1)
#   map_bool()              "TRUE"/"FALSE" text to logical
#   map_pinch_tip()         the hover text of a 10 km cell (pm1)
#   map_fig03_data()        the layers of fig_03 from the inputs
#   map_fig03_map()         the leaflet widget of fig_03
#   map_self_test_fig03()   the hand-made case of STEP 20.1
#   map_qa_fig03()          the checks of the saved file of fig_03 (STEP 20.4)
#   map_qa_self_test_fig03() the hand-made case of STEP 20.4
# SENSITIVE DATA: fig_03 holds the Stage-2 paths as built (1 km; Decision 29
# P4a), the node marks, and the pinch points at the centre of their 10 km
# cell with the outline of the cell (N1). No 1 km crossing is read: the
# pinch points come from tbl_03b_pinch_points.csv (the 10 km cell) only.
# =============================================================================

# ---- The read guard (rg1) ------------------------------------------------------------
# lists : a named list; for each name (a map), the paths that it may read
# Returns a list of two functions:
#   read(path, map, layer = NULL) : stops if path is not on lists[[map]];
#        otherwise reads it — .gpkg: sf::st_read() (the layer if given), in
#        the analysis CRS; .csv: site_read_table() (each field as text);
#        .tif: terra::rast() (the header; no value is read); .txt: lines
#   log() : a data frame (map, file, layer) of the reads, in order
map_reader <- function(lists, refused = MAP_READ_REFUSED) {
  norm <- function(p) normalizePath(p, winslash = "/", mustWork = FALSE)
  bad <- unlist(lapply(lists, function(p) p[grepl(refused, basename(p))]))
  if (length(bad) > 0) {
    stop("map_reader(): a list holds a file that no map may read (rg1): ",
         paste(basename(bad), collapse = ", "), call. = FALSE)
  }
  allowed <- lapply(lists, norm)
  reads <- data.frame(map = character(0), file = character(0),
                      layer = character(0), stringsAsFactors = FALSE)
  read <- function(path, map, layer = NULL) {
    if (!map %in% names(allowed)) {
      stop("map_reader(): no list for ", map, ".", call. = FALSE)
    }
    if (!norm(path) %in% allowed[[map]]) {
      stop("map_reader(): ", basename(path), " is not on the list of ", map,
           " (rg1 of task 20.1).", call. = FALSE)
    }
    if (!file.exists(path)) {
      stop("map_reader(): file not found: ", path, call. = FALSE)
    }
    ext <- tolower(tools::file_ext(path))
    out <- switch(ext,
      gpkg = {
        v <- if (is.null(layer)) sf::st_read(path, quiet = TRUE) else
          sf::st_read(path, layer = layer, quiet = TRUE)
        sf::st_transform(v, CRS_ANALYSIS)
      },
      csv = site_read_table(path),
      tif = terra::rast(path),
      txt = readLines(path, warn = FALSE),
      stop("map_reader(): no read rule for .", ext, call. = FALSE))
    reads <<- rbind(reads, data.frame(map = map, file = basename(path),
                                      layer = if (is.null(layer)) "" else layer,
                                      stringsAsFactors = FALSE))
    out
  }
  list(read = read, log = function() reads)
}

# ---- The legend (lg2) -----------------------------------------------------------------
# The symbols: small inline SVG (no file, no address). A colour must be a
# hex colour (#rrggbb); NA is no fill. The size is MAP_LEGEND_SYMBOL_PX.
map_hex_ok <- function(x) all(is.na(x) | grepl("^#[0-9A-Fa-f]{6}$", x))
map_svg_open <- function(sz = MAP_LEGEND_SYMBOL_PX) {
  sprintf(paste0("<svg width='%d' height='%d' viewBox='0 0 %d %d' ",
                 "aria-hidden='true' style='flex:none;'>"),
          sz[["width"]], sz[["height"]], sz[["width"]], sz[["height"]])
}
map_svg_line <- function(colour, weight, dash = NA, sz = MAP_LEGEND_SYMBOL_PX) {
  stopifnot(map_hex_ok(colour))
  y <- sz[["height"]] / 2
  paste0(map_svg_open(sz),
         sprintf("<line x1='2' y1='%g' x2='%g' y2='%g' stroke='%s' stroke-width='%g'%s/>",
                 y, sz[["width"]] - 2, y, colour, weight,
                 if (is.na(dash)) "" else sprintf(" stroke-dasharray='%s'", dash)),
         "</svg>")
}
map_svg_circle <- function(fill, colour, radius, weight, dash = NA,
                           sz = MAP_LEGEND_SYMBOL_PX) {
  stopifnot(map_hex_ok(c(fill, colour)))
  r <- min(radius, sz[["max_radius"]])
  paste0(map_svg_open(sz),
         sprintf("<circle cx='%g' cy='%g' r='%g' fill='%s' stroke='%s' stroke-width='%g'%s/>",
                 sz[["width"]] / 2, sz[["height"]] / 2, r,
                 if (is.na(fill)) "none" else fill, colour, weight,
                 if (is.na(dash)) "" else sprintf(" stroke-dasharray='%s'", dash)),
         "</svg>")
}
# The 10 km cell of a pinch point: a square outline with a small mark.
map_svg_cell <- function(colour, mark_fill, weight, sz = MAP_LEGEND_SYMBOL_PX) {
  stopifnot(map_hex_ok(c(colour, mark_fill)))
  h <- sz[["height"]] - 4
  x0 <- (sz[["width"]] - h) / 2
  paste0(map_svg_open(sz),
         sprintf("<rect x='%g' y='2' width='%g' height='%g' fill='none' stroke='%s' stroke-width='%g'/>",
                 x0, h, h, colour, weight),
         sprintf("<circle cx='%g' cy='%g' r='2.5' fill='%s' stroke='%s' stroke-width='0.8'/>",
                 sz[["width"]] / 2, sz[["height"]] / 2, mark_fill, colour),
         "</svg>")
}

# The legend of a map: the title (the heading; t2a and tx1), optional lines
# of text, then the sections, each a heading and rows (a symbol and a
# label). sections: a list of list(heading, symbols, labels). Returns one
# HTML text (for addControl()).
map_legend_html <- function(title, sections, lines = character(0),
                            width_px = MAP_LEGEND_WIDTH_PX) {
  esc <- htmltools::htmlEscape
  sec <- vapply(sections, function(s) {
    stopifnot(length(s$symbols) == length(s$labels))
    rows <- paste0("<div style='display:flex;align-items:center;gap:6px;'>",
                   s$symbols, "<span>", esc(s$labels), "</span></div>")
    paste0("<div style='margin-top:5px;'><div style='font-weight:bold;'>",
           esc(s$heading), "</div>", paste(rows, collapse = ""), "</div>")
  }, character(1))
  paste0("<div style='max-width:", width_px, "px;white-space:normal;",
         "line-height:1.25;font-size:12px;'>",
         "<div style='font-weight:bold;font-size:13px;'>", esc(title), "</div>",
         paste0("<div style='font-size:11px;margin-top:2px;'>", esc(lines),
                "</div>", collapse = ""),
         paste(sec, collapse = ""), "</div>")
}

# ---- Coordinates of the analysis CRS --------------------------------------------------
# Points (x, y in the analysis CRS) to lng/lat, rounded to `digits`
# decimals. Returns a matrix: lng, lat.
map_round_xy <- function(x, y, digits = MAP_DIGITS) {
  ll <- sf::sf_project(from = sf::st_crs(CRS_ANALYSIS),
                       to = sf::st_crs(CRS_WGS84), pts = cbind(x, y))
  if (anyNA(ll)) stop("map_round_xy(): a point did not convert.", call. = FALSE)
  cbind(lng = round(ll[, 1], digits), lat = round(ll[, 2], digits))
}

# The outline of each 10 km cell (N1): the 4 corners of the square of side
# grid_m around the centre (cx, cy; metres of the analysis CRS), closed with
# its first point, in lng/lat and rounded (no point between the corners).
# Returns an sfc of POLYGON.
map_cell10_polys <- function(cx, cy, grid_m = PINCH_PUBLISH_GRID_M,
                             digits = MAP_DIGITS) {
  h <- grid_m / 2
  g <- sf::st_sfc(lapply(seq_along(cx), function(i) {
    r <- rbind(c(cx[i] - h, cy[i] - h), c(cx[i] + h, cy[i] - h),
               c(cx[i] + h, cy[i] + h), c(cx[i] - h, cy[i] + h))
    sf::st_polygon(list(rbind(r, r[1, ])))
  }), crs = CRS_ANALYSIS)
  map_round_sfc(sf::st_transform(g, CRS_WGS84), digits)
}

map_bool <- function(x) toupper(trimws(as.character(x))) == "TRUE"

# The hover text of a 10 km cell (pm1): the title, the note, then the fields
# of each pinch point of the cell (rows: the pinch points, text).
map_pinch_tip <- function(rows, fields = MAP_FIG03_HOVER_PINCH,
                          title = MAP_FIG03_CELL_TITLE,
                          note = MAP_FIG03_CELL_NOTE,
                          labels = MAP_HOVER_LABELS) {
  esc <- function(x) htmltools::htmlEscape(ifelse(is.na(x), "NA", x))
  n <- nrow(rows)
  parts <- vapply(seq_len(n), function(i) {
    paste0("pinch point: ", i, " of ", n, "<br>",
           paste(paste0(map_field_label(fields, labels), ": ",
                        esc(unlist(rows[i, fields], use.names = FALSE))),
                 collapse = "<br>"))
  }, character(1))
  paste0("<b>", esc(title), "</b><br>note: ", esc(note), "<br>",
         paste(parts, collapse = "<br>"))
}

# ---- fig_03: the layers ---------------------------------------------------------------
# The layers of the map of fig_03 from the inputs (as read by map_reader()).
#   res    : the reserve layer (boundary_reserves_all_7755.gpkg; ro1)
#   states : the state layer
#   paths  : the Stage-2 baseline layer of lcp_reserve_network_7755.gpkg
#   grid   : the analysis grid (the header of a 1 km layer)
#   t03, t03b, t13 : tbl_03_reserve_network.csv, tbl_03b_pinch_points.csv,
#            tbl_13_network_links.csv (text)
# Returns a list: res (the reserve outlines, lng/lat, rounded, with tip),
# states (sfc), paths (sf: pair_id, kind, tip), nodes (a data frame:
# node_id, cls, cut, lng, lat, tip), cells (sf: grid10_id, tier, n, tip,
# lng and lat of the centre), keys (the allowed points by pane; kp1), n (the
# counts).
map_fig03_data <- function(res, states, paths, grid, t03, t03b, t13,
                           digits = MAP_DIGITS) {
  fmt <- site_fmt_values
  # The reserve outlines (ro1; B1): each reserve with a polygon.
  has <- map_bool(res$geometry_present) & !sf::st_is_empty(res)
  res_p <- res[has, ]
  res_p <- res_p[order(res_p$unit_id), ]
  # The nodes (N1): the reserves of tbl_03 and the position of
  # pinch_node_points() (the PNG file of fig_03).
  t03$unit_id <- as.integer(t03$unit_id)
  t03$node_id <- as.integer(t03$node_id)
  if (!setequal(t03$unit_id, as.integer(res_p$unit_id))) {
    stop("map_fig03_data(): the reserves of tbl_03 are not the reserves with ",
         "a polygon.", call. = FALSE)
  }
  node_cols <- c("node_name", "set_id", "set_size", "degree",
                 "betweenness_norm", "linchpin", "stable_linchpin",
                 "cross_group_dependent", "cut_node", "pendant", "isolated",
                 "n_pinch_points")
  nd <- t03[!duplicated(t03$node_id), c("node_id", node_cols)]
  nd <- nd[order(nd$node_id), ]
  same <- vapply(nd$node_id, function(n) {
    z <- unique(t03[t03$node_id == n, node_cols])
    nrow(z) == 1L
  }, logical(1))
  if (!all(same)) {
    stop("map_fig03_data(): the rows of a node of tbl_03 hold other values.",
         call. = FALSE)
  }
  if (any(map_bool(nd$isolated))) {
    stop("map_fig03_data(): an isolated node has no mark class.", call. = FALSE)
  }
  t03o <- t03[order(t03$unit_id), ]
  nd$reserves <- vapply(nd$node_id, function(n) {
    z <- t03o[t03o$node_id == n, ]
    paste0(z$unit_name, " (", z$state, ")", collapse = "; ")
  }, character(1))
  res_net <- res_p[as.integer(res_p$unit_id) %in% t03$unit_id, ]
  xy <- pinch_node_points(res_net, t03[, c("unit_id", "node_id")])
  xy <- xy[match(nd$node_id, xy$node_id), ]
  ll <- map_round_xy(xy$x, xy$y, digits)
  lp <- map_bool(nd$linchpin)
  nd$cls <- ifelse(lp, paste0("lp_", ifelse(map_bool(nd$stable_linchpin), "s", "n"),
                              ifelse(map_bool(nd$cross_group_dependent), "x", "")),
                   ifelse(map_bool(nd$pendant), "pend", "oth"))
  nd$cut <- map_bool(nd$cut_node)
  shown <- as.data.frame(lapply(nd[, c("node_name", MAP_FIG03_HOVER_NODE)], fmt),
                         check.names = FALSE, stringsAsFactors = FALSE)
  nodes <- data.frame(node_id = nd$node_id, cls = nd$cls, cut = nd$cut,
                      lng = ll[, "lng"], lat = ll[, "lat"],
                      tip = map_hover_html(shown, "node_name", MAP_FIG03_HOVER_NODE),
                      stringsAsFactors = FALSE)
  # The edge paths (P4a): the edges of tbl_13 on the baseline layer.
  if (!all(t13$surface == MAP_FIG03_PATH_LAYER)) {
    stop("map_fig03_data(): tbl_13 holds a surface that is not ",
         MAP_FIG03_PATH_LAYER, ".", call. = FALSE)
  }
  ed <- t13[t13$link_role %in% MAP_FIG03_EDGE_ROLES, ]
  ed <- ed[order(as.integer(ed$pair_id)), ]
  k <- match(as.integer(ed$pair_id), as.integer(paths$pair_id))
  if (anyNA(k) || !all(paths$path_status[k] == "path") ||
      any(sf::st_is_empty(paths[k, ]))) {
    stop("map_fig03_data(): an edge of tbl_13 has no path on the baseline ",
         "layer.", call. = FALSE)
  }
  bridge <- map_bool(ed$is_bridge)
  pv <- data.frame(pair = paste(ed$from_name, "–", ed$to_name),
                   link = ifelse(bridge, "bridge link", "link"),
                   cost_rkm = fmt(ed$cost_rkm), path_km = fmt(ed$path_km),
                   gap_km = fmt(ed$gap_km), note = MAP_LABEL_MODELLED,
                   stringsAsFactors = FALSE)
  pg <- map_round_sfc(sf::st_transform(sf::st_geometry(paths[k, ]), CRS_WGS84),
                      digits)
  pth <- sf::st_sf(pair_id = as.integer(ed$pair_id),
                   kind = ifelse(bridge, "bridge", "link"),
                   tip = map_hover_html(pv, "pair", MAP_FIG03_HOVER_PATH),
                   geometry = pg)
  # The pinch points (N1, pm1): one mark and one outline for each 10 km cell.
  gp <- sprintf("grid%d", as.integer(PINCH_PUBLISH_GRID_M %/% 1000L))
  gc <- paste0(gp, c("_id", "_x_km", "_y_km"))
  tb <- t03b
  for (cc in gc) tb[[cc]] <- as.numeric(tb[[cc]])
  assert_publishable_table(tb, prefix = gp, r = grid,
                           grid_m = PINCH_PUBLISH_GRID_M,
                           name = "tbl_03b_pinch_points.csv (the map of fig_03)")
  tb$pinch_tier <- as.integer(tb$pinch_tier)
  tb <- tb[order(tb[[gc[1]]], tb$pinch_tier, as.integer(tb$site_id)), ]
  ids <- unique(tb[[gc[1]]])
  first <- match(ids, tb[[gc[1]]])
  tier <- vapply(ids, function(g) min(tb$pinch_tier[tb[[gc[1]]] == g]), numeric(1))
  shown_b <- as.data.frame(lapply(tb[, MAP_FIG03_HOVER_PINCH], fmt),
                           check.names = FALSE, stringsAsFactors = FALSE)
  tips_b <- vapply(ids, function(g) map_pinch_tip(shown_b[tb[[gc[1]]] == g, ,
                                                          drop = FALSE]),
                   character(1))
  cx <- tb[[gc[2]]][first] * 1000; cy <- tb[[gc[3]]][first] * 1000
  cll <- map_round_xy(cx, cy, digits)
  cells <- sf::st_sf(grid10_id = ids, tier = as.integer(tier),
                     n = as.integer(tabulate(match(tb[[gc[1]]], ids),
                                             nbins = length(ids))),
                     tip = unname(tips_b), lng = cll[, "lng"],
                     lat = cll[, "lat"],
                     geometry = map_cell10_polys(cx, cy, PINCH_PUBLISH_GRID_M,
                                                 digits))
  # The reserve outlines and the state lines (B1), rounded (rd1).
  rv <- data.frame(unit_name = res_p$unit_name, state = res_p$state,
                   stringsAsFactors = FALSE)
  res_ll <- sf::st_sf(unit_id = as.integer(res_p$unit_id),
                      tip = map_hover_html(rv, "unit_name", "state"),
                      geometry = map_round_sfc(sf::st_transform(
                        sf::st_geometry(res_p), CRS_WGS84), digits))
  st_ll <- map_round_sfc(sf::st_geometry(sf::st_transform(states, CRS_WGS84)),
                         digits)
  key_xy <- function(m) unique(map_keys(m[, 1], m[, 2], digits))
  keys <- list(
    tn_states   = map_sfc_keys(st_ll, digits),
    tn_reserves = map_sfc_keys(res_ll, digits),
    tn_paths    = map_sfc_keys(pth, digits),
    tn_cells10  = map_sfc_keys(cells, digits),
    tn_pinch1   = key_xy(cll[cells$tier == 1L, , drop = FALSE]),
    tn_pinch23  = key_xy(cll[cells$tier != 1L, , drop = FALSE]),
    tn_nodes    = key_xy(ll))
  list(res = res_ll, states = st_ll, paths = pth, nodes = nodes,
       cells = cells, keys = keys,
       n = list(reserves = nrow(res_ll), nodes = nrow(nodes),
                cut = sum(nodes$cut), paths = nrow(pth),
                bridges = sum(pth$kind == "bridge"), cells = nrow(cells),
                pinch = nrow(tb), cells_two = sum(cells$n > 1L),
                tiers = table(factor(tb$pinch_tier, levels = 1:3))))
}

# ---- fig_03: the map ------------------------------------------------------------------
# The leaflet widget of fig_03 from map_fig03_data().
#   d  : map_fig03_data()
#   k5 : the constants of scripts/05 (STATE_LINE and INK: the state lines and
#        the reserve outlines as in fig_02; cc1)
#   k7 : the constants of scripts/07 (MAP_CONNECT_NAMES; cc1; the fill of
#        the reserves: MAP_FIG03_RESERVE_FILL, cf2 of task 20.2)
# Returns a list: widget, bounds, texts, keys (by pane), methods, legend.
map_fig03_map <- function(d, k5, k7, element_id,
                          max_zoom = MAP_MAX_ZOOM[[element_id]]) {
  col <- function(nm) ifelse(is.na(nm), NA_character_,
                             vapply(nm, function(z) if (is.na(z)) NA_character_
                                    else k7[[z]], character(1)))
  mk <- MAP_FIG03_MARKS
  mk$fill_hex <- unname(col(mk$fill)); mk$colour_hex <- unname(col(mk$colour))
  ps <- MAP_FIG03_PATH_STYLE
  ps$colour_hex <- unname(col(ps$colour))
  n_surf <- 1L + length(PINCH_COMPARE_VARIANTS)
  lab <- MAP_FIG03_LABELS
  lab[c("lp_n", "lp_nx")] <- sprintf(lab[c("lp_n", "lp_nx")], n_surf)
  lab["t3"] <- sprintf(lab["t3"], PINCH_SHARED_MIN_EDGES)
  bounds <- map_bounds(list(sf::st_geometry(d$res), d$states))
  panes <- c("tn_states", "tn_reserves", "tn_paths", "tn_cells10",
             "tn_pinch23", "tn_nodes", "tn_pinch1")
  lo <- leaflet::labelOptions(textsize = "12px", direction = "auto")
  html <- function(x) lapply(x, htmltools::HTML)
  m <- leaflet::leaflet(
    options = leaflet::leafletOptions(minZoom = MAP_MIN_ZOOM, maxZoom = max_zoom,
                                      zoomSnap = MAP_ZOOM_SNAP,
                                      zoomDelta = MAP_ZOOM_DELTA),
    elementId = element_id) |>
    leaflet::addProviderTiles(MAP_BASEMAP)
  for (p in panes) m <- leaflet::addMapPane(m, p, zIndex = MAP_PANES[[p]])
  m <- m |>
    leaflet::addPolygons(data = d$states, fill = FALSE, color = k5$STATE_LINE,
                         weight = MAP_LINE_WEIGHT[["state"]], opacity = 1,
                         options = leaflet::pathOptions(
                           pane = "tn_states", interactive = FALSE,
                           attribution = MAP_FIG03_SOURCES)) |>
    # The reserves: the fill of the PNG file and the outline of fig_02 (cf2
    # and fo1 of task 20.2); the hover is on the whole reserve (oh2).
    leaflet::addPolygons(data = d$res, fill = TRUE,
                         fillColor = k7[[MAP_FIG03_RESERVE_FILL]],
                         fillOpacity = MAP_FILL_OPACITY, color = k5$INK,
                         weight = MAP_LINE_WEIGHT[["reserve"]], opacity = 1,
                         label = html(d$res$tip), popup = d$res$tip,
                         labelOptions = lo,
                         highlightOptions = leaflet::highlightOptions(
                           weight = MAP_LINE_WEIGHT[["reserve_hover"]],
                           bringToFront = TRUE),
                         options = leaflet::pathOptions(pane = "tn_reserves"))
  # The paths: the links first, then the bridges (the draw order of the PNG).
  pth <- d$paths[order(d$paths$kind == "bridge", d$paths$pair_id), ]
  sty <- ps[match(pth$kind, ps$kind), ]
  m <- m |>
    leaflet::addPolylines(data = pth, layerId = paste0("pair_", pth$pair_id),
                          group = MAP_FIG03_GROUPS[["paths"]],
                          color = sty$colour_hex, weight = sty$weight,
                          opacity = 1, label = html(pth$tip), popup = pth$tip,
                          labelOptions = lo,
                          highlightOptions = leaflet::highlightOptions(
                            weight = max(ps$hover), bringToFront = TRUE),
                          options = leaflet::pathOptions(pane = "tn_paths"))
  # The 10 km cells (N1), in the colour of the outline of their mark.
  cl <- d$cells
  ccls <- paste0("t", cl$tier)
  cmk <- mk[match(ccls, mk$cls), ]
  m <- m |>
    leaflet::addPolygons(data = cl, layerId = paste0("cell10_", cl$grid10_id),
                         group = MAP_FIG03_GROUPS[["pinch"]], fill = FALSE,
                         color = cmk$colour_hex,
                         weight = MAP_FIG03_CELL10_WEIGHT[["line"]],
                         opacity = 1, label = html(cl$tip), popup = cl$tip,
                         labelOptions = lo,
                         highlightOptions = leaflet::highlightOptions(
                           weight = MAP_FIG03_CELL10_WEIGHT[["hover"]],
                           bringToFront = TRUE),
                         options = leaflet::pathOptions(pane = "tn_cells10"))
  add_marks <- function(m, df, cls, pane, group, ids) {
    s <- mk[match(cls, mk$cls), ]
    leaflet::addCircleMarkers(
      m, lng = df$lng, lat = df$lat, layerId = ids, group = group,
      radius = s$radius, color = s$colour_hex, weight = s$weight, opacity = 1,
      fillColor = ifelse(is.na(s$fill_hex), s$colour_hex, s$fill_hex),
      fillOpacity = ifelse(is.na(s$fill_hex), 0, 1),
      dashArray = ifelse(is.na(s$dash), NA, s$dash),
      label = html(df$tip), popup = df$tip, labelOptions = lo,
      options = leaflet::pathOptions(pane = pane))
  }
  # The pinch-point marks: tiers 3 and 2 (one pane), then tier 1 (on top).
  o23 <- which(cl$tier != 1L); o23 <- o23[order(-cl$tier[o23], cl$grid10_id[o23])]
  o1 <- which(cl$tier == 1L)
  cdf <- sf::st_drop_geometry(cl)
  if (length(o23) > 0) {
    m <- add_marks(m, cdf[o23, ], ccls[o23], "tn_pinch23",
                   MAP_FIG03_GROUPS[["pinch"]], paste0("pinch_", cdf$grid10_id[o23]))
  }
  # The nodes in the draw order of the PNG file: other, pendant, the rings
  # of the cut nodes, then the linchpin classes.
  nd <- d$nodes
  ord <- c("oth", "pend", "cut", "lp_nx", "lp_n", "lp_sx", "lp_s")
  rows <- rbind(
    data.frame(nd[nd$cls %in% c("oth", "pend"), ], mark = nd$cls[nd$cls %in% c("oth", "pend")],
               id = paste0("node_", nd$node_id[nd$cls %in% c("oth", "pend")]),
               stringsAsFactors = FALSE),
    data.frame(nd[nd$cut, ], mark = rep("cut", sum(nd$cut)),
               id = paste0("cut_", nd$node_id[nd$cut]), stringsAsFactors = FALSE),
    data.frame(nd[grepl("^lp_", nd$cls), ], mark = nd$cls[grepl("^lp_", nd$cls)],
               id = paste0("node_", nd$node_id[grepl("^lp_", nd$cls)]),
               stringsAsFactors = FALSE))
  rows <- rows[order(match(rows$mark, ord), rows$node_id), ]
  m <- add_marks(m, rows, rows$mark, "tn_nodes", MAP_FIG03_GROUPS[["nodes"]],
                 rows$id)
  if (length(o1) > 0) {
    m <- add_marks(m, cdf[o1, ], ccls[o1], "tn_pinch1",
                   MAP_FIG03_GROUPS[["pinch"]], paste0("pinch_", cdf$grid10_id[o1]))
  }
  # The legend (lg2): the classes that have a mark, in the order of the PNG
  # legend; the title as the heading (t2a, tx1).
  sym_mk <- function(cl) {
    s <- mk[match(cl, mk$cls), ]
    vapply(seq_len(nrow(s)), function(i) {
      map_svg_circle(s$fill_hex[i], s$colour_hex[i], s$radius[i], s$weight[i],
                     s$dash[i])
    }, character(1))
  }
  node_cls <- c("lp_s", "lp_sx", "lp_n", "lp_nx", "oth", "pend", "cut")
  node_cls <- node_cls[node_cls %in% c(nd$cls, if (any(nd$cut)) "cut")]
  tier_cls <- c("t1", "t2", "t3")[c("t1", "t2", "t3") %in% ccls]
  t2s <- mk[mk$cls == "t2", ]
  sections <- list(
    list(heading = sprintf(MAP_FIG03_HEADINGS[["paths"]], MAP_LABEL_MODELLED),
         symbols = vapply(seq_len(nrow(ps)), function(i) {
           map_svg_line(ps$colour_hex[i], ps$weight[i])
         }, character(1)),
         labels = unname(lab[ps$kind])),
    list(heading = MAP_FIG03_HEADINGS[["nodes"]], symbols = sym_mk(node_cls),
         labels = unname(lab[node_cls])),
    list(heading = sprintf(MAP_FIG03_HEADINGS[["pinch"]], MAP_LABEL_MODELLED),
         symbols = c(sym_mk(tier_cls),
                     map_svg_cell(t2s$colour_hex, t2s$fill_hex,
                                  MAP_FIG03_CELL10_WEIGHT[["line"]])),
         labels = unname(c(lab[tier_cls], lab["cell10"]))))
  legend <- map_legend_html(MAP_FIG03_TITLE, sections)
  m <- m |>
    leaflet::addLayersControl(
      overlayGroups = unname(MAP_FIG03_GROUPS),
      options = leaflet::layersControlOptions(collapsed = FALSE),
      position = "topright") |>
    leaflet::addControl(html = legend, position = "bottomright",
                        className = "info legend") |>
    leaflet::fitBounds(bounds[1], bounds[2], bounds[3], bounds[4]) |>
    htmlwidgets::onRender(map_fit_js(), data = list(b = bounds,
                                                    pad = MAP_FIT_PAD_PX))
  texts <- c(MAP_FIG03_SOURCES, d$res$tip, d$paths$tip, d$cells$tip,
             d$nodes$tip, legend)
  list(widget = m, bounds = bounds, texts = texts, keys = d$keys,
       methods = MAP_QA_METHODS[[element_id]], legend = legend,
       labels = lab, node_cls = node_cls, tier_cls = tier_cls)
}

# ---- fig_03: made-up inputs for the hand-made cases --------------------------------------
# Three square reserves in the analysis CRS (one node each), two paths
# through 1 km cell centres (a link and a bridge), three pinch points in two
# 10 km cells, a grid of 1 km cells and one state. Made-up values only.
# Returns a list: res, states, paths, grid, t03, t03b, t13, k5, k7.
map_fig03_test_inputs <- function() {
  crs <- sf::st_crs(CRS_ANALYSIS)
  sq <- function(x0, y0, s) {
    sf::st_polygon(list(rbind(c(x0, y0), c(x0 + s, y0), c(x0 + s, y0 + s),
                              c(x0, y0 + s), c(x0, y0))))
  }
  res <- sf::st_sf(unit_id = c(1, 2, 3, 4), unit_name = c("A", "B", "C", "D"),
                   state = c("S1", "S1", "S2", "S2"),
                   geometry_present = c(TRUE, TRUE, TRUE, FALSE),
                   geometry = sf::st_sfc(sq(3950000, 3990000, 20000),
                                         sq(4030000, 3990000, 20000),
                                         sq(4100000, 3990000, 20000),
                                         sf::st_polygon(), crs = crs))
  states <- sf::st_sf(name = "S", geometry = sf::st_sfc(
    sq(3900000, 3900000, 300000), crs = crs))
  grid <- terra::rast(xmin = 3900000, xmax = 4200000, ymin = 3900000,
                      ymax = 4100000, resolution = 1000, crs = "EPSG:7755")
  ln <- function(x) sf::st_linestring(cbind(x, 4000500))
  paths <- sf::st_sf(pair_id = c(1, 2, 3), path_status = c("path", "path", "contiguous"),
                     geometry = sf::st_sfc(ln(seq(3970500, 4029500, 1000)),
                                           ln(seq(4050500, 4099500, 1000)),
                                           sf::st_linestring(), crs = crs))
  t03 <- data.frame(
    unit_id = c("1", "2", "3"), unit_name = c("A", "B", "C"),
    state = c("S1", "S1", "S2"), node_id = c("1", "2", "3"),
    node_name = c("A", "B", "C"), set_id = "1", set_size = "3",
    degree = c("1", "2", "1"), betweenness_norm = c("0", "1", "0"),
    linchpin = c("FALSE", "TRUE", "FALSE"),
    stable_linchpin = c("FALSE", "TRUE", "FALSE"),
    cross_group_dependent = "FALSE", cut_node = c("FALSE", "TRUE", "FALSE"),
    pendant = c("TRUE", "FALSE", "TRUE"), isolated = "FALSE",
    n_pinch_points = c("2", "3", "1"), stringsAsFactors = FALSE)
  # 10 km cells: columns 10 and 11 of row 10 of the grid aggregated by 10
  # (30 columns): ids 311 and 312.
  t03b <- data.frame(
    site_id = c("7", "8", "9"), pinch_tier = c("2", "1", "3"),
    n_edges = c("1", "2", "2"), n_bridges = c("1", "1", "0"),
    links = c("A - B", "A - B; B - C", "B - C"),
    road_class_top = c("trunk", "primary", "secondary"),
    n_variants_near = c("3", "2", "0"), state = "S1",
    district = c("D1", "D1", "D2"), grid10_id = c("311", "311", "312"),
    grid10_x_km = c("4005", "4005", "4015"),
    grid10_y_km = c("3995", "3995", "3995"), stringsAsFactors = FALSE)
  t13 <- data.frame(pair_id = c("1", "2", "3"), surface = "baseline",
                    from_name = c("A", "B", "A"), to_name = c("B", "C", "C"),
                    link_role = c("edge", "edge", "block"),
                    is_bridge = c("FALSE", "TRUE", NA),
                    cost_rkm = c("120.5", "300.25", "0"),
                    path_km = c("59", "49", "0"), gap_km = c("60", "50", "0"),
                    stringsAsFactors = FALSE)
  k5 <- list(STATE_LINE = "#d4cfc4", INK = "#1e1e1e")
  k7 <- list(PAL_GROW = "#225522", PAL_DECLINE = "#e34a33", INK = "#1e1e1e",
             PAPER = "#f7f4ee", FIG_RESERVE_FILL = "#ACBCA6",
             FIG_LINK_COL = "#7f7e7b",
             FIG_TIER3_FILL = "#f0b8ac", FIG_TIER3_LINE = "#e87461")
  list(res = res, states = states, paths = paths, grid = grid, t03 = t03,
       t03b = t03b, t13 = t13, k5 = k5, k7 = k7)
}

# ---- The hand-made case of STEP 20.1 ------------------------------------------------------
# Made-up values, layers and files only, in a temporary folder. Returns a
# data frame: check, pass.
map_self_test_fig03 <- function() {
  tmp <- tempfile("map03test_"); dir.create(tmp)
  on.exit(unlink(tmp, recursive = TRUE))
  x <- map_fig03_test_inputs()
  # The read guard (rg1).
  f_ok <- file.path(tmp, "a.csv"); f_no <- file.path(tmp, "b.csv")
  f_tg <- file.path(tmp, "occ_tiger_x.gpkg")
  utils::write.csv(data.frame(id = c("01", "2")), f_ok, row.names = FALSE)
  utils::write.csv(data.frame(id = 1), f_no, row.names = FALSE)
  f_gp <- file.path(tmp, "l.gpkg")
  sf::st_write(x$paths[1:2, ], f_gp, layer = "baseline", quiet = TRUE)
  sf::st_write(x$paths[3, ], f_gp, layer = "other", quiet = TRUE, append = TRUE)
  rdr <- map_reader(list(m = c(f_ok, f_gp)))
  a <- rdr$read(f_ok, "m")
  g <- rdr$read(f_gp, "m", layer = "baseline")
  not_listed <- tryCatch({ rdr$read(f_no, "m"); FALSE }, error = function(e) TRUE)
  tiger_list <- tryCatch({ map_reader(list(m = f_tg)); FALSE },
                         error = function(e) TRUE)
  # The cells of 10 km and the rounding.
  cp <- map_cell10_polys(4005000, 3995000, 10000, 5L)
  n_cp <- nrow(sf::st_coordinates(cp))
  ll <- map_round_xy(4000000, 4000000, 5L)
  # The layers and the map.
  d <- map_fig03_data(x$res, x$states, x$paths, x$grid, x$t03, x$t03b, x$t13,
                      digits = 5L)
  mp <- map_fig03_map(d, x$k5, x$k7, "fig_03_reserve_network", max_zoom = 10L)
  w <- mp$widget
  cpts <- map_call_points(w)
  k1 <- map_check_leaflet(w, mp$keys, mp$bounds, mp$methods, mp$texts,
                          digits = 5L)
  # A node point that is allowed only in the pane of the paths.
  keys_bad <- mp$keys
  keys_bad$tn_paths <- c(keys_bad$tn_paths, keys_bad$tn_nodes)
  keys_bad$tn_nodes <- keys_bad$tn_nodes[-1]
  k1_bad <- map_check_leaflet(w, keys_bad, mp$bounds, mp$methods, mp$texts,
                              digits = 5L)
  leg <- mp$legend
  f <- file.path(tmp, "fig_03_reserve_network.html")
  s1 <- map_save_widget(w, f, "t")
  chk <- list(
    "read guard: a listed CSV file is read as text; a layer of a GeoPackage by its name" =
      identical(a$id, c("01", "2")) && nrow(g) == 2L,
    "read guard: a file that is not on the list, and a list with a tiger file, stop" =
      not_listed && tiger_list,
    "10 km cell: 4 corners and the first point again; a centre to lng/lat with 5 decimals" =
      n_cp == 5L && all(abs(ll * 1e5 - round(ll * 1e5)) < 1e-6),
    "layers: 3 nodes (1 cut node), 2 paths (1 bridge), 2 cells of 10 km for 3 pinch points (1 cell with two)" =
      d$n$nodes == 3L && d$n$cut == 1L && d$n$paths == 2L && d$n$bridges == 1L &&
      d$n$cells == 2L && d$n$pinch == 3L && d$n$cells_two == 1L,
    "classes: a stable linchpin, two pendant nodes; the cell of tiers 2 and 1 has tier 1" =
      setequal(d$nodes$cls, c("lp_s", "pend")) &&
      identical(d$cells$tier[d$cells$grid10_id == 311], 1L),
    "hover: the label of each path and cell; the reserves of a node with their states; each pinch point of a cell" =
      all(grepl(MAP_LABEL_MODELLED, c(d$paths$tip, d$cells$tip), fixed = TRUE)) &&
      grepl("reserves: B (S1)", d$nodes$tip[d$nodes$node_id == 2], fixed = TRUE) &&
      grepl("pinch point: 2 of 2", d$cells$tip[d$cells$grid10_id == 311], fixed = TRUE),
    "markers: the points of the node and pinch-point marks are read (lat, lng arrays)" =
      sum(cpts$method == "addCircleMarkers") == 3L + 1L + 2L,
    "K1 (i): the map of made-up layers passes (each check)" =
      all(vapply(k1, isTRUE, logical(1))),
    "K1 (i), kp1: a node point that is allowed only in the pane of the paths is found" =
      !isTRUE(k1_bad[[2]]),
    "legend: the title, the label of the paths, one symbol for each label; no address" =
      grepl(MAP_FIG03_TITLE, leg, fixed = TRUE) &&
      grepl(MAP_LABEL_MODELLED, leg, fixed = TRUE) &&
      lengths(regmatches(leg, gregexpr("<svg", leg))) ==
        lengths(regmatches(leg, gregexpr("<span>", leg))) &&
      !grepl("(src|href)\\s*=|url\\(", leg),
    "save: the map of made-up layers is written" = identical(s1$status, "written")
  )
  data.frame(check = names(chk),
             pass = vapply(chk, function(v) isTRUE(v), logical(1)),
             stringsAsFactors = FALSE, row.names = NULL)
}

# ---- STEP 20.4: the second path for fig_03 -----------------------------------------------
# The allowed points by pane and the expected marks, from the inputs read
# again (own code: not map_fig03_data(), not pinch_node_points()).
#   src : list(res, states, paths, grid, t03, t03b, t13)
# Returns a list: allowed (by pane), node (node_id, key, cls, cut), cell
# (grid10_id, centre key, corner keys, tier, n), edges (pair_id, bridge).
map_qa_fig03_expect <- function(src, digits = MAP_DIGITS) {
  key <- function(xy) sprintf("%.*f,%.*f", digits, round(xy[, 1], digits),
                              digits, round(xy[, 2], digits))
  to_ll <- function(x, y) {
    sf::st_coordinates(sf::st_transform(sf::st_sfc(
      lapply(seq_along(x), function(i) sf::st_point(c(x[i], y[i]))),
      crs = CRS_ANALYSIS), CRS_WGS84))[, 1:2, drop = FALSE]
  }
  res <- src$res
  has <- toupper(as.character(res$geometry_present)) == "TRUE" &
    !sf::st_is_empty(res)
  t03 <- src$t03
  b <- function(v) toupper(v) == "TRUE"
  # The nodes: the centroid of the union of the polygons of the reserves of
  # each node (Decision 29 point 4), in the analysis CRS.
  nid <- sort(unique(as.integer(t03$node_id)))
  cxy <- t(vapply(nid, function(n) {
    u <- as.integer(t03$unit_id[as.integer(t03$node_id) == n])
    g <- sf::st_union(sf::st_geometry(res)[as.integer(res$unit_id) %in% u])
    as.numeric(sf::st_coordinates(sf::st_centroid(g)))[1:2]
  }, numeric(2)))
  first <- match(nid, as.integer(t03$node_id))
  cls <- ifelse(b(t03$linchpin[first]),
                paste0("lp_", ifelse(b(t03$stable_linchpin[first]), "s", "n"),
                       ifelse(b(t03$cross_group_dependent[first]), "x", "")),
                ifelse(b(t03$pendant[first]), "pend", "oth"))
  node <- data.frame(node_id = nid, key = key(to_ll(cxy[, 1], cxy[, 2])),
                     cls = cls, cut = b(t03$cut_node[first]),
                     name = t03$node_name[first], stringsAsFactors = FALSE)
  # The 10 km cells from their id and the analysis grid (Decision 20 p1).
  r <- src$grid
  gm <- PINCH_PUBLISH_GRID_M
  fact <- round(gm / terra::xres(r))
  nc10 <- ceiling(terra::ncol(r) / fact)
  tb <- src$t03b
  id <- as.integer(tb$grid10_id)
  cx <- terra::xmin(r) + (((id - 1L) %% nc10) + 0.5) * gm
  cy <- terra::ymax(r) - (((id - 1L) %/% nc10) + 0.5) * gm
  ids <- sort(unique(id))
  k <- match(ids, id)
  h <- gm / 2
  corner <- lapply(seq_along(ids), function(i) {
    key(to_ll(cx[k[i]] + c(-h, h, h, -h), cy[k[i]] + c(-h, -h, h, h)))
  })
  tier <- vapply(ids, function(g) min(as.integer(tb$pinch_tier[id == g])), numeric(1))
  cell <- data.frame(grid10_id = ids, key = key(to_ll(cx[k], cy[k])),
                     tier = as.integer(tier),
                     n = vapply(ids, function(g) sum(id == g), integer(1)),
                     stringsAsFactors = FALSE)
  centre_ok <- all(abs(as.numeric(tb$grid10_x_km) * 1000 - cx) < 1e-6) &&
    all(abs(as.numeric(tb$grid10_y_km) * 1000 - cy) < 1e-6)
  # The edges of the network (tbl_13) and their lines.
  t13 <- src$t13
  ed <- t13[t13$link_role %in% MAP_FIG03_EDGE_ROLES, ]
  edges <- data.frame(pair_id = as.integer(ed$pair_id), bridge = b(ed$is_bridge),
                      from = ed$from_name, to = ed$to_name,
                      cost = as.numeric(ed$cost_rkm),
                      path_km = as.numeric(ed$path_km),
                      gap_km = as.numeric(ed$gap_km), stringsAsFactors = FALSE)
  lines <- src$paths[as.integer(src$paths$pair_id) %in% edges$pair_id, ]
  allowed <- list(
    tn_states = map_qa_keys(src$states, digits),
    tn_reserves = map_qa_keys(res[has, ], digits),
    tn_paths = map_qa_keys(lines, digits),
    tn_cells10 = unique(unlist(corner)),
    tn_pinch1 = cell$key[cell$tier == 1L],
    tn_pinch23 = cell$key[cell$tier != 1L],
    tn_nodes = unique(node$key))
  list(allowed = allowed, node = node, cell = cell, corner = corner,
       centre_ok = centre_ok, edges = edges, n_res = sum(has),
       res_names = res$unit_name[has][order(as.integer(res$unit_id[has]))],
       res_states = res$state[has][order(as.integer(res$unit_id[has]))],
       n_states = nrow(src$states), tb = tb)
}

# The checks of the saved file of fig_03 that are its own (STEP 20.4).
#   rd  : map_qa_read() of the file
#   ex  : map_qa_fig03_expect()
#   k5, k7 : the constants of scripts/05 and scripts/07 (the colours)
# Returns a data frame: group, check, value, pass.
map_qa_fig03 <- function(rd, ex, k5, k7) {
  out <- list()
  add <- function(group, check, value, pass) {
    out[[length(out) + 1L]] <<- data.frame(
      group = group, check = check, value = as.character(value),
      pass = isTRUE(pass), stringsAsFactors = FALSE)
  }
  j <- rd$json[[1]]
  calls <- j$x$calls
  meth <- vapply(calls, function(cl) as.character(cl$method), character(1))
  pane_of <- function(cl) {
    for (a in cl$args) if (is.list(a) && !is.null(a[["pane"]])) return(as.character(a[["pane"]])[1])
    NA_character_
  }
  pn <- vapply(calls, pane_of, character(1))
  get <- function(m, p) calls[which(meth == m & pn %in% p)]
  chr <- function(x) as.character(unlist(x))
  num <- function(x) as.numeric(unlist(x))
  hex <- function(x) tolower(chr(x))
  # The panes (pn1).
  cp <- calls[meth == "createMapPane"]
  pane_tab <- stats::setNames(vapply(cp, function(cl) num(cl$args[[2]])[1], numeric(1)),
                              vapply(cp, function(cl) chr(cl$args[[1]])[1], character(1)))
  want_p <- c("tn_states", "tn_reserves", "tn_paths", "tn_cells10", "tn_pinch23",
              "tn_nodes", "tn_pinch1")
  add("layers", "the panes are those of fig_03, each with its zIndex of MAP_PANES (pn1)",
      paste(length(pane_tab), "panes"),
      setequal(names(pane_tab), want_p) && !anyDuplicated(names(pane_tab)) &&
        all(pane_tab[want_p] == MAP_PANES[want_p]))
  add("layers", "each call with a point is in a pane (kp1)",
      paste(sum(is.na(pn) & meth %in% c("addPolygons", "addPolylines", MAP_MARKER_METHODS)),
            "calls with no pane"),
      !any(is.na(pn) & meth %in% c("addPolygons", "addPolylines", MAP_MARKER_METHODS)))
  # The state lines and the reserves (B1; ro1; cf2 and oh2 of task 20.2).
  st <- get("addPolygons", "tn_states")
  add("layers", "the state lines: one layer, no fill, one feature for each state, the sources in the attribution (tx1)",
      paste(length(st), "layer(s)"),
      length(st) == 1L && length(st[[1]]$args[[1]]) == ex$n_states &&
        isFALSE(st[[1]]$args[[4]]$fill) &&
        identical(chr(st[[1]]$args[[4]]$attribution), MAP_FIG03_SOURCES))
  rs <- get("addPolygons", "tn_reserves")
  rtip <- if (length(rs) == 1L) chr(rs[[1]]$args[[7]]) else character(0)
  r_ok <- length(rtip) == ex$n_res && all(vapply(seq_along(rtip), function(i) {
    v <- map_qa_tip_fields(rtip[i])
    identical(unname(v[".name"]), ex$res_names[i]) &&
      identical(unname(v["state"]), ex$res_states[i])
  }, logical(1)))
  # cf2, fo1 and oh2 of task 20.2: the fill of the PNG file at
  # MAP_FILL_OPACITY, the INK outline, the hover on the whole reserve.
  r_sty <- length(rs) == 1L && isTRUE(rs[[1]]$args[[4]]$fill) &&
    identical(unique(hex(rs[[1]]$args[[4]]$fillColor)),
              tolower(k7[[MAP_FIG03_RESERVE_FILL]])) &&
    isTRUE(all.equal(unique(num(rs[[1]]$args[[4]]$fillOpacity)),
                     MAP_FILL_OPACITY)) &&
    identical(unique(hex(rs[[1]]$args[[4]]$color)), tolower(k5$INK))
  add("layers", "the reserves: one layer, the fill of the PNG file at MAP_FILL_OPACITY and the INK outline, one feature for each reserve with a polygon, with its name and state (cf2, fo1, oh2)",
      paste(length(rtip), "of", ex$n_res, "reserves;",
            if (r_sty) "the fill and the outline as set" else "not the fill or the outline as set"),
      r_sty && r_ok && length(rs[[1]]$args[[1]]) == ex$n_res)
  # The edge paths (P4a).
  pc <- get("addPolylines", "tn_paths")
  pid <- if (length(pc) == 1L) chr(pc[[1]]$args[[2]]) else character(0)
  e <- ex$edges
  k <- match(paste0("pair_", e$pair_id), pid)
  ps <- MAP_FIG03_PATH_STYLE
  want_col <- tolower(vapply(ifelse(e$bridge, "bridge", "link"), function(z)
    k7[[ps$colour[ps$kind == z]]], character(1)))
  want_w <- ps$weight[match(ifelse(e$bridge, "bridge", "link"), ps$kind)]
  sty_ok <- length(pc) == 1L && !anyNA(k) && length(pid) == nrow(e) &&
    identical(hex(pc[[1]]$args[[4]]$color)[k], unname(want_col)) &&
    isTRUE(all.equal(num(pc[[1]]$args[[4]]$weight)[k], want_w))
  add("paths", "one line for each edge of tbl_13, by its pair; the colour and the width of a link or a bridge link",
      paste(length(pid), "lines;", nrow(e), "edges;", sum(e$bridge), "bridge links"),
      sty_ok)
  ptip <- if (length(pc) == 1L) chr(pc[[1]]$args[[7]]) else character(0)
  tip_bad <- if (!sty_ok) nrow(e) else sum(!vapply(seq_len(nrow(e)), function(i) {
    v <- map_qa_tip_fields(ptip[k[i]])
    sig <- function(a) signif(a, SITE_SIGNIF)
    identical(unname(v[".name"]), paste(e$from[i], "–", e$to[i])) &&
      identical(unname(v["link"]), if (e$bridge[i]) "bridge link" else "link") &&
      isTRUE(all.equal(as.numeric(v["cost_rkm"]), sig(e$cost[i]))) &&
      isTRUE(all.equal(as.numeric(v["path_km"]), sig(e$path_km[i]))) &&
      isTRUE(all.equal(as.numeric(v["gap_km"]), sig(e$gap_km[i]))) &&
      identical(unname(v["note"]), MAP_LABEL_MODELLED)
  }, logical(1)))
  add("paths", "the hover text of each line: the pair, the link, the cost, the length and the gap of tbl_13, and the label (hf1, tx1)",
      paste(tip_bad, "of", nrow(e), "not as tbl_13"), sty_ok && tip_bad == 0)
  # The marks.
  mk <- MAP_FIG03_MARKS
  mcol <- function(cl, what) tolower(vapply(mk[[what]][match(cl, mk$cls)], function(z)
    if (is.na(z)) NA_character_ else k7[[z]], character(1)))
  marks <- function(cl) {
    if (length(cl) != 1L) return(NULL)
    a <- cl[[1]]$args
    data.frame(id = chr(a[[4]]), key = sprintf("%.*f,%.*f", MAP_DIGITS, num(a[[2]]),
                                                MAP_DIGITS, num(a[[1]])),
               radius = num(a[[3]]), colour = hex(a[[6]]$color),
               tip = chr(a[[11]]), stringsAsFactors = FALSE)
  }
  nm <- marks(get("addCircleMarkers", "tn_nodes"))
  nd <- ex$node
  want_ids <- c(paste0("node_", nd$node_id), paste0("cut_", nd$node_id[nd$cut]))
  n_ok <- !is.null(nm) && setequal(nm$id, want_ids) && !anyDuplicated(nm$id)
  pos_bad <- if (!n_ok) NA else {
    kk <- match(sub("^(node|cut)_", "", nm$id), as.character(nd$node_id))
    sum(nm$key != nd$key[kk])
  }
  add("nodes", "one mark for each node of tbl_03, and one ring for each cut node, by their node id",
      if (is.null(nm)) "no layer" else paste(sum(startsWith(nm$id, "node_")), "nodes;",
                                             sum(startsWith(nm$id, "cut_")), "rings"),
      n_ok)
  add("nodes", "each mark and ring is at the centroid of the union of the polygons of its node (Decision 29 point 4)",
      paste(pos_bad, "not at the centroid"), n_ok && identical(pos_bad, 0L))
  cls_bad <- if (!n_ok) NA else {
    kk <- match(sub("^(node|cut)_", "", nm$id), as.character(nd$node_id))
    want <- ifelse(startsWith(nm$id, "cut_"), "cut", nd$cls[kk])
    sum(nm$colour != mcol(want, "colour") |
          abs(nm$radius - mk$radius[match(want, mk$cls)]) > 1e-9)
  }
  add("nodes", "the class of each mark (its colour and its radius) is the class of its node in tbl_03 (mk1)",
      paste(cls_bad, "not the class"), n_ok && identical(cls_bad, 0L))
  ntip_bad <- if (!n_ok) NA else {
    kk <- match(sub("^(node|cut)_", "", nm$id), as.character(nd$node_id))
    sum(!vapply(seq_len(nrow(nm)), function(i) {
      v <- map_qa_tip_fields(nm$tip[i])
      identical(unname(v[".name"]), nd$name[kk[i]]) &&
        identical(names(v)[-1], MAP_FIG03_HOVER_NODE)
    }, logical(1)))
  }
  add("nodes", "the hover text of each mark: the name of its node and the fields of MAP_FIG03_HOVER_NODE (hf1)",
      paste(ntip_bad, "not as tbl_03"), n_ok && identical(ntip_bad, 0L))
  # The pinch points (N1, pm1).
  cc <- get("addPolygons", "tn_cells10")
  ce <- ex$cell
  cid <- if (length(cc) == 1L) chr(cc[[1]]$args[[2]]) else character(0)
  kc <- match(paste0("cell10_", ce$grid10_id), cid)
  cell_ok <- length(cc) == 1L && length(cid) == nrow(ce) && !anyNA(kc)
  corner_bad <- if (!cell_ok) NA else sum(!vapply(seq_len(nrow(ce)), function(i) {
    p <- map_qa_points(cc[[1]]$args[[1]][[kc[i]]])$pts
    kk <- sprintf("%.*f,%.*f", MAP_DIGITS, p[, 1], MAP_DIGITS, p[, 2])
    nrow(p) == 5L && setequal(kk, ex$corner[[i]])
  }, logical(1)))
  add("pinch points", "one outline for each 10 km cell of tbl_03b, with the 4 corners of its cell (N1, pm1)",
      paste(length(cid), "outlines;", nrow(ce), "cells;", corner_bad, "not the corners"),
      cell_ok && identical(corner_bad, 0L))
  pm <- rbind(marks(get("addCircleMarkers", "tn_pinch1")),
              marks(get("addCircleMarkers", "tn_pinch23")))
  kp <- if (is.null(pm)) integer(0) else match(paste0("pinch_", ce$grid10_id), pm$id)
  pm_ok <- !is.null(pm) && nrow(pm) == nrow(ce) && !anyNA(kp)
  pm_bad <- if (!pm_ok) NA else {
    want <- paste0("t", ce$tier)
    sum(pm$key[kp] != ce$key | pm$colour[kp] != mcol(want, "colour") |
          abs(pm$radius[kp] - mk$radius[match(want, mk$cls)]) > 1e-9)
  }
  p1 <- marks(get("addCircleMarkers", "tn_pinch1"))
  add("pinch points", "one mark for each 10 km cell at the centre of its cell, with the class of its highest tier; tier 1 in its own pane (pm1, pn1)",
      paste(if (is.null(pm)) 0 else nrow(pm), "marks;", pm_bad, "not as the cell"),
      pm_ok && identical(pm_bad, 0L) &&
        setequal(if (is.null(p1)) character(0) else p1$id,
                 paste0("pinch_", ce$grid10_id[ce$tier == 1L])))
  tb <- ex$tb
  ctip <- if (cell_ok) chr(cc[[1]]$args[[7]]) else character(0)
  n_listed <- 0L
  ptip_bad <- if (!cell_ok || !pm_ok) NA else sum(!vapply(seq_len(nrow(ce)), function(i) {
    v <- map_qa_tip_fields(ctip[kc[i]])
    rows <- tb[as.integer(tb$grid10_id) == ce$grid10_id[i], ]
    rows <- rows[order(as.integer(rows$pinch_tier), as.integer(rows$site_id)), ]
    n_listed <<- n_listed + sum(names(v) == "pinch point")
    identical(unname(v[".name"]), MAP_FIG03_CELL_TITLE) &&
      identical(unname(v["note"]), MAP_FIG03_CELL_NOTE) &&
      sum(names(v) == "pinch point") == nrow(rows) &&
      identical(unname(v[names(v) == "pinch_tier"]), rows$pinch_tier) &&
      identical(unname(v[names(v) == "links"]), rows$links) &&
      identical(ctip[kc[i]], pm$tip[kp[i]])
  }, logical(1)))
  add("pinch points", "the hover text of each cell lists each pinch point of the cell (its tier and its links, as tbl_03b), with the note (hf1, tx1)",
      paste(n_listed, "pinch points listed;", nrow(tb), "in tbl_03b;", ptip_bad,
            "cells not as tbl_03b"),
      identical(ptip_bad, 0L) && n_listed == nrow(tb))
  add("pinch points", "each centre of tbl_03b is the centre of its 10 km cell of the analysis grid (Decision 20 p1)",
      if (ex$centre_ok) "each centre" else "not each centre", ex$centre_ok)
  # The check boxes (lc2) and the groups of the layers.
  lc <- calls[meth == "addLayersControl"]
  grp <- function(cl, i) chr(cl[[1]]$args[[i]])
  g_ok <- length(lc) == 1L &&
    identical(chr(lc[[1]]$args[[2]]), unname(MAP_FIG03_GROUPS)) &&
    length(pc) == 1L && identical(unique(grp(pc, 3)), MAP_FIG03_GROUPS[["paths"]]) &&
    cell_ok && identical(unique(grp(cc, 3)), MAP_FIG03_GROUPS[["pinch"]]) &&
    identical(unique(chr(get("addCircleMarkers", "tn_nodes")[[1]]$args[[5]])),
              MAP_FIG03_GROUPS[["nodes"]])
  add("layers", "the check boxes: the paths, the nodes and the pinch points, each layer in its group (lc2)",
      paste(chr(if (length(lc) == 1L) lc[[1]]$args[[2]] else NULL), collapse = ", "), g_ok)
  # The legend (lg2; tx1).
  lg <- calls[meth == "addControl"]
  lh <- if (length(lg) == 1L) chr(lg[[1]]$args[[1]]) else ""
  labs <- MAP_FIG03_LABELS
  labs[c("lp_n", "lp_nx")] <- sprintf(labs[c("lp_n", "lp_nx")], 1L + length(PINCH_COMPARE_VARIANTS))
  labs["t3"] <- sprintf(labs["t3"], PINCH_SHARED_MIN_EDGES)
  want_l <- c(labs[c("link", "bridge", "cell10")],
              labs[unique(c(nd$cls, if (any(nd$cut)) "cut"))],
              labs[unique(paste0("t", ce$tier))])
  l_ok <- length(lg) == 1L && grepl(MAP_FIG03_TITLE, lh, fixed = TRUE) &&
    grepl(MAP_LABEL_MODELLED, lh, fixed = TRUE) &&
    all(vapply(want_l, function(z) grepl(htmltools::htmlEscape(z), lh, fixed = TRUE),
               logical(1))) &&
    !grepl("(src|href)\\s*=|url\\(", lh)
  add("layers", "the legend: one control with the title, the label of the paths and of the pinch points, each class that has a mark; no address (lg2, tx1)",
      paste(length(want_l), "labels"), l_ok)
  do.call(rbind, out)
}

# The hand-made case of STEP 20.4: a map of the made-up inputs, saved, then
# planted errors in its JSON. Returns a data frame: check, pass.
map_qa_self_test_fig03 <- function() {
  tmp <- tempfile("map03qa_"); dir.create(tmp)
  on.exit(unlink(tmp, recursive = TRUE))
  x <- map_fig03_test_inputs()
  d <- map_fig03_data(x$res, x$states, x$paths, x$grid, x$t03, x$t03b, x$t13,
                      digits = MAP_DIGITS)
  mp <- map_fig03_map(d, x$k5, x$k7, "fig_03_reserve_network", max_zoom = 10L)
  f <- file.path(tmp, "fig_03_reserve_network.html")
  map_save_widget(mp$widget, f, "t")
  ex <- map_qa_fig03_expect(x)
  run <- function(path) {
    rd <- map_qa_read(path)
    q <- rbind(map_qa_leaflet(rd, "fig_03_reserve_network", ex$allowed,
                              MAP_QA_METHODS$fig_03_reserve_network, max_zoom = 10L),
               map_qa_fig03(rd, ex, x$k5, x$k7))
    stats::setNames(q$pass, paste(q$group, q$check))
  }
  # A planted error: change the parsed JSON, write it back into a copy.
  html <- readChar(f, file.size(f), useBytes = TRUE)
  re <- '(?s)(<script type="application/json" data-for="[^"]*">)(.*?)(</script>)'
  js <- sub(re, "\\2", regmatches(html, regexpr(re, html, perl = TRUE)), perl = TRUE)
  plant <- function(fun, name) {
    o <- jsonlite::fromJSON(js, simplifyVector = FALSE)
    o <- fun(o)
    new <- jsonlite::toJSON(o, auto_unbox = TRUE, digits = NA, null = "null")
    p <- file.path(tmp, name)
    h2 <- sub(re, paste0("\\1", gsub("\\\\", "\\\\\\\\", new), "\\3"), html, perl = TRUE)
    writeChar(h2, p, eos = NULL, useBytes = TRUE)
    p
  }
  ci <- function(o, m, pane) {
    which(vapply(o$x$calls, function(cl) {
      identical(cl$method, m) && any(vapply(cl$args, function(a)
        is.list(a) && identical(a[["pane"]], pane), logical(1)))
    }, logical(1)))[1]
  }
  g <- function(r, pat) r[grepl(pat, names(r), fixed = TRUE)]
  ok <- run(f)
  r_node <- run(plant(function(o) {
    i <- ci(o, "addCircleMarkers", "tn_nodes")
    o$x$calls[[i]]$args[[1]][[1]] <- o$x$calls[[i]]$args[[1]][[1]] + 0.01
    o }, "p1.html"))
  r_tier <- run(plant(function(o) {
    i <- ci(o, "addCircleMarkers", "tn_pinch23")
    o$x$calls[[i]]$args[[6]]$color <- x$k7$INK
    o }, "p2.html"))
  r_path <- run(plant(function(o) {
    i <- ci(o, "addPolylines", "tn_paths")
    o$x$calls[[i]]$args[[1]] <- o$x$calls[[i]]$args[[1]][1]
    o$x$calls[[i]]$args[[2]] <- o$x$calls[[i]]$args[[2]][1]
    o }, "p3.html"))
  r_leg <- run(plant(function(o) {
    i <- which(vapply(o$x$calls, function(cl) identical(cl$method, "addControl"), logical(1)))
    o$x$calls[[i]]$args[[1]] <- paste0(o$x$calls[[i]]$args[[1]],
                                       "<img src='https://example.org/a.png'>")
    o }, "p4.html"))
  r_cell <- run(plant(function(o) {
    i <- ci(o, "addPolygons", "tn_cells10")
    ring <- o$x$calls[[i]]$args[[1]][[1]][[1]][[1]]
    ring$lng <- append(ring$lng, list((ring$lng[[1]] + ring$lng[[2]]) / 2), 1)
    ring$lat <- append(ring$lat, list((ring$lat[[1]] + ring$lat[[2]]) / 2), 1)
    o$x$calls[[i]]$args[[1]][[1]][[1]][[1]] <- ring
    o }, "p5.html"))
  r_tip <- run(plant(function(o) {
    i <- ci(o, "addPolygons", "tn_cells10")
    tp <- unlist(o$x$calls[[i]]$args[[7]])
    tp <- sub("<br>pinch point: 2 of 2.*$", "", tp)
    o$x$calls[[i]]$args[[7]] <- as.list(tp)
    o }, "p6.html"))
  r_fill <- run(plant(function(o) {
    i <- ci(o, "addPolygons", "tn_reserves")
    o$x$calls[[i]]$args[[4]]$fillColor <- x$k7$PAL_GROW
    o }, "p7.html"))
  chk <- list(
    "read and check: the map of made-up layers passes each check" =
      length(ok) >= 20 && all(ok),
    "a node mark that is moved is found (K1 (ii) and the centroid)" =
      !all(g(r_node, "allowed kind")) && !all(g(r_node, "centroid")),
    "a pinch-point mark with the colour of another class is found" =
      !all(g(r_tier, "highest tier")),
    "a path that is not in the file is found" =
      !all(g(r_path, "one line for each edge")),
    "a legend with an address is found" =
      !all(g(r_leg, "the legend")),
    "a cell outline with a point that is not a corner is found" =
      !all(g(r_cell, "allowed kind")) && !all(g(r_cell, "4 corners")),
    "a cell whose hover text lists fewer pinch points is found" =
      !all(g(r_tip, "lists each pinch point")),
    "a reserve fill that is not the fill of the PNG file is found (cf2)" =
      !all(g(r_fill, "the fill of the PNG file")) &&
      all(r_fill[!grepl("the fill of the PNG file", names(r_fill), fixed = TRUE)])
  )
  data.frame(check = names(chk),
             pass = vapply(chk, function(v) isTRUE(v), logical(1)),
             stringsAsFactors = FALSE, row.names = NULL)
}

# =============================================================================
# Task 20.3 (2026-11-28): STEP 20.2 — the maps of fig_04, fig_05 and fig_06
# (Decision 29 points 5, 6, 9 and 10: S3 with Sf1, G2, H3, T2; the process
# choices of task 19.2: lv1, rd1, ht1, zm1; of task 20.1: cc1, hf1, tx1,
# ec1, lg2, pn1, rg1, kp1; of task 20.3: co1, ca1, sr1), and the second
# path of their QA (STEP 20.4).
#   map_cell_index()        the cell index (ix, iy) of a model cell id
#   map_cell_polys()        the polygon of a cell: its 4 corners (Sf1)
#   map_hatch_lines()       the hatch lines of a cell (H3, ht1)
#   map_cell_area_range()   the area range of the model cells (ca1)
#   map_value_text()        the value of a cell as text (rd1)
#   map_class_colours(), map_value_colours()   the colours of the PNG files
#   map_doi()               the DOI of a GBIF DOI file
#   map_svg_square(), map_svg_hatch(), map_svg_bar()   the symbols (lg2)
#   map_fig45_data(), map_fig06_data()   the layers of the maps
#   map_fig45_map(), map_fig06_map()     the leaflet widgets
#   map_self_test_cells()   the hand-made case of STEP 20.2
#   map_qa_cells_expect(), map_qa_cells()   the checks of the saved files
#   map_qa_self_test_cells() the hand-made case of STEP 20.4
# Needs R/00_functions_fig.R (fig_class_labels(), fig_quad_area_km2()).
# SENSITIVE DATA: the maps hold the 0.2 degree model cells (tier T1) with
# the class and the value (fig_04, fig_05) or the Gi* class of the
# effort_inat Gi* (fig_06). No cell id, rank, covariate, presence or
# background field, record count, Gi* value or p-value is in a file; no
# tiger Gi* and no tiger record is read (Decision 29 points 5 and 6).
# =============================================================================

# ---- The model cells (Sf1) -------------------------------------------------------------
# The cell index of each model cell id (sdm_cell_id(): id = iy x
# SDM_ID_BASE + ix). Returns a data frame: ix, iy.
map_cell_index <- function(id, base = SDM_ID_BASE) {
  id <- suppressWarnings(as.integer(id))
  if (anyNA(id) || any(id < 0L)) {
    stop("map_cell_index(): a cell id is NA or below 0.", call. = FALSE)
  }
  data.frame(ix = id %% base, iy = id %/% base)
}

# The polygon of each cell (ix, iy): its 4 corners, whole multiples of deg
# (Sf1; no point between the corners), and the first point again, in
# lng/lat and rounded (rd1). Returns an sfc of POLYGON (EPSG:4326).
map_cell_polys <- function(ix, iy, deg = SDM_GRAIN_DEG, digits = MAP_DIGITS) {
  x0 <- round(ix * deg, digits); x1 <- round((ix + 1L) * deg, digits)
  y0 <- round(iy * deg, digits); y1 <- round((iy + 1L) * deg, digits)
  sf::st_sfc(lapply(seq_along(ix), function(i) {
    sf::st_polygon(list(rbind(c(x0[i], y0[i]), c(x1[i], y0[i]),
                              c(x1[i], y1[i]), c(x0[i], y1[i]),
                              c(x0[i], y0[i]))))
  }), crs = CRS_WGS84)
}

# The hatch lines of each cell (ht1 of task 19.2): lines at 45 degrees,
# y = x + c with c in steps of `step`, cut to the cell: with deg = 0.2 and
# step = 0.1, the diagonal of the corners and two lines through the
# midpoints of the edges. Each end is a corner or the midpoint of an edge.
# Returns an sfc of LINESTRING (EPSG:4326; 3 lines for each cell).
map_hatch_lines <- function(ix, iy, deg = SDM_GRAIN_DEG,
                            step = MAP_HATCH_STEP_DEG, digits = MAP_DIGITS) {
  n <- round(deg / step)
  if (n < 1 || abs(n * step - deg) > 1e-9) {
    stop("map_hatch_lines(): the step must divide the side of a cell.",
         call. = FALSE)
  }
  ks <- seq(-(n - 1L), n - 1L)
  out <- vector("list", length(ix) * length(ks))
  j <- 0L
  for (i in seq_along(ix)) {
    x0 <- ix[i] * deg; y0 <- iy[i] * deg
    for (k in ks) {
      r <- k * step
      a <- if (r >= 0) c(x0, y0 + r) else c(x0 - r, y0)
      b <- if (r >= 0) c(x0 + deg - r, y0 + deg) else c(x0 + deg, y0 + deg + r)
      j <- j + 1L
      out[[j]] <- sf::st_linestring(round(rbind(a, b), digits))
    }
  }
  sf::st_sfc(out, crs = CRS_WGS84)
}

# ca1 of task 20.3: the area range (km2 on the WGS 84 ellipsoid, rounded to
# whole km2) of the cells of the rows iy, as the PNG code
# (fig_quad_area_km2(), caption item 1 of Decision 25 point 5).
map_cell_area_range <- function(iy, deg = SDM_GRAIN_DEG) {
  a <- fig_quad_area_km2(iy * deg, (iy + 1L) * deg, deg)
  round(range(a))
}

# rd1 of task 19.2: a value to `decimals` decimals; "< 0.01" below 0.005.
map_value_text <- function(v, decimals = MAP_VALUE_DECIMALS) {
  lim <- 0.5 * 10^-decimals
  ifelse(is.na(v), "NA",
         ifelse(v < lim,
                paste0("< ", formatC(10^-decimals, format = "f",
                                     digits = decimals)),
                formatC(v, format = "f", digits = decimals)))
}

# The colours of the PNG files (cc1): a hex colour of 6 digits (no alpha).
map_hex6 <- function(x) toupper(substr(x, 1, 7))
# fig_04: the colour of each class (scripts/09 STEP 16.2: viridis of
# FIG_STAGE3_PALETTE, class k = colour k). Returns a named vector ("1".."k").
map_class_colours <- function(k = SDM_PUB_N_CLASSES,
                              option = FIG_STAGE3_PALETTE) {
  stats::setNames(map_hex6(viridisLite::viridis(k, option = option)),
                  as.character(seq_len(k)))
}
# fig_05: the colour of each value on the continuous scale of the PNG file
# (scale_fill_viridis_c(limits = c(0, 1)) of ggplot2: 6 colours of the
# palette and a ramp in the Lab space).
map_value_colours <- function(v, option = FIG_STAGE3_PALETTE) {
  pal <- scales::gradient_n_pal(scales::viridis_pal(option = option)(6),
                                values = NULL, space = "Lab")
  map_hex6(pal(scales::rescale(v, from = c(0, 1))))
}

# The DOI of a GBIF DOI file (the line "DOI: ...", as fig_doi() of
# scripts/09 STEP 16.2).
map_doi <- function(lines) {
  d <- sub("^DOI:\\s*", "", grep("^DOI:", lines, value = TRUE))
  if (length(d) != 1L || !nzchar(d)) {
    stop("map_doi(): a GBIF DOI file must hold one line \"DOI: ...\".",
         call. = FALSE)
  }
  d
}

# ---- The symbols of the legend (lg2) ---------------------------------------------------
map_svg_square <- function(fill, sz = MAP_LEGEND_SYMBOL_PX) {
  stopifnot(map_hex_ok(fill))
  h <- sz[["height"]] - 4
  paste0(map_svg_open(sz),
         sprintf("<rect x='%g' y='2' width='%g' height='%g' fill='%s'/>",
                 (sz[["width"]] - h) / 2, h, h, fill), "</svg>")
}
# A hatched cell: the heavy outline and 3 lines at 45 degrees (H3).
map_svg_hatch <- function(colour, halo, sz = MAP_LEGEND_SYMBOL_PX) {
  stopifnot(map_hex_ok(c(colour, halo)))
  h <- sz[["height"]] - 4
  x0 <- (sz[["width"]] - h) / 2; y0 <- 2
  seg <- function(ax, ay, bx, by, col, w) {
    sprintf("<line x1='%g' y1='%g' x2='%g' y2='%g' stroke='%s' stroke-width='%g'/>",
            ax, ay, bx, by, col, w)
  }
  s <- h / 2
  ln <- function(col, w) paste0(
    seg(x0, y0 + h, x0 + h, y0, col, w),
    seg(x0, y0 + s, x0 + s, y0, col, w),
    seg(x0 + s, y0 + h, x0 + h, y0 + s, col, w))
  paste0(map_svg_open(sz), ln(halo, 2.5), ln(colour, 1),
         sprintf("<rect x='%g' y='%g' width='%g' height='%g' fill='none' stroke='%s' stroke-width='1.5'/>",
                 x0, y0, h, h, colour), "</svg>")
}
# fig_05: a colour bar of n_steps small rectangles (no gradient element:
# no address in the legend) and the ticks below it.
map_svg_bar <- function(ticks, colour_fun, ink, n_steps = 60L,
                        sz = MAP_LEGEND_BAR_PX) {
  w <- sz[["width"]]; h <- sz[["height"]]
  x0 <- 4; bw <- w - 8
  v <- (seq_len(n_steps) - 0.5) / n_steps
  cols <- colour_fun(v)
  stopifnot(map_hex_ok(c(cols, ink)))
  rects <- paste0(sprintf("<rect x='%.2f' y='0' width='%.2f' height='%d' fill='%s'/>",
                          x0 + (seq_len(n_steps) - 1) * bw / n_steps,
                          bw / n_steps + 0.3, as.integer(h), cols),
                  collapse = "")
  tx <- paste0(sprintf(paste0("<text x='%.2f' y='%d' font-size='10' ",
                              "text-anchor='middle' fill='%s'>%s</text>"),
                       x0 + ticks * bw, as.integer(h + 11), ink,
                       as.character(ticks)), collapse = "")
  paste0(sprintf("<svg width='%d' height='%d' viewBox='0 0 %d %d' aria-hidden='true' style='flex:none;'>",
                 as.integer(w), as.integer(h + 14), as.integer(w),
                 as.integer(h + 14)), rects, tx, "</svg>")
}

# ---- The layers -------------------------------------------------------------------------
# The reserve outlines (each reserve with a polygon; ro1; B1) and the state
# lines, in lng/lat and rounded (rd1), with the hover text of a reserve
# (oh1: the name and the state).
map_base_layers <- function(res, states, digits = MAP_DIGITS) {
  has <- map_bool(res$geometry_present) & !sf::st_is_empty(res)
  rp <- res[has, ]
  rp <- rp[order(as.integer(rp$unit_id)), ]
  rv <- data.frame(unit_name = rp$unit_name, state = rp$state,
                   stringsAsFactors = FALSE)
  res_ll <- sf::st_sf(unit_id = as.integer(rp$unit_id),
                      tip = map_hover_html(rv, "unit_name", "state"),
                      geometry = map_round_sfc(sf::st_transform(
                        sf::st_geometry(rp), CRS_WGS84), digits))
  st_ll <- map_round_sfc(sf::st_geometry(sf::st_transform(states, CRS_WGS84)),
                         digits)
  list(res = res_ll, states = st_ll)
}

# The model cells of fig_04 and fig_05 from the prediction layer (as text:
# id, value, rank, class, out_of_range; S3 with Sf1, H3, hf1). The rank is
# not read. Returns a list: cells (sf: id, ix, iy, cls, value, oor, tip,
# fill_04, fill_05), hatch_cells (sfc), hatch_lines (sfc), res, states, keys
# (by pane; kp1), n (cells, oor, classes, area).
map_fig45_data <- function(pred, res, states, digits = MAP_DIGITS) {
  id <- suppressWarnings(as.integer(pred$id))
  cls <- suppressWarnings(as.integer(pred$class))
  val <- suppressWarnings(as.numeric(pred$value))
  oor <- map_bool(pred$out_of_range)
  if (anyNA(id) || anyDuplicated(id) || anyNA(cls) || anyNA(val) ||
      !all(cls %in% seq_len(SDM_PUB_N_CLASSES)) || any(val < 0 | val > 1) ||
      !all(toupper(trimws(pred$out_of_range)) %in% c("TRUE", "FALSE"))) {
    stop("map_fig45_data(): the prediction layer needs a unique id, a class ",
         "of 1 to ", SDM_PUB_N_CLASSES, ", a value of 0 to 1 and a flag ",
         "TRUE or FALSE in each row.", call. = FALSE)
  }
  o <- order(id)
  id <- id[o]; cls <- cls[o]; val <- val[o]; oor <- oor[o]
  ix <- map_cell_index(id)
  esc <- htmltools::htmlEscape
  f <- MAP_FIG45_HOVER
  lab <- fig_class_labels(SDM_PUB_N_CLASSES)
  tip <- paste0("<b>", esc(MAP_CELL_TITLE), "</b><br>",
                f[["class"]], ": ", esc(unname(lab[as.character(cls)])), "<br>",
                f[["value"]], ": ", esc(map_value_text(val)), "<br>",
                f[["note"]], ": ", esc(SDM_PUB_VALUE_LABEL),
                ifelse(oor, paste0("<br>", f[["hatch"]], ": ",
                                   esc(MAP_HATCH_LABEL)), ""))
  cells <- sf::st_sf(id = id, ix = ix$ix, iy = ix$iy, cls = cls, value = val,
                     oor = oor, tip = tip,
                     fill_04 = unname(map_class_colours()[as.character(cls)]),
                     fill_05 = map_value_colours(val),
                     geometry = map_cell_polys(ix$ix, ix$iy, digits = digits))
  hc <- sf::st_geometry(cells)[oor]
  hl <- map_hatch_lines(ix$ix[oor], ix$iy[oor], digits = digits)
  base <- map_base_layers(res, states, digits)
  keys <- list(
    tn_states   = map_sfc_keys(base$states, digits),
    tn_reserves = map_sfc_keys(base$res, digits),
    tn_cells    = map_sfc_keys(cells, digits),
    tn_hatch    = unique(c(if (length(hc)) map_sfc_keys(hc, digits),
                           if (length(hl)) map_sfc_keys(hl, digits))))
  list(cells = cells, hatch_cells = hc, hatch_lines = hl, res = base$res,
       states = base$states, keys = keys,
       n = list(cells = nrow(cells), oor = sum(oor),
                classes = table(factor(cls, levels = SDM_PUB_N_CLASSES:1)),
                area = map_cell_area_range(ix$iy)))
}

# The model cells of fig_06 from the effort_inat Gi* layer (as text; only
# the columns id and class are read: G2). Returns a list as
# map_fig45_data() (cells: id, ix, iy, cls, tip, fill_06; no hatch).
map_fig06_data <- function(hot, res, states, digits = MAP_DIGITS) {
  id <- suppressWarnings(as.integer(hot$id))
  cls <- as.character(hot$class)
  if (anyNA(id) || anyDuplicated(id) || !all(cls %in% GISTAR_CLASSES)) {
    stop("map_fig06_data(): the Gi* layer needs a unique id and a class of ",
         "GISTAR_CLASSES in each row.", call. = FALSE)
  }
  o <- order(id)
  id <- id[o]; cls <- cls[o]
  ix <- map_cell_index(id)
  esc <- htmltools::htmlEscape
  tip <- paste0("<b>", esc(MAP_CELL_TITLE), "</b><br>", MAP_FIG06_HOVER, ": ",
                esc(unname(MAP_FIG06_LABELS[cls])))
  cells <- sf::st_sf(id = id, ix = ix$ix, iy = ix$iy, cls = cls, tip = tip,
                     fill_06 = map_hex6(unname(FIG_GISTAR_COLOURS[cls])),
                     geometry = map_cell_polys(ix$ix, ix$iy, digits = digits))
  base <- map_base_layers(res, states, digits)
  keys <- list(tn_states   = map_sfc_keys(base$states, digits),
               tn_reserves = map_sfc_keys(base$res, digits),
               tn_cells    = map_sfc_keys(cells, digits))
  list(cells = cells, res = base$res, states = base$states, keys = keys,
       n = list(cells = nrow(cells),
                classes = table(factor(cls, levels = GISTAR_CLASSES))))
}

# ---- The maps ---------------------------------------------------------------------------
# The leaflet widget of a map of model cells (fig_04, fig_05, fig_06): the
# panes (pn1), the cells (the fill and the line in the colour of the cell,
# co1; the hover text, hv1), the state lines (no hover; the sources in the
# attribution, tx1 and sr1), the reserve outlines (oh1: the line only), the
# hatch (H3: the heavy outline and the lines, no hover), the legend (lg2),
# the fit (mt1).
#   fill    : the colour of each cell (the order of d$cells)
#   legend  : the HTML of the legend
#   sources : the sources line
# Returns a list: widget, bounds, texts, keys, methods, legend.
map_cells_map <- function(d, k5, fill, legend, sources, element_id,
                          hatch = FALSE, max_zoom = MAP_MAX_ZOOM[[element_id]]) {
  stopifnot(length(fill) == nrow(d$cells), map_hex_ok(fill))
  html <- function(x) lapply(x, htmltools::HTML)
  lo <- leaflet::labelOptions(textsize = "12px", direction = "auto")
  bounds <- map_bounds(list(sf::st_geometry(d$cells), sf::st_geometry(d$res),
                            d$states))
  panes <- c("tn_cells", "tn_states", "tn_reserves", if (hatch) "tn_hatch")
  m <- leaflet::leaflet(
    options = leaflet::leafletOptions(minZoom = MAP_MIN_ZOOM, maxZoom = max_zoom,
                                      zoomSnap = MAP_ZOOM_SNAP,
                                      zoomDelta = MAP_ZOOM_DELTA),
    elementId = element_id) |>
    leaflet::addProviderTiles(MAP_BASEMAP)
  for (p in panes) m <- leaflet::addMapPane(m, p, zIndex = MAP_PANES[[p]])
  m <- m |>
    leaflet::addPolygons(data = sf::st_geometry(d$cells), fillColor = fill,
                         fillOpacity = MAP_CELL_OPACITY, color = fill,
                         weight = MAP_CELL_WEIGHT[["line"]],
                         opacity = MAP_CELL_OPACITY,
                         label = html(d$cells$tip), popup = d$cells$tip,
                         labelOptions = lo,
                         highlightOptions = leaflet::highlightOptions(
                           weight = MAP_CELL_WEIGHT[["hover"]], color = k5$INK,
                           opacity = 1, bringToFront = TRUE),
                         options = leaflet::pathOptions(pane = "tn_cells")) |>
    leaflet::addPolygons(data = d$states, fill = FALSE, color = k5$STATE_LINE,
                         weight = MAP_LINE_WEIGHT[["state"]], opacity = 1,
                         options = leaflet::pathOptions(
                           pane = "tn_states", interactive = FALSE,
                           attribution = sources)) |>
    leaflet::addPolygons(data = d$res, fill = FALSE, color = k5$INK,
                         weight = MAP_LINE_WEIGHT[["reserve"]], opacity = 1,
                         label = html(d$res$tip), popup = d$res$tip,
                         labelOptions = lo,
                         highlightOptions = leaflet::highlightOptions(
                           weight = MAP_LINE_WEIGHT[["reserve_hover"]],
                           bringToFront = TRUE),
                         options = leaflet::pathOptions(pane = "tn_reserves"))
  if (hatch && length(d$hatch_cells) > 0) {
    no_hover <- leaflet::pathOptions(pane = "tn_hatch", interactive = FALSE)
    m <- m |>
      leaflet::addPolygons(data = d$hatch_cells, fill = FALSE, color = k5$INK,
                           weight = MAP_HATCH_WEIGHT[["outline"]], opacity = 1,
                           options = no_hover) |>
      leaflet::addPolylines(data = d$hatch_lines, color = MAP_HATCH_HALO,
                            weight = MAP_HATCH_WEIGHT[["halo"]], opacity = 1,
                            options = no_hover) |>
      leaflet::addPolylines(data = d$hatch_lines, color = k5$INK,
                            weight = MAP_HATCH_WEIGHT[["line"]], opacity = 1,
                            options = no_hover)
  }
  m <- m |>
    leaflet::addControl(html = legend, position = "bottomright",
                        className = "info legend") |>
    leaflet::fitBounds(bounds[1], bounds[2], bounds[3], bounds[4]) |>
    htmlwidgets::onRender(map_fit_js(), data = list(b = bounds,
                                                    pad = MAP_FIT_PAD_PX))
  list(widget = m, bounds = bounds,
       texts = c(sources, d$res$tip, d$cells$tip, legend), keys = d$keys,
       methods = MAP_QA_METHODS[[element_id]], legend = legend)
}

# The label of the hatch in the legend, with the count (Decision 29 point 9).
map_hatch_legend_label <- function(n) {
  paste0(toupper(substr(MAP_HATCH_LABEL, 1, 1)), substring(MAP_HATCH_LABEL, 2),
         " (", format(n, big.mark = ","), " cells)")
}

# fig_04 (the classes) or fig_05 (the value) from map_fig45_data().
#   k5      : the constants of scripts/05 (STATE_LINE, INK; cc1)
#   sources : the sources line (MAP_FIG45_SOURCES with the two DOIs; sr1)
map_fig45_map <- function(d, k5, element_id, sources,
                          max_zoom = MAP_MAX_ZOOM[[element_id]]) {
  kind <- substr(element_id, 1, 6)
  if (!kind %in% c("fig_04", "fig_05")) {
    stop("map_fig45_map(): the element id must be the stem of fig_04 or ",
         "fig_05.", call. = FALSE)
  }
  lines <- c(paste0("Model output: ", MAP_LABEL_SUITABILITY, "."),
             MAP_FIG45_T1, MAP_FIG45_CAVEAT)
  hatch_sec <- list(heading = MAP_FIG45_HEADINGS[["hatch"]],
                    symbols = map_svg_hatch(k5$INK, MAP_HATCH_HALO),
                    labels = map_hatch_legend_label(d$n$oor))
  if (kind == "fig_04") {
    cols <- map_class_colours()
    lv <- as.character(SDM_PUB_N_CLASSES:1)
    main <- list(heading = MAP_FIG45_HEADINGS[["fig_04"]],
                 symbols = vapply(cols[lv], map_svg_square, character(1)),
                 labels = unname(fig_class_labels(SDM_PUB_N_CLASSES)[lv]))
    fill <- d$cells$fill_04
  } else {
    main <- list(heading = MAP_FIG45_HEADINGS[["fig_05"]],
                 symbols = map_svg_bar(MAP_FIG05_TICKS, map_value_colours,
                                       k5$INK),
                 labels = "")
    fill <- d$cells$fill_05
  }
  legend <- map_legend_html(MAP_FIG45_TITLE, list(main, hatch_sec), lines)
  map_cells_map(d, k5, fill, legend, sources, element_id, hatch = TRUE,
                max_zoom = max_zoom)
}

# fig_06 from map_fig06_data(); the legend gives the count of each class.
map_fig06_map <- function(d, k5, element_id, sources,
                          max_zoom = MAP_MAX_ZOOM[[element_id]]) {
  n <- as.integer(d$n$classes[GISTAR_CLASSES])
  main <- list(heading = MAP_FIG06_HEADING,
               symbols = vapply(map_hex6(FIG_GISTAR_COLOURS[GISTAR_CLASSES]),
                                map_svg_square, character(1)),
               labels = paste0(unname(MAP_FIG06_LABELS[GISTAR_CLASSES]), " (",
                               format(n, big.mark = ",", trim = TRUE), ")"))
  legend <- map_legend_html(MAP_FIG06_TITLE, list(main),
                            c(MAP_FIG06_NO_TIGER, MAP_FIG06_CAVEAT))
  map_cells_map(d, k5, d$cells$fill_06, legend, sources, element_id,
                hatch = FALSE, max_zoom = max_zoom)
}

# ---- fig_04-fig_06: made-up inputs for the hand-made cases ------------------------------
# 12 model cells (ix 385-388, iy 105-107: 77.0-77.8 E, 21.0-21.6 N) with
# made-up classes, values and flags (2 hatched) and made-up Gi* classes,
# two square reserves and one with no polygon, one state, two DOI files.
# Made-up values only. Returns a list: pred, hot, res, states, k5,
# doi_tiger, doi_mammals.
map_cells_test_inputs <- function() {
  g <- expand.grid(ix = 385:388, iy = 105:107)
  id <- g$iy * SDM_ID_BASE + g$ix
  cls <- c(1, 2, 3, 4, 5, 1, 2, 3, 4, 5, 5, 1)
  val <- c(0.004, 0.15, 0.3, 0.5, 0.95, 0.001, 0.2, 0.35, 0.6, 1, 0.75, 0.0499)
  oor <- c(FALSE, FALSE, TRUE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE,
           FALSE, TRUE, FALSE)
  pred <- data.frame(id = as.character(id), value = as.character(val),
                     rank = as.character(seq_along(id)),
                     class = as.character(cls),
                     out_of_range = ifelse(oor, "TRUE", "FALSE"),
                     stringsAsFactors = FALSE)
  hot <- data.frame(id = as.character(id), value = "1.5",
                    class = rep(GISTAR_CLASSES, 3), stringsAsFactors = FALSE)
  sq <- function(x0, y0, s) {
    sf::st_polygon(list(rbind(c(x0, y0), c(x0 + s, y0), c(x0 + s, y0 + s),
                              c(x0, y0 + s), c(x0, y0))))
  }
  res <- sf::st_sf(unit_id = c(1, 2, 3), unit_name = c("A", "B", "C"),
                   state = c("S1", "S1", "S2"),
                   geometry_present = c(TRUE, TRUE, FALSE),
                   geometry = sf::st_sfc(sq(77.05, 21.05, 0.2),
                                         sq(77.45, 21.3, 0.2),
                                         sf::st_polygon(), crs = CRS_WGS84))
  states <- sf::st_sf(name = "S", geometry = sf::st_sfc(sq(76.9, 20.9, 1.1),
                                                        crs = CRS_WGS84))
  list(pred = pred, hot = hot,
       res = sf::st_transform(res, CRS_ANALYSIS),
       states = sf::st_transform(states, CRS_ANALYSIS),
       k5 = list(STATE_LINE = "#d4cfc4", INK = "#1e1e1e"),
       doi_tiger = c("DOI: 10.0000/test.tiger", "Key: 1"),
       doi_mammals = c("DOI: 10.0000/test.mammals", "Key: 2"))
}

# The three maps of the made-up inputs. Returns a list: d45, d06, mp
# (named by the stems), stems.
map_cells_test_maps <- function(x) {
  d45 <- map_fig45_data(x$pred, x$res, x$states)
  d06 <- map_fig06_data(x$hot, x$res, x$states)
  s45 <- sprintf(MAP_FIG45_SOURCES, map_doi(x$doi_tiger), map_doi(x$doi_mammals))
  s06 <- sprintf(MAP_FIG06_SOURCES, map_doi(x$doi_mammals))
  stems <- c("fig_04_suitability_classes", "fig_05_suitability_value",
             "fig_06_effort_gistar")
  mp <- list(map_fig45_map(d45, x$k5, stems[1], s45, max_zoom = 9L),
             map_fig45_map(d45, x$k5, stems[2], s45, max_zoom = 9L),
             map_fig06_map(d06, x$k5, stems[3], s06, max_zoom = 9L))
  names(mp) <- stems
  list(d45 = d45, d06 = d06, mp = mp, stems = stems,
       sources = c(s45, s45, s06))
}

# ---- The hand-made case of STEP 20.2 ---------------------------------------------------
# Made-up values and layers only, in a temporary folder. Returns a data
# frame: check, pass.
map_self_test_cells <- function() {
  tmp <- tempfile("map456test_"); dir.create(tmp)
  on.exit(unlink(tmp, recursive = TRUE))
  x <- map_cells_test_inputs()
  idx <- map_cell_index(105L * SDM_ID_BASE + 385L)
  co <- sf::st_coordinates(map_cell_polys(idx$ix, idx$iy))
  hl <- map_hatch_lines(idx$ix, idx$iy)
  hc <- sf::st_coordinates(hl)
  vt <- map_value_text(c(0.004, 0.006, 0.734, 1, NA))
  pal <- map_hex6(viridisLite::viridis(SDM_PUB_N_CLASSES,
                                       option = FIG_STAGE3_PALETTE))
  tm <- map_cells_test_maps(x)
  d45 <- tm$d45; d06 <- tm$d06; mp <- tm$mp
  k1 <- lapply(mp, function(z) map_check_leaflet(z$widget, z$keys, z$bounds,
                                                 z$methods, z$texts))
  # A midpoint of a hatched cell that is allowed only in the pane of the
  # cells (kp1).
  kb <- mp[[1]]$keys
  mid <- setdiff(kb$tn_hatch, kb$tn_cells)
  kb$tn_cells <- c(kb$tn_cells, mid)
  kb$tn_hatch <- setdiff(kb$tn_hatch, mid)
  k1_bad <- map_check_leaflet(mp[[1]]$widget, kb, mp[[1]]$bounds,
                              mp[[1]]$methods, mp[[1]]$texts)
  leg <- vapply(mp, function(z) z$legend, character(1))
  esc <- htmltools::htmlEscape
  has <- function(s, z) grepl(esc(z), s, fixed = TRUE)
  saved <- vapply(names(mp), function(s) {
    map_save_widget(mp[[s]]$widget, file.path(tmp, paste0(s, ".html")), "t")$status
  }, character(1))
  ar <- map_cell_area_range(c(105L, 107L))
  ar_want <- round(range(fig_quad_area_km2(c(105, 107) * SDM_GRAIN_DEG,
                                           c(106, 108) * SDM_GRAIN_DEG,
                                           SDM_GRAIN_DEG)))
  chk <- list(
    "cells: the 4 corners of a cell from its id (multiples of 0.2 degrees) and the first point again (Sf1)" =
      nrow(co) == 5L && setequal(round(co[, "X"], 9), c(77, 77.2)) &&
      setequal(round(co[, "Y"], 9), c(21, 21.2)) && all(co[1, 1:2] == co[5, 1:2]),
    "hatch: 3 lines in a cell at 45 degrees, each end a corner or the midpoint of an edge (ht1)" =
      length(hl) == 3L &&
      all(abs(hc[, 1:2] * 10 - round(hc[, 1:2] * 10)) < 1e-6) &&
      all(vapply(hl, function(l) {
        m <- unclass(l); abs((m[2, 2] - m[1, 2]) - (m[2, 1] - m[1, 1])) < 1e-9
      }, logical(1))),
    "value text: 2 decimals; < 0.01 below 0.005; NA (rd1)" =
      identical(vt, c("< 0.01", "0.01", "0.73", "1.00", "NA")),
    "colours: the class colours and the ends of the value scale are the palette of the PNG files (cc1)" =
      identical(unname(map_class_colours()), pal) &&
      identical(map_value_colours(c(0, 1)), pal[c(1, SDM_PUB_N_CLASSES)]),
    "layers: 12 cells, 2 hatched with 6 hatch lines; the Gi* classes; 2 reserves (one has no polygon)" =
      d45$n$cells == 12L && d45$n$oor == 2L && length(d45$hatch_lines) == 6L &&
      all(as.integer(d06$n$classes) == 3L) && nrow(d45$res) == 2L,
    "hover: the class, the value, the label and the hatch line of a hatched cell; no cell id (hf1)" =
      all(grepl(paste0(MAP_FIG45_HOVER[["hatch"]], ": "), d45$cells$tip) == d45$cells$oor) &&
      all(grepl(esc(SDM_PUB_VALUE_LABEL), d45$cells$tip, fixed = TRUE)) &&
      grepl("&lt; 0.01", d45$cells$tip[d45$cells$value == 0.004], fixed = TRUE) &&
      !any(vapply(as.character(d45$cells$id), function(i) {
        any(grepl(i, c(d45$cells$tip, d06$cells$tip), fixed = TRUE))
      }, logical(1))),
    "K1 (i): each of the three maps of made-up layers passes (each check)" =
      all(vapply(k1, function(z) all(vapply(z, isTRUE, logical(1))), logical(1))),
    "K1 (i), kp1: a hatch point that is allowed only in the pane of the cells is found" =
      !isTRUE(k1_bad[[2]]),
    "legend: the title, the lines, each class with its count, the hatch with its count, the ticks of the bar; no address (lg2, tx1, ec1)" =
      has(leg[1], MAP_FIG45_TITLE) && has(leg[1], MAP_LABEL_SUITABILITY) &&
      has(leg[1], MAP_FIG45_T1) && has(leg[1], MAP_FIG45_CAVEAT) &&
      all(vapply(fig_class_labels(SDM_PUB_N_CLASSES), function(z) has(leg[1], z),
                 logical(1))) &&
      has(leg[1], map_hatch_legend_label(2L)) && has(leg[2], map_hatch_legend_label(2L)) &&
      has(leg[2], SDM_PUB_VALUE_LABEL) && grepl(">0.25</text>", leg[2], fixed = TRUE) &&
      has(leg[3], MAP_FIG06_TITLE) && has(leg[3], MAP_FIG06_NO_TIGER) &&
      has(leg[3], MAP_FIG06_CAVEAT) &&
      all(vapply(paste0(MAP_FIG06_LABELS, " (3)"), function(z) has(leg[3], z),
                 logical(1))) &&
      !any(grepl("(src|href)\\s*=|url\\(", leg)),
    "area: the range of the cells (km2, WGS 84) as the PNG code (ca1)" =
      identical(ar, ar_want) && ar[1] > 400 && ar[2] < 500,
    "save: each map of made-up layers is written" = all(saved == "written")
  )
  data.frame(check = names(chk),
             pass = vapply(chk, function(v) isTRUE(v), logical(1)),
             stringsAsFactors = FALSE, row.names = NULL)
}

# ---- STEP 20.4: the second path for fig_04-fig_06 ---------------------------------------
# The expected cells, colours, hover fields, hatch and allowed points, from
# the inputs read again (own code: not map_cell_polys(), map_hatch_lines()
# or map_value_colours(); the colours of fig_05 by ggplot2 itself).
#   fig     : "fig_04", "fig_05" or "fig_06"
#   tab     : the prediction layer (fig_04, fig_05) or the Gi* layer, as text
#   res, states : the reserve layer and the state layer, as read
#   sources : the sources line, from the DOI files read again
map_qa_cells_expect <- function(fig, tab, res, states, sources,
                                digits = MAP_DIGITS) {
  deg <- SDM_GRAIN_DEG
  key <- function(x, y) sprintf("%.*f,%.*f", digits, round(x, digits), digits,
                                round(y, digits))
  id <- as.integer(tab$id)
  iy <- floor(id / SDM_ID_BASE); ix <- id - iy * SDM_ID_BASE
  ll <- key(ix * deg, iy * deg)
  corners <- function(i) c(key(ix[i] * deg, iy[i] * deg),
                           key((ix[i] + 1) * deg, iy[i] * deg),
                           key((ix[i] + 1) * deg, (iy[i] + 1) * deg),
                           key(ix[i] * deg, (iy[i] + 1) * deg))
  all_c <- unique(c(key(ix * deg, iy * deg), key((ix + 1) * deg, iy * deg),
                    key((ix + 1) * deg, (iy + 1) * deg),
                    key(ix * deg, (iy + 1) * deg)))
  has <- toupper(as.character(res$geometry_present)) == "TRUE" &
    !sf::st_is_empty(res)
  ro <- order(as.integer(res$unit_id[has]))
  out <- list(fig = fig, id = id, ll = ll, corners = corners,
              sources = sources, n_res = sum(has),
              res_names = res$unit_name[has][ro],
              res_states = res$state[has][ro], n_states = nrow(states))
  allowed <- list(tn_states = map_qa_keys(states, digits),
                  tn_reserves = map_qa_keys(res[has, ], digits),
                  tn_cells = all_c)
  if (fig %in% c("fig_04", "fig_05")) {
    cls <- as.integer(tab$class)
    val <- as.numeric(tab$value)
    oor <- toupper(trimws(tab$out_of_range)) == "TRUE"
    if (fig == "fig_04") {
      pal <- toupper(substr(viridisLite::viridis(SDM_PUB_N_CLASSES,
                                                 option = FIG_STAGE3_PALETTE), 1, 7))
      colour <- pal[cls]
    } else {
      df <- data.frame(x = seq_along(val), y = 0, v = val)
      p <- ggplot2::ggplot(df, ggplot2::aes(x = x, y = y, fill = v)) +
        ggplot2::geom_tile() +
        ggplot2::scale_fill_viridis_c(option = FIG_STAGE3_PALETTE,
                                      limits = c(0, 1))
      b <- ggplot2::ggplot_build(p)$data[[1]]
      colour <- toupper(substr(b$fill[order(b$x)], 1, 7))
    }
    h <- which(oor); s <- deg / 2
    seg <- function(ax, ay, bx, by) {
      a <- key(ax, ay); b <- key(bx, by)
      ifelse(a < b, paste(a, b, sep = "|"), paste(b, a, sep = "|"))
    }
    x0 <- ix[h] * deg; y0 <- iy[h] * deg
    segs <- c(seg(x0, y0, x0 + deg, y0 + deg), seg(x0, y0 + s, x0 + s, y0 + deg),
              seg(x0 + s, y0, x0 + deg, y0 + s))
    mids <- c(key(x0 + s, y0), key(x0 + deg, y0 + s), key(x0 + s, y0 + deg),
              key(x0, y0 + s))
    allowed$tn_hatch <- unique(c(unlist(lapply(h, corners)), mids))
    out <- c(out, list(cls = cls, value = val, oor = oor, colour = colour,
                       hatch_ll = ll[h], segs = segs))
  } else {
    cls <- as.character(tab$class)
    out <- c(out, list(cls = cls,
                       colour = toupper(unname(FIG_GISTAR_COLOURS[cls])),
                       counts = vapply(GISTAR_CLASSES, function(k) sum(cls == k),
                                       integer(1))))
  }
  out$allowed <- allowed
  out
}

# The checks of a saved file of fig_04, fig_05 or fig_06 that are its own.
#   rd : map_qa_read() of the file
#   ex : map_qa_cells_expect()
#   k5 : the constants of scripts/05 (INK, STATE_LINE)
# Returns a data frame: group, check, value, pass.
map_qa_cells <- function(rd, ex, k5) {
  out <- list()
  add <- function(group, check, value, pass) {
    out[[length(out) + 1L]] <<- data.frame(
      group = group, check = check, value = as.character(value),
      pass = isTRUE(pass), stringsAsFactors = FALSE)
  }
  fig <- ex$fig
  sdm <- fig %in% c("fig_04", "fig_05")
  j <- rd$json[[1]]
  calls <- j$x$calls
  meth <- vapply(calls, function(cl) as.character(cl$method), character(1))
  pane_of <- function(cl) {
    for (a in cl$args) if (is.list(a) && !is.null(a[["pane"]])) return(as.character(a[["pane"]])[1])
    NA_character_
  }
  pn <- vapply(calls, pane_of, character(1))
  get <- function(m, p) calls[which(meth == m & pn %in% p)]
  chr <- function(x) as.character(unlist(x))
  num <- function(x) as.numeric(unlist(x))
  hexu <- function(x) toupper(chr(x))
  key <- function(p) sprintf("%.*f,%.*f", MAP_DIGITS, p[, 1], MAP_DIGITS, p[, 2])
  # The panes (pn1).
  cp <- calls[meth == "createMapPane"]
  pane_tab <- stats::setNames(vapply(cp, function(cl) num(cl$args[[2]])[1], numeric(1)),
                              vapply(cp, function(cl) chr(cl$args[[1]])[1], character(1)))
  want_p <- c("tn_cells", "tn_states", "tn_reserves", if (sdm) "tn_hatch")
  add("layers", "the panes of the map, each with its zIndex of MAP_PANES (pn1)",
      paste(length(pane_tab), "panes"),
      setequal(names(pane_tab), want_p) && !anyDuplicated(names(pane_tab)) &&
        all(pane_tab[want_p] == MAP_PANES[want_p]))
  n_np <- sum(is.na(pn) & meth %in% c("addPolygons", "addPolylines"))
  add("layers", "each call with a point is in a pane (kp1)",
      paste(n_np, "calls with no pane"), n_np == 0)
  # The state lines and the reserve outlines (B1; oh1; tx1 and sr1).
  st <- get("addPolygons", "tn_states")
  add("layers", "the state lines: one layer, no fill, no hover, one feature for each state, the sources in the attribution (tx1, sr1)",
      paste(length(st), "layer(s)"),
      length(st) == 1L && length(st[[1]]$args[[1]]) == ex$n_states &&
        isFALSE(st[[1]]$args[[4]]$fill) &&
        isFALSE(st[[1]]$args[[4]]$interactive) &&
        identical(chr(st[[1]]$args[[4]]$attribution), ex$sources))
  rs <- get("addPolygons", "tn_reserves")
  rtip <- if (length(rs) == 1L) chr(rs[[1]]$args[[7]]) else character(0)
  r_ok <- length(rs) == 1L && length(rtip) == ex$n_res &&
    isFALSE(rs[[1]]$args[[4]]$fill) &&
    identical(unique(hexu(rs[[1]]$args[[4]]$color)), toupper(k5$INK)) &&
    all(vapply(seq_along(rtip), function(i) {
      v <- map_qa_tip_fields(rtip[i])
      identical(unname(v[".name"]), ex$res_names[i]) &&
        identical(unname(v["state"]), ex$res_states[i])
    }, logical(1)))
  add("layers", "the reserve outlines: one layer, no fill (the hover on the line only), the INK line, one feature for each reserve with a polygon, with its name and state (oh1)",
      paste(length(rtip), "of", ex$n_res, "reserves"), r_ok)
  # The model cells (S3 with Sf1, G2; co1).
  cc <- get("addPolygons", "tn_cells")
  one <- length(cc) == 1L
  feats <- if (one) cc[[1]]$args[[1]] else list()
  n_f <- length(feats)
  cell_key <- character(n_f); corner_ok <- logical(n_f)
  for (i in seq_len(n_f)) {
    p <- map_qa_points(feats[[i]])$pts
    if (nrow(p) == 0) next
    lo <- key(cbind(min(p[, 1]), min(p[, 2])))
    cell_key[i] <- lo
    k <- match(lo, ex$ll)
    corner_ok[i] <- nrow(p) == 5L && !is.na(k) &&
      setequal(key(p), ex$corners(k)) && all(p[1, ] == p[5, ])
  }
  kc <- match(cell_key, ex$ll)
  set_ok <- one && n_f == length(ex$id) && !anyNA(kc) && !anyDuplicated(kc)
  add("cells", "one polygon for each model cell, with the 4 corners of its cell (multiples of 0.2 degrees) and no other point (Sf1)",
      paste(n_f, "polygons;", length(ex$id), "model cells;", sum(!corner_ok),
            "not the corners"),
      set_ok && all(corner_ok))
  lid <- if (one) cc[[1]]$args[[2]] else NULL
  txt <- map_qa_strings(j)
  tok <- unlist(regmatches(txt, gregexpr("[0-9]{6,}", txt)))
  n_id_txt <- sum(suppressWarnings(as.numeric(tok)) %in% ex$id)
  add("cells", "no cell id in the file: no layer id of a cell, and no text with a cell id (Decision 29 point 5)",
      paste(length(unlist(lid)), "layer ids;", n_id_txt, "texts"),
      length(unlist(lid)) == 0 && n_id_txt == 0)
  opt <- if (one) cc[[1]]$args[[4]] else list()
  fc <- hexu(opt$fillColor); lc <- hexu(opt$color)
  col_bad <- if (!set_ok || length(fc) != n_f) NA else
    sum(fc != ex$colour[kc] | (length(lc) == n_f & lc != ex$colour[kc]))
  add("cells", paste0("the colour of each cell is the colour of its ",
                      if (fig == "fig_05") "value on the continuous scale of the PNG file (ggplot2)"
                      else "class in the PNG file", "; the fill opacity is MAP_CELL_OPACITY (cc1, co1; 2026-12-05)"),
      paste(col_bad, "not the colour"),
      identical(col_bad, 0L) &&
        isTRUE(all.equal(unique(num(opt$fillOpacity)), MAP_CELL_OPACITY)))
  ctip <- if (one) chr(cc[[1]]$args[[7]]) else character(0)
  cpop <- if (one) chr(cc[[1]]$args[[5]]) else character(0)
  f <- MAP_FIG45_HOVER
  tip_bad <- if (!set_ok || length(ctip) != n_f || !identical(ctip, cpop)) NA else {
    lab <- fig_class_labels(SDM_PUB_N_CLASSES)
    sum(!vapply(seq_len(n_f), function(i) {
      v <- map_qa_tip_fields(ctip[i])
      k <- kc[i]
      if (!identical(unname(v[".name"]), MAP_CELL_TITLE)) return(FALSE)
      if (!sdm) {
        return(identical(names(v), c(".name", MAP_FIG06_HOVER)) &&
                 identical(unname(v[MAP_FIG06_HOVER]),
                           unname(MAP_FIG06_LABELS[ex$cls[k]])))
      }
      want_n <- c(".name", f[["class"]], f[["value"]], f[["note"]],
                  if (ex$oor[k]) f[["hatch"]])
      vt <- unname(v[f[["value"]]])
      val_ok <- if (ex$value[k] < 0.005) identical(vt, "< 0.01") else
        grepl("^[0-9]+\\.[0-9]{2}$", vt) &&
        abs(as.numeric(vt) - ex$value[k]) <= 0.005 + 1e-9
      identical(names(v), want_n) &&
        identical(unname(v[f[["class"]]]), unname(lab[as.character(ex$cls[k])])) &&
        val_ok && identical(unname(v[f[["note"]]]), SDM_PUB_VALUE_LABEL) &&
        (!ex$oor[k] || identical(unname(v[f[["hatch"]]]), MAP_HATCH_LABEL))
    }, logical(1)))
  }
  add("cells", if (sdm) "the hover text of each cell: the class, the value to 2 decimals, the label of Decision 25 point 6, and the line of the hatch for a hatched cell only (hf1, rd1, tx1)"
      else "the hover text of each cell: its Gi* class (hf1; no value, no p-value, no count)",
      paste(tip_bad, "not as the source"), identical(tip_bad, 0L))
  # The hatch (H3, ht1): the heavy outline and the lines, no hover.
  if (sdm) {
    ho <- get("addPolygons", "tn_hatch")
    hk <- if (length(ho) == 1L) vapply(ho[[1]]$args[[1]], function(fe) {
      p <- map_qa_points(fe)$pts
      if (nrow(p) == 5L) key(cbind(min(p[, 1]), min(p[, 2]))) else NA_character_
    }, character(1)) else character(0)
    ho_ok <- length(ho) == 1L && setequal(hk, ex$hatch_ll) &&
      length(hk) == length(ex$hatch_ll) &&
      isFALSE(ho[[1]]$args[[4]]$fill) && isFALSE(ho[[1]]$args[[4]]$interactive)
    hl <- get("addPolylines", "tn_hatch")
    lines_of <- function(cl) vapply(cl$args[[1]], function(fe) {
      p <- map_qa_points(fe)$pts
      if (nrow(p) != 2L) return(NA_character_)
      a <- key(p[1, , drop = FALSE]); b <- key(p[2, , drop = FALSE])
      if (a < b) paste(a, b, sep = "|") else paste(b, a, sep = "|")
    }, character(1))
    hl_ok <- length(hl) == 2L && all(vapply(hl, function(cl) {
      s <- lines_of(cl)
      !anyNA(s) && length(s) == length(ex$segs) && setequal(s, ex$segs) &&
        isFALSE(cl$args[[4]]$interactive)
    }, logical(1))) &&
      identical(vapply(hl, function(cl) toupper(chr(cl$args[[4]]$color))[1], ""),
                toupper(c(MAP_HATCH_HALO, k5$INK)))
    add("hatch", "the hatched cells: one heavy outline for each cell outside the training range, and 3 hatch lines (white below the ink) in each, with their ends on the corners and the midpoints of the edges; no hover (H3, ht1)",
        paste(length(hk), "outlines;", length(ex$hatch_ll), "cells outside the range"),
        ho_ok && hl_ok)
  }
  # The legend (lg2; tx1, T1, ec1).
  lg <- calls[meth == "addControl"]
  lh <- if (length(lg) == 1L) chr(lg[[1]]$args[[1]]) else ""
  e <- function(z) grepl(htmltools::htmlEscape(z), lh, fixed = TRUE)
  if (sdm) {
    want <- c(MAP_FIG45_TITLE, MAP_LABEL_SUITABILITY, MAP_FIG45_T1,
              MAP_FIG45_CAVEAT, MAP_FIG45_HEADINGS[["hatch"]],
              map_hatch_legend_label(length(ex$hatch_ll)),
              if (fig == "fig_04") c(MAP_FIG45_HEADINGS[["fig_04"]],
                                     fig_class_labels(SDM_PUB_N_CLASSES))
              else SDM_PUB_VALUE_LABEL)
    extra <- if (fig == "fig_05") all(vapply(MAP_FIG05_TICKS, function(t) {
      grepl(paste0(">", as.character(t), "</text>"), lh, fixed = TRUE)
    }, logical(1))) else TRUE
  } else {
    want <- c(MAP_FIG06_TITLE, MAP_FIG06_HEADING, MAP_FIG06_NO_TIGER,
              MAP_FIG06_CAVEAT,
              paste0(MAP_FIG06_LABELS[GISTAR_CLASSES], " (",
                     format(ex$counts[GISTAR_CLASSES], big.mark = ",", trim = TRUE),
                     ")"))
    extra <- TRUE
  }
  add("layers", if (sdm) "the legend: one control with the title, the label, the line of the obscured presences, the effort caveat, the classes or the colour bar, and the hatch with its count; no address (lg2, tx1, T1, ec1)"
      else "the legend: one control with the title, the line that no tiger record is used, the effort caveat, and each class with its count; no address (lg2, tx1, ec1)",
      paste(length(want), "texts"),
      length(lg) == 1L && all(vapply(want, e, logical(1))) && extra &&
        !grepl("(src|href)\\s*=|url\\(", lh))
  do.call(rbind, out)
}

# The hand-made case of STEP 20.4: the three maps of the made-up inputs,
# saved, then planted errors in their JSON. Returns a data frame: check,
# pass.
map_qa_self_test_cells <- function() {
  tmp <- tempfile("map456qa_"); dir.create(tmp)
  on.exit(unlink(tmp, recursive = TRUE))
  x <- map_cells_test_inputs()
  tm <- map_cells_test_maps(x)
  figs <- c("fig_04", "fig_05", "fig_06")
  f <- file.path(tmp, paste0(tm$stems, ".html"))
  for (i in 1:3) map_save_widget(tm$mp[[i]]$widget, f[i], "t")
  ex <- lapply(1:3, function(i) {
    map_qa_cells_expect(figs[i], if (i < 3) x$pred else x$hot, x$res,
                        x$states, tm$sources[i])
  })
  run <- function(path, i) {
    rd <- map_qa_read(path)
    q <- rbind(map_qa_leaflet(rd, tm$stems[i], ex[[i]]$allowed,
                              MAP_QA_METHODS[[tm$stems[i]]], max_zoom = 9L),
               map_qa_cells(rd, ex[[i]], x$k5))
    stats::setNames(q$pass, paste(q$group, q$check))
  }
  re <- '(?s)(<script type="application/json" data-for="[^"]*">)(.*?)(</script>)'
  plant <- function(i, fun, name) {
    html <- readChar(f[i], file.size(f[i]), useBytes = TRUE)
    js <- sub(re, "\\2", regmatches(html, regexpr(re, html, perl = TRUE)), perl = TRUE)
    o <- jsonlite::fromJSON(js, simplifyVector = FALSE)
    o <- fun(o)
    new <- jsonlite::toJSON(o, auto_unbox = TRUE, digits = NA, null = "null")
    p <- file.path(tmp, name)
    h2 <- sub(re, paste0("\\1", gsub("\\\\", "\\\\\\\\", new), "\\3"), html, perl = TRUE)
    writeChar(h2, p, eos = NULL, useBytes = TRUE)
    p
  }
  ci <- function(o, m, pane) {
    which(vapply(o$x$calls, function(cl) {
      identical(cl$method, m) && any(vapply(cl$args, function(a)
        is.list(a) && identical(a[["pane"]], pane), logical(1)))
    }, logical(1)))[1]
  }
  g <- function(r, pat) r[grepl(pat, names(r), fixed = TRUE)]
  ok <- lapply(1:3, function(i) run(f[i], i))
  # 1. A cell moved by one cell to the east (its corners are corners of
  #    other cells, so only the check of the cells finds it).
  r_move <- run(plant(1, function(o) {
    i <- ci(o, "addPolygons", "tn_cells")
    ring <- o$x$calls[[i]]$args[[1]][[1]][[1]][[1]]
    ring$lng <- lapply(ring$lng, function(v) v + 0.2)
    o$x$calls[[i]]$args[[1]][[1]][[1]][[1]] <- ring
    o }, "p1.html"), 1)
  # 2. fig_04: a cell with the colour of another class.
  r_col4 <- run(plant(1, function(o) {
    i <- ci(o, "addPolygons", "tn_cells")
    fc <- o$x$calls[[i]]$args[[4]]$fillColor
    fc[[1]] <- fc[[5]]
    o$x$calls[[i]]$args[[4]]$fillColor <- fc
    o }, "p2.html"), 1)
  # 3. fig_05: a colour that is not the colour of the value.
  r_col5 <- run(plant(2, function(o) {
    i <- ci(o, "addPolygons", "tn_cells")
    o$x$calls[[i]]$args[[4]]$fillColor[[2]] <- "#000000"
    o }, "p3.html"), 2)
  # 4. fig_05: a value in a hover text off by 0.05 (label and popup).
  r_tip <- run(plant(2, function(o) {
    i <- ci(o, "addPolygons", "tn_cells")
    for (a in c(5, 7)) {
      o$x$calls[[i]]$args[[a]][[2]] <- sub("model output: 0.15",
                                           "model output: 0.20",
                                           o$x$calls[[i]]$args[[a]][[2]], fixed = TRUE)
    }
    o }, "p4.html"), 2)
  # 5. fig_04: a hatch line removed from the ink layer.
  r_hat <- run(plant(1, function(o) {
    i <- which(vapply(o$x$calls, function(cl) identical(cl$method, "addPolylines"),
                      logical(1)))[2]
    o$x$calls[[i]]$args[[1]] <- o$x$calls[[i]]$args[[1]][-1]
    o }, "p5.html"), 1)
  # 6. fig_06: a cell id in a hover text, and a layer id of each cell.
  r_id <- run(plant(3, function(o) {
    i <- ci(o, "addPolygons", "tn_cells")
    o$x$calls[[i]]$args[[7]][[1]] <- paste0(o$x$calls[[i]]$args[[7]][[1]],
                                            "<br>cell: ", x$pred$id[1])
    o }, "p6.html"), 3)
  r_lid <- run(plant(3, function(o) {
    i <- ci(o, "addPolygons", "tn_cells")
    o$x$calls[[i]]$args[[2]] <- as.list(paste0("c", seq_len(12)))
    o }, "p7.html"), 3)
  # 7. fig_06: a count of a class in the legend that is not the count.
  r_leg <- run(plant(3, function(o) {
    i <- which(vapply(o$x$calls, function(cl) identical(cl$method, "addControl"),
                      logical(1)))
    o$x$calls[[i]]$args[[1]] <- sub("Hot (3)", "Hot (4)", o$x$calls[[i]]$args[[1]],
                                    fixed = TRUE)
    o }, "p8.html"), 3)
  others_ok <- function(r, pat) all(r[!grepl(pat, names(r), fixed = TRUE)])
  chk <- list(
    "read and check: each of the three maps of made-up layers passes each check" =
      all(vapply(ok, function(r) length(r) >= 15 && all(r), logical(1))),
    "a cell moved to the place of another cell is found (only by the check of the cells)" =
      !all(g(r_move, "one polygon for each model cell")) &&
      all(g(r_move, "allowed kind")),
    "fig_04: a cell with the colour of another class is found" =
      !all(g(r_col4, "the colour of each cell")) &&
      others_ok(r_col4, "the colour of each cell"),
    "fig_05: a colour that is not the colour of the value is found" =
      !all(g(r_col5, "the colour of each cell")),
    "fig_05: a value in a hover text that is not the value is found" =
      !all(g(r_tip, "the hover text of each cell")) &&
      others_ok(r_tip, "the hover text of each cell"),
    "fig_04: a hatch line that is not in the file is found" =
      !all(g(r_hat, "the hatched cells")),
    "fig_06: a cell id in a text, and a layer id of each cell, are found" =
      !all(g(r_id, "no cell id")) && !all(g(r_lid, "no cell id")),
    "fig_06: a count of a class in the legend that is not the count is found" =
      !all(g(r_leg, "the legend"))
  )
  data.frame(check = names(chk),
             pass = vapply(chk, function(v) isTRUE(v), logical(1)),
             stringsAsFactors = FALSE, row.names = NULL)
}

# =============================================================================
# Task 20.4 (2026-11-29): STEP 20.3 — the maps of fig_07 and fig_08
# (Decision 29 points 3, 7, 8, 9 and 10: P4 with P4a, C2, Q2, H3, T2; the
# process choices of tasks 19.2, 20.1 and 20.3; nz1 of task 20.4), and the
# second path of their QA (STEP 20.4).
#   map_yes_no()            TRUE/FALSE as "yes"/"no" in a hover text
#   map_fig78_compare()     the main rows of tbl_19_sdmres_compare.csv
#   map_fig78_stage2()      the 97 Stage-2 baseline paths with their hover
#   map_fig08_sdm()         the 94 phase-1 paths of main (the guard of Q2)
#   map_no_current_count()  nz1: the count in the row of tbl_19_sdmres_qa
#   map_fig07_data(), map_fig08_data()   the layers of the maps
#   map_svg_cased_line()    the symbol of a line on a casing (lg2)
#   map_fig78_map()         the leaflet widget of fig_07 or fig_08
#   map_fig78_test_inputs(), map_self_test_fig78()   the hand-made case
#   map_qa_fig78_expect(), map_qa_fig78()   the checks of the saved files
#   map_qa_self_test_fig78()                the hand-made case of STEP 20.4
# SENSITIVE DATA: fig_07 holds the 0.2 degree model cells (tier T1) with
# the class of the current by rank (no value); both maps hold the Stage-2
# paths as built (each vertex a centre of a 1 km cell; P4a) and fig_08 the
# paths of main through the centres of the 0.2 degree cells (Q2). Each path
# is labelled "modelled, not observed". No cell id, current value or
# record count is in a file.
# =============================================================================

map_yes_no <- function(x) ifelse(map_bool(x), "yes", "no")

# The rows of tbl_19_sdmres_compare.csv (text) for the main surface against
# the Stage-2 baseline, in the order of pair_id, with the shown values (d1
# of task 18.4; TRUE/FALSE as yes/no) and the pair as "from – to".
map_fig78_compare <- function(t19c, surface = MAP_FIG78_COMPARE_SURFACE) {
  cm <- t19c[t19c$surface == surface, , drop = FALSE]
  cm <- cm[order(as.integer(cm$pair_id)), ]
  if (nrow(cm) == 0 || anyDuplicated(cm$pair_id)) {
    stop("map_fig78_compare(): tbl_19_sdmres_compare.csv needs one row for ",
         "each pair of the surface ", surface, ".", call. = FALSE)
  }
  fmt <- site_fmt_values
  data.frame(
    pair_id = as.integer(cm$pair_id),
    pair = paste(cm$from_name, "\u2013", cm$to_name),
    compared_flag = map_bool(cm$compared),
    compared = map_yes_no(cm$compared),
    top_current_share = fmt(cm$top_current_share),
    route_overlap = fmt(cm$route_overlap),
    material_route = map_yes_no(cm$material_route),
    material_rank = map_yes_no(cm$material_rank),
    material_pair = map_yes_no(cm$material_pair),
    path_length_ratio = fmt(cm$path_length_ratio),
    note = MAP_LABEL_MODELLED, stringsAsFactors = FALSE)
}

# The Stage-2 baseline paths (path_status "path"), each with its row of
# the comparison: the lines as built in lng/lat and rounded (P4a, rd1), and
# the hover texts of fig_07 and fig_08 (hf1). Returns an sf: pair_id,
# tip07, tip08, geometry.
map_fig78_stage2 <- function(s2, cm, digits = MAP_DIGITS) {
  s2 <- s2[s2$path_status == "path", ]
  s2 <- s2[order(as.integer(s2$pair_id)), ]
  k <- match(as.integer(s2$pair_id), cm$pair_id)
  if (nrow(s2) == 0 || anyNA(k) || nrow(s2) != nrow(cm) ||
      any(sf::st_is_empty(s2))) {
    stop("map_fig78_stage2(): each Stage-2 path needs its row of ",
         "tbl_19_sdmres_compare.csv, and each row its path.", call. = FALSE)
  }
  g <- map_round_sfc(sf::st_transform(sf::st_geometry(s2), CRS_WGS84), digits)
  sf::st_sf(pair_id = cm$pair_id[k],
            tip07 = map_hover_html(cm[k, ], "pair", MAP_FIG07_HOVER_S2),
            tip08 = map_hover_html(cm[k, ], "pair", MAP_FIG08_HOVER_S2),
            geometry = g)
}

# The phase-1 paths of main (status "path"): the pairs that are compared
# in tbl_19_sdmres_compare.csv. Q2: each vertex back in lng/lat must be a
# cell centre ((i + 0.5) x deg) to MAP_FIG08_CENTRE_TOL_DEG, or the
# function stops. Returns an sf: pair_id, tip, geometry (rounded).
map_fig08_sdm <- function(sdm, cm, deg = SDM_GRAIN_DEG, digits = MAP_DIGITS,
                          tol = MAP_FIG08_CENTRE_TOL_DEG) {
  sdm <- sdm[sdm$status == "path", ]
  sdm <- sdm[order(as.integer(sdm$pair_id)), ]
  want <- cm$pair_id[cm$compared_flag]
  if (!identical(as.integer(sdm$pair_id), as.integer(want)) ||
      any(sf::st_is_empty(sdm))) {
    stop("map_fig08_sdm(): the paths of main must be the compared pairs of ",
         "tbl_19_sdmres_compare.csv, none empty (R3).", call. = FALSE)
  }
  g <- sf::st_transform(sf::st_geometry(sdm), CRS_WGS84)
  xy <- sf::st_coordinates(g)[, 1:2, drop = FALSE]
  off <- max(abs(xy / deg - 0.5 - round(xy / deg - 0.5)) * deg)
  if (!is.finite(off) || off > tol) {
    stop("map_fig08_sdm(): a vertex of a path of main is ",
         signif(off, 3), " degrees from a cell centre (Q2).", call. = FALSE)
  }
  k <- match(as.integer(sdm$pair_id), cm$pair_id)
  sf::st_sf(pair_id = cm$pair_id[k],
            tip = map_hover_html(cm[k, ], "pair", MAP_FIG08_HOVER_SDM),
            geometry = map_round_sfc(g, digits))
}

# nz1 of task 20.4: the count of the cells with no current, from the text
# "<n> cells" of the row MAP_FIG07_NO_CURRENT_ROW of tbl_19_sdmres_qa.csv.
map_no_current_count <- function(t19q, check = MAP_FIG07_NO_CURRENT_ROW) {
  v <- t19q$value[t19q$check == check]
  m <- regmatches(v, regexpr("^[0-9,]+(?= cells?\\b)", v, perl = TRUE))
  if (length(v) != 1L || length(m) != 1L) {
    stop("map_no_current_count(): tbl_19_sdmres_qa.csv has no row \"", check,
         "\" with a count of cells.", call. = FALSE)
  }
  as.integer(gsub(",", "", m))
}

# The hatch of the cells outside the training range (H3, ht1): the cells
# (sfc), the lines (sfc) and their keys, from the prediction layer (text).
map_hatch_of_pred <- function(pred, digits = MAP_DIGITS) {
  id <- as.integer(pred$id)
  oor <- map_bool(pred$out_of_range)
  ix <- map_cell_index(sort(id[oor]))
  hc <- map_cell_polys(ix$ix, ix$iy, digits = digits)
  hl <- map_hatch_lines(ix$ix, ix$iy, digits = digits)
  list(ids = sort(id[oor]), cells = hc, lines = hl,
       keys = unique(c(if (length(hc)) map_sfc_keys(hc, digits),
                       if (length(hl)) map_sfc_keys(hl, digits))))
}

# fig_07 (C2): the model cells with the class of the phase-1 current of
# main by rank (FC1: sdm_rank_class(); no value), the hatch, the Stage-2
# paths. cur: the current file (id, current; text); pred: the prediction
# layer (the flag); s2: the Stage-2 layer; cm: map_fig78_compare().
map_fig07_data <- function(cur, pred, s2, cm, res, states, digits = MAP_DIGITS) {
  id <- suppressWarnings(as.integer(cur$id))
  val <- suppressWarnings(as.numeric(cur$current))
  if (anyNA(id) || anyDuplicated(id) || anyNA(val) || any(val < 0) ||
      !setequal(id, as.integer(pred$id))) {
    stop("map_fig07_data(): the current file needs one value of 0 or more ",
         "for each model cell of the prediction layer.", call. = FALSE)
  }
  o <- order(id); id <- id[o]; val <- val[o]
  cls <- sdm_rank_class(val, id, SDMRES_FIG_N_CLASSES)$class
  oor <- map_bool(pred$out_of_range)[match(id, as.integer(pred$id))]
  ix <- map_cell_index(id)
  esc <- htmltools::htmlEscape
  lab <- fig_class_labels(SDMRES_FIG_N_CLASSES)
  tip <- paste0("<b>", esc(MAP_CELL_TITLE), "</b><br>", MAP_FIG07_HOVER_CELL,
                ": ", esc(unname(lab[as.character(cls)])),
                ifelse(oor, paste0("<br>", MAP_FIG45_HOVER[["hatch"]], ": ",
                                   esc(MAP_HATCH_LABEL)), ""))
  pal <- map_fig07_colours()
  cells <- sf::st_sf(id = id, cls = cls, oor = oor, zero = val == 0, tip = tip,
                     fill = unname(pal[as.character(cls)]),
                     geometry = map_cell_polys(ix$ix, ix$iy, digits = digits))
  h <- map_hatch_of_pred(pred, digits)
  p2 <- map_fig78_stage2(s2, cm, digits)
  base <- map_base_layers(res, states, digits)
  keys <- list(tn_states = map_sfc_keys(base$states, digits),
               tn_reserves = map_sfc_keys(base$res, digits),
               tn_cells = map_sfc_keys(cells, digits), tn_hatch = h$keys,
               tn_paths = map_sfc_keys(p2, digits))
  list(cells = cells, hatch_cells = h$cells, hatch_lines = h$lines,
       stage2 = p2, res = base$res, states = base$states, keys = keys,
       n = list(cells = nrow(cells), oor = length(h$ids),
                classes = table(factor(cls, levels = SDMRES_FIG_N_CLASSES:1)),
                zero = sum(val == 0), stage2 = nrow(p2)))
}
# The colours of the classes of fig_07 (PL1 of task 17.5).
map_fig07_colours <- function() {
  stats::setNames(map_hex6(viridisLite::viridis(
    SDMRES_FIG_N_CLASSES, option = SDMRES_FIG07_PALETTE$option,
    begin = SDMRES_FIG07_PALETTE$begin, end = SDMRES_FIG07_PALETTE$end)),
    as.character(seq_len(SDMRES_FIG_N_CLASSES)))
}

# fig_08 (Q2): the paths of main, the Stage-2 paths and the hatch (no cell
# layer: the hatch outline has the hover of the hatch).
map_fig08_data <- function(sdm, pred, s2, cm, res, states, digits = MAP_DIGITS) {
  h <- map_hatch_of_pred(pred, digits)
  esc <- htmltools::htmlEscape
  p8 <- map_fig08_sdm(sdm, cm, digits = digits)
  p2 <- map_fig78_stage2(s2, cm, digits)
  base <- map_base_layers(res, states, digits)
  keys <- list(tn_states = map_sfc_keys(base$states, digits),
               tn_reserves = map_sfc_keys(base$res, digits),
               tn_hatch = h$keys, tn_paths_sdm = map_sfc_keys(p8, digits),
               tn_paths = map_sfc_keys(p2, digits))
  list(hatch_cells = h$cells, hatch_lines = h$lines,
       hatch_tip = paste0("<b>", esc(MAP_CELL_TITLE), "</b><br>",
                          MAP_FIG45_HOVER[["hatch"]], ": ",
                          esc(MAP_HATCH_LABEL)),
       sdm = p8, stage2 = p2, res = base$res, states = base$states,
       keys = keys,
       n = list(oor = length(h$ids), sdm = nrow(p8), stage2 = nrow(p2)))
}

# A line on a casing (the Stage-2 paths of fig_07).
map_svg_cased_line <- function(colour, casing, weight, casing_weight,
                               sz = MAP_LEGEND_SYMBOL_PX) {
  stopifnot(map_hex_ok(c(colour, casing)))
  y <- sz[["height"]] / 2
  ln <- function(col, w) {
    sprintf("<line x1='2' y1='%g' x2='%g' y2='%g' stroke='%s' stroke-width='%g'/>",
            y, sz[["width"]] - 2, y, col, w)
  }
  paste0(map_svg_open(sz), ln(casing, casing_weight), ln(colour, weight),
         "</svg>")
}

# The leaflet widget of fig_07 or fig_08: the panes (pn1), the cells of
# fig_07 (co1), the state lines (the sources in the attribution: tx1, sr1),
# the reserve outlines (oh1), the hatch (H3; in fig_08 the outline has the
# hover of the hatch), the paths in their groups with the check boxes
# (lc2), the legend (lg2), the fit (mt1).
#   k5      : the constants of scripts/05 (STATE_LINE, INK; cc1)
#   sources : the sources line (MAP_FIG45_SOURCES with the two DOIs)
# Returns a list: widget, bounds, texts, keys, methods, legend.
map_fig78_map <- function(d, k5, element_id, sources,
                          max_zoom = MAP_MAX_ZOOM[[element_id]]) {
  f07 <- substr(element_id, 1, 6) == "fig_07"
  if (!substr(element_id, 1, 6) %in% c("fig_07", "fig_08")) {
    stop("map_fig78_map(): the element id must be the stem of fig_07 or ",
         "fig_08.", call. = FALSE)
  }
  html <- function(x) lapply(x, htmltools::HTML)
  lo <- leaflet::labelOptions(textsize = "12px", direction = "auto")
  w <- MAP_FIG78_PATH_WEIGHT
  col_s2 <- if (f07) map_hex6(SDMRES_FIG07_PATH_COL[["line"]]) else
    map_hex6(SDMRES_FIG08_COLOURS[["stage2"]])
  col_sdm <- map_hex6(SDMRES_FIG08_COLOURS[["sdm"]])
  casing <- map_hex6(SDMRES_FIG07_PATH_COL[["casing"]])
  geoms <- list(sf::st_geometry(d$stage2), sf::st_geometry(d$res), d$states,
                d$hatch_cells)
  if (f07) geoms <- c(geoms, list(sf::st_geometry(d$cells))) else
    geoms <- c(geoms, list(sf::st_geometry(d$sdm)))
  bounds <- map_bounds(geoms)
  panes <- if (f07) c("tn_cells", "tn_states", "tn_reserves", "tn_hatch",
                      "tn_paths") else
    c("tn_states", "tn_reserves", "tn_hatch", "tn_paths_sdm", "tn_paths")
  m <- leaflet::leaflet(
    options = leaflet::leafletOptions(minZoom = MAP_MIN_ZOOM, maxZoom = max_zoom,
                                      zoomSnap = MAP_ZOOM_SNAP,
                                      zoomDelta = MAP_ZOOM_DELTA),
    elementId = element_id) |>
    leaflet::addProviderTiles(MAP_BASEMAP)
  for (p in panes) m <- leaflet::addMapPane(m, p, zIndex = MAP_PANES[[p]])
  if (f07) {
    m <- m |>
      leaflet::addPolygons(data = sf::st_geometry(d$cells), fillColor = d$cells$fill,
                           fillOpacity = MAP_CELL_OPACITY, color = d$cells$fill,
                           weight = MAP_CELL_WEIGHT[["line"]],
                           opacity = MAP_CELL_OPACITY,
                           label = html(d$cells$tip), popup = d$cells$tip,
                           labelOptions = lo,
                           highlightOptions = leaflet::highlightOptions(
                             weight = MAP_CELL_WEIGHT[["hover"]], color = k5$INK,
                             opacity = 1, bringToFront = TRUE),
                           options = leaflet::pathOptions(pane = "tn_cells"))
  }
  m <- m |>
    leaflet::addPolygons(data = d$states, fill = FALSE, color = k5$STATE_LINE,
                         weight = MAP_LINE_WEIGHT[["state"]], opacity = 1,
                         options = leaflet::pathOptions(
                           pane = "tn_states", interactive = FALSE,
                           attribution = sources)) |>
    leaflet::addPolygons(data = d$res, fill = FALSE, color = k5$INK,
                         weight = MAP_LINE_WEIGHT[["reserve"]], opacity = 1,
                         label = html(d$res$tip), popup = d$res$tip,
                         labelOptions = lo,
                         highlightOptions = leaflet::highlightOptions(
                           weight = MAP_LINE_WEIGHT[["reserve_hover"]],
                           bringToFront = TRUE),
                         options = leaflet::pathOptions(pane = "tn_reserves"))
  if (length(d$hatch_cells) > 0) {
    no_hover <- leaflet::pathOptions(pane = "tn_hatch", interactive = FALSE)
    m <- if (f07) {
      leaflet::addPolygons(m, data = d$hatch_cells, fill = FALSE,
                           color = k5$INK, weight = MAP_HATCH_WEIGHT[["outline"]],
                           opacity = 1, options = no_hover)
    } else {
      ht <- rep(d$hatch_tip, length(d$hatch_cells))
      leaflet::addPolygons(m, data = d$hatch_cells, fill = FALSE,
                           color = k5$INK, weight = MAP_HATCH_WEIGHT[["outline"]],
                           opacity = 1, label = html(ht), popup = ht,
                           labelOptions = lo,
                           options = leaflet::pathOptions(pane = "tn_hatch"))
    }
    m <- m |>
      leaflet::addPolylines(data = d$hatch_lines, color = MAP_HATCH_HALO,
                            weight = MAP_HATCH_WEIGHT[["halo"]], opacity = 1,
                            options = no_hover) |>
      leaflet::addPolylines(data = d$hatch_lines, color = k5$INK,
                            weight = MAP_HATCH_WEIGHT[["line"]], opacity = 1,
                            options = no_hover)
  }
  g2 <- MAP_FIG78_GROUPS[["stage2"]]
  if (f07) {
    m <- m |>
      leaflet::addPolylines(data = sf::st_geometry(d$stage2), color = casing,
                            weight = w[["casing"]], opacity = 1, group = g2,
                            options = leaflet::pathOptions(pane = "tn_paths",
                                                           interactive = FALSE)) |>
      leaflet::addPolylines(data = sf::st_geometry(d$stage2), color = col_s2,
                            weight = w[["line"]], opacity = 1, group = g2,
                            layerId = paste0("s2_", d$stage2$pair_id),
                            label = html(d$stage2$tip07), popup = d$stage2$tip07,
                            labelOptions = lo,
                            highlightOptions = leaflet::highlightOptions(
                              weight = w[["hover"]], bringToFront = TRUE),
                            options = leaflet::pathOptions(pane = "tn_paths"))
  } else {
    gs <- MAP_FIG78_GROUPS[["sdm"]]
    m <- m |>
      leaflet::addPolylines(data = sf::st_geometry(d$sdm), color = col_sdm,
                            weight = w[["sdm"]], opacity = 1, group = gs,
                            layerId = paste0("sdm_", d$sdm$pair_id),
                            label = html(d$sdm$tip), popup = d$sdm$tip,
                            labelOptions = lo,
                            highlightOptions = leaflet::highlightOptions(
                              weight = w[["hover"]], bringToFront = TRUE),
                            options = leaflet::pathOptions(pane = "tn_paths_sdm")) |>
      leaflet::addPolylines(data = sf::st_geometry(d$stage2), color = col_s2,
                            weight = w[["stage2"]], opacity = 1,
                            dashArray = MAP_FIG08_DASH, group = g2,
                            layerId = paste0("s2_", d$stage2$pair_id),
                            label = html(d$stage2$tip08), popup = d$stage2$tip08,
                            labelOptions = lo,
                            highlightOptions = leaflet::highlightOptions(
                              weight = w[["hover"]], bringToFront = TRUE),
                            options = leaflet::pathOptions(pane = "tn_paths"))
  }
  # The legend (lg2; tx1, T1, ec1).
  hatch_sec <- list(heading = MAP_FIG07_HEADINGS[["hatch"]],
                    symbols = map_svg_hatch(k5$INK, MAP_HATCH_HALO),
                    labels = map_hatch_legend_label(d$n$oor))
  if (f07) {
    pal <- map_fig07_colours()
    lv <- as.character(SDMRES_FIG_N_CLASSES:1)
    secs <- list(
      list(heading = MAP_FIG07_HEADINGS[["cells"]],
           symbols = vapply(pal[lv], map_svg_square, character(1)),
           labels = unname(fig_class_labels(SDMRES_FIG_N_CLASSES)[lv])),
      list(heading = MAP_FIG07_HEADINGS[["paths"]],
           symbols = map_svg_cased_line(col_s2, casing, w[["line"]],
                                        w[["casing"]]),
           labels = MAP_FIG78_PATH_LABELS[["stage2"]]),
      hatch_sec)
    legend <- map_legend_html(MAP_FIG07_TITLE, secs,
                              c(MAP_FIG07_LINE, MAP_FIG78_T1, MAP_FIG78_CAVEAT))
    groups <- g2
  } else {
    secs <- list(
      list(heading = MAP_FIG08_HEADING,
           symbols = c(map_svg_line(col_sdm, w[["sdm"]]),
                       map_svg_line(col_s2, w[["stage2"]], MAP_FIG08_DASH)),
           labels = unname(MAP_FIG78_PATH_LABELS[c("sdm", "stage2")])),
      hatch_sec)
    legend <- map_legend_html(MAP_FIG08_TITLE, secs,
                              c(MAP_FIG08_LINE, MAP_FIG78_T1, MAP_FIG78_CAVEAT))
    groups <- unname(MAP_FIG78_GROUPS[c("sdm", "stage2")])
  }
  m <- m |>
    leaflet::addLayersControl(
      overlayGroups = groups,
      options = leaflet::layersControlOptions(collapsed = FALSE),
      position = "topright") |>
    leaflet::addControl(html = legend, position = "bottomright",
                        className = "info legend") |>
    leaflet::fitBounds(bounds[1], bounds[2], bounds[3], bounds[4]) |>
    htmlwidgets::onRender(map_fit_js(), data = list(b = bounds,
                                                    pad = MAP_FIT_PAD_PX))
  texts <- c(sources, d$res$tip, legend,
             if (f07) c(d$cells$tip, d$stage2$tip07) else
               c(d$hatch_tip, d$sdm$tip, d$stage2$tip08))
  list(widget = m, bounds = bounds, texts = texts, keys = d$keys,
       methods = MAP_QA_METHODS[[element_id]], legend = legend)
}

# ---- fig_07 and fig_08: made-up inputs for the hand-made cases --------------------------
# The 12 cells of map_cells_test_inputs() (2 hatched) with a made-up
# current (one cell with no current), 4 pairs: 3 with a Stage-2 path
# (vertices at made-up points) and 1 contiguous; of the 3, 2 have a path of
# main through cell centres (compared) and 1 shares a 0.2 degree cell
# (contiguous_02). Made-up values only.
map_fig78_test_inputs <- function() {
  x <- map_cells_test_inputs()
  cur <- data.frame(id = x$pred$id,
                    current = as.character(c(0, 2, 5, 1, 9, 3, 4, 8, 6, 7,
                                             12, 10)),
                    stringsAsFactors = FALSE)
  ln <- function(m) sf::st_linestring(m)
  s2g <- sf::st_sfc(
    ln(rbind(c(77.03, 21.05), c(77.21, 21.27), c(77.44, 21.31))),
    ln(rbind(c(77.12, 21.42), c(77.33, 21.48), c(77.66, 21.52))),
    ln(rbind(c(77.25, 21.02), c(77.58, 21.18))),
    sf::st_linestring(), crs = CRS_WGS84)
  s2 <- sf::st_sf(pair_id = c(1, 2, 3, 4),
                  path_status = c("path", "path", "path", "contiguous"),
                  geometry = sf::st_transform(s2g, CRS_ANALYSIS))
  sdg <- sf::st_sfc(
    ln(rbind(c(77.1, 21.1), c(77.3, 21.3), c(77.5, 21.3))),
    ln(rbind(c(77.1, 21.5), c(77.3, 21.5), c(77.5, 21.5), c(77.7, 21.5))),
    sf::st_linestring(), sf::st_linestring(), crs = CRS_WGS84)
  sdm <- sf::st_sf(pair_id = c(1, 2, 3, 4),
                   status = c("path", "path", "contiguous_02", "contiguous_02"),
                   geometry = sf::st_transform(sdg, CRS_ANALYSIS))
  t19c <- data.frame(
    pair_id = c("1", "2", "3", "1", "2", "3"),
    surface = c("main", "main", "main", "negexp8", "negexp8", "negexp8"),
    compared = c("TRUE", "TRUE", "FALSE", "TRUE", "TRUE", "FALSE"),
    from_name = c("A", "A", "B", "A", "A", "B"),
    to_name = c("B", "C", "C", "B", "C", "C"),
    route_overlap = c("0.71234", "0.2", NA, "0.9", "0.8", NA),
    material_route = c("FALSE", "TRUE", NA, "FALSE", "FALSE", NA),
    material_rank = c("FALSE", "FALSE", NA, "FALSE", "FALSE", NA),
    material_pair = c("FALSE", "TRUE", NA, "FALSE", "FALSE", NA),
    path_length_ratio = c("1.05", "1.4", NA, "1", "1", NA),
    top_current_share = c("0.93686", "0.5", "0.25", "0.9", "0.8", "0.2"),
    stringsAsFactors = FALSE)
  t19q <- data.frame(group = c("figures", "figures"),
                     check = c("fig_07: other", MAP_FIG07_NO_CURRENT_ROW),
                     value = c("5 rows", "1 cells"), pass = "TRUE",
                     stringsAsFactors = FALSE)
  c(x, list(cur = cur, s2 = s2, sdm = sdm, t19c = t19c, t19q = t19q))
}

# The two maps of the made-up inputs.
map_fig78_test_maps <- function(x) {
  cm <- map_fig78_compare(x$t19c)
  d07 <- map_fig07_data(x$cur, x$pred, x$s2, cm, x$res, x$states)
  d08 <- map_fig08_data(x$sdm, x$pred, x$s2, cm, x$res, x$states)
  src <- sprintf(MAP_FIG45_SOURCES, map_doi(x$doi_tiger), map_doi(x$doi_mammals))
  stems <- c("fig_07_sdm_current", "fig_08_sdm_paths")
  mp <- list(map_fig78_map(d07, x$k5, stems[1], src, max_zoom = 9L),
             map_fig78_map(d08, x$k5, stems[2], src, max_zoom = 9L))
  names(mp) <- stems
  list(cm = cm, d07 = d07, d08 = d08, mp = mp, stems = stems, sources = src)
}

# ---- The hand-made case of STEP 20.3 ---------------------------------------------------
map_self_test_fig78 <- function() {
  tmp <- tempfile("map78test_"); dir.create(tmp)
  on.exit(unlink(tmp, recursive = TRUE))
  x <- map_fig78_test_inputs()
  tm <- map_fig78_test_maps(x)
  d07 <- tm$d07; d08 <- tm$d08; mp <- tm$mp
  # Q2: a vertex 0.01 degrees off a cell centre stops.
  bad <- x$sdm
  bg <- sf::st_sfc(sf::st_linestring(rbind(c(77.11, 21.1), c(77.3, 21.3))),
                   crs = CRS_WGS84)
  sf::st_geometry(bad)[1] <- sf::st_transform(bg, CRS_ANALYSIS)
  q2_stops <- tryCatch({ map_fig08_sdm(bad, tm$cm); FALSE },
                       error = function(e) TRUE)
  sx <- sf::st_coordinates(d08$sdm)[, 1:2]
  k1 <- lapply(mp, function(z) map_check_leaflet(z$widget, z$keys, z$bounds,
                                                 z$methods, z$texts))
  # kp1: a point of a path of main that is allowed only in the pane of the
  # Stage-2 paths.
  kb <- mp[[2]]$keys
  kb$tn_paths <- c(kb$tn_paths, kb$tn_paths_sdm[1])
  kb$tn_paths_sdm <- kb$tn_paths_sdm[-1]
  k1_bad <- map_check_leaflet(mp[[2]]$widget, kb, mp[[2]]$bounds,
                              mp[[2]]$methods, mp[[2]]$texts)
  esc <- htmltools::htmlEscape
  has <- function(s, z) grepl(esc(z), s, fixed = TRUE)
  leg <- vapply(mp, function(z) z$legend, character(1))
  saved <- vapply(names(mp), function(s) {
    map_save_widget(mp[[s]]$widget, file.path(tmp, paste0(s, ".html")), "t")$status
  }, character(1))
  t19q_bad <- x$t19q; t19q_bad$value[2] <- "none"
  chk <- list(
    "fig_07: the classes of the current by rank (sdm_rank_class()); the cell with no current is in the lowest class" =
      d07$n$cells == 12L && all(d07$cells$cls[d07$cells$zero] == 1L) &&
      d07$cells$cls[which.max(as.numeric(x$cur$current))] == SDMRES_FIG_N_CLASSES &&
      d07$n$zero == 1L,
    "nz1: the count of the cells with no current from tbl_19_sdmres_qa; a row with no count stops" =
      identical(map_no_current_count(x$t19q), 1L) &&
      tryCatch({ map_no_current_count(t19q_bad); FALSE }, error = function(e) TRUE),
    "Q2: each vertex of a path of main is a cell centre; a vertex 0.01 degrees off stops" =
      all(abs(sx / 0.1 - round(sx / 0.1)) < 1e-6) &&
      all(round(sx / 0.1) %% 2 == 1) && q2_stops,
    "layers: 3 Stage-2 paths (the contiguous pair has none), 2 paths of main (compared), 2 hatched cells" =
      d07$n$stage2 == 3L && d08$n$stage2 == 3L && d08$n$sdm == 2L &&
      d07$n$oor == 2L && d08$n$oor == 2L && length(d08$hatch_lines) == 6L,
    "hover: the pair, the fields of tbl_19 (d1; yes/no) and the label of each path; the hatch line of fig_08 (hf1, tx1)" =
      all(grepl(paste0("note: ", MAP_LABEL_MODELLED), c(d07$stage2$tip07,
                                                       d08$stage2$tip08, d08$sdm$tip))) &&
      grepl(paste0(map_field_label("top_current_share"), ": 0.937"),
            d07$stage2$tip07[1], fixed = TRUE) &&
      grepl(paste0(map_field_label("compared"), ": no"),
            d08$stage2$tip08[3], fixed = TRUE) &&
      grepl(paste0(map_field_label("material_pair"), ": yes"),
            d08$sdm$tip[2], fixed = TRUE) &&
      grepl("A \u2013 B", d08$sdm$tip[1], fixed = TRUE) &&
      grepl(esc(MAP_HATCH_LABEL), d08$hatch_tip, fixed = TRUE),
    "K1 (i): both maps of made-up layers pass (each check)" =
      all(vapply(k1, function(z) all(vapply(z, isTRUE, logical(1))), logical(1))),
    "K1 (i), kp1: a point of a path of main that is allowed only in the pane of the Stage-2 paths is found" =
      !isTRUE(k1_bad[[2]]),
    "legend: the title, the lines (label, T1, caveat), the classes, the path symbols, the hatch with its count; no address (lg2, tx1, ec1)" =
      has(leg[1], MAP_FIG07_TITLE) && has(leg[2], MAP_FIG08_TITLE) &&
      all(vapply(leg, function(l) has(l, MAP_LABEL_MODELLED) &&
                   has(l, MAP_FIG78_T1) && has(l, MAP_FIG78_CAVEAT) &&
                   has(l, map_hatch_legend_label(2L)), logical(1))) &&
      all(vapply(fig_class_labels(SDMRES_FIG_N_CLASSES), function(z) has(leg[1], z),
                 logical(1))) &&
      has(leg[1], MAP_FIG78_PATH_LABELS[["stage2"]]) &&
      has(leg[2], MAP_FIG78_PATH_LABELS[["sdm"]]) &&
      grepl(paste0("stroke-dasharray='", MAP_FIG08_DASH, "'"), leg[2], fixed = TRUE) &&
      !any(grepl("(src|href)\\s*=|url\\(", leg)),
    "save: both maps of made-up layers are written" = all(saved == "written")
  )
  data.frame(check = names(chk),
             pass = vapply(chk, function(v) isTRUE(v), logical(1)),
             stringsAsFactors = FALSE, row.names = NULL)
}

# ---- STEP 20.4: the second path for fig_07 and fig_08 ----------------------------------
# The expected cells and classes (own rank code, not sdm_rank_class()), the
# colours (viridisLite), the hatch, the lines of the paths by pair (the
# layers read again, own transform and keys), the hover values (tbl_19
# read again) and the allowed points by pane.
#   fig : "fig_07" or "fig_08"
#   src : list(cur (fig_07), pred, s2, sdm (fig_08), t19c, res, states,
#         sources)
map_qa_fig78_expect <- function(fig, src, digits = MAP_DIGITS) {
  deg <- SDM_GRAIN_DEG
  key <- function(x, y) sprintf("%.*f,%.*f", digits, round(x, digits), digits,
                                round(y, digits))
  line_keys <- function(g) {
    lapply(sf::st_geometry(sf::st_transform(g, CRS_WGS84)), function(l) {
      m <- unclass(l)
      key(m[, 1], m[, 2])
    })
  }
  pid <- as.integer(src$pred$id)
  oor_ids <- sort(pid[toupper(trimws(src$pred$out_of_range)) == "TRUE"])
  hy <- floor(oor_ids / SDM_ID_BASE); hx <- oor_ids - hy * SDM_ID_BASE
  x0 <- hx * deg; y0 <- hy * deg; s <- deg / 2
  seg <- function(ax, ay, bx, by) {
    a <- key(ax, ay); b <- key(bx, by)
    ifelse(a < b, paste(a, b, sep = "|"), paste(b, a, sep = "|"))
  }
  hatch_ll <- key(x0, y0)
  segs <- c(seg(x0, y0, x0 + deg, y0 + deg), seg(x0, y0 + s, x0 + s, y0 + deg),
            seg(x0 + s, y0, x0 + deg, y0 + s))
  hatch_keys <- unique(c(key(x0, y0), key(x0 + deg, y0), key(x0 + deg, y0 + deg),
                         key(x0, y0 + deg), key(x0 + s, y0), key(x0 + deg, y0 + s),
                         key(x0 + s, y0 + deg), key(x0, y0 + s)))
  cm <- src$t19c[src$t19c$surface == MAP_FIG78_COMPARE_SURFACE, ]
  cm <- cm[order(as.integer(cm$pair_id)), ]
  s2 <- src$s2[src$s2$path_status == "path", ]
  s2 <- s2[order(as.integer(s2$pair_id)), ]
  s2k <- stats::setNames(line_keys(s2), paste0("s2_", as.integer(s2$pair_id)))
  has <- toupper(as.character(src$res$geometry_present)) == "TRUE" &
    !sf::st_is_empty(src$res)
  ro <- order(as.integer(src$res$unit_id[has]))
  out <- list(fig = fig, cm = cm, s2k = s2k, hatch_ll = hatch_ll, segs = segs,
              sources = src$sources, n_res = sum(has),
              res_names = src$res$unit_name[has][ro],
              res_states = src$res$state[has][ro],
              n_states = nrow(src$states))
  allowed <- list(tn_states = map_qa_keys(src$states, digits),
                  tn_reserves = map_qa_keys(src$res[has, ], digits),
                  tn_hatch = hatch_keys, tn_paths = unique(unlist(s2k)))
  if (fig == "fig_07") {
    id <- as.integer(src$cur$id); v <- as.numeric(src$cur$current)
    o <- order(id); id <- id[o]; v <- v[o]
    n <- length(id); k <- SDMRES_FIG_N_CLASSES
    r <- integer(n); r[order(-v, id)] <- seq_len(n)
    cls <- k - (k * (r - 1L)) %/% n
    iy <- floor(id / SDM_ID_BASE); ix <- id - iy * SDM_ID_BASE
    pal <- toupper(substr(viridisLite::viridis(
      k, option = SDMRES_FIG07_PALETTE$option,
      begin = SDMRES_FIG07_PALETTE$begin, end = SDMRES_FIG07_PALETTE$end), 1, 7))
    out <- c(out, list(id = id, ll = key(ix * deg, iy * deg), cls = cls,
                       colour = pal[cls], oor = id %in% oor_ids,
                       zero = sum(v == 0),
                       corners = function(i) c(key(ix[i] * deg, iy[i] * deg),
                                               key((ix[i] + 1) * deg, iy[i] * deg),
                                               key((ix[i] + 1) * deg, (iy[i] + 1) * deg),
                                               key(ix[i] * deg, (iy[i] + 1) * deg))))
    allowed$tn_cells <- unique(c(key(ix * deg, iy * deg),
                                 key((ix + 1) * deg, iy * deg),
                                 key((ix + 1) * deg, (iy + 1) * deg),
                                 key(ix * deg, (iy + 1) * deg)))
  } else {
    sd <- src$sdm[src$sdm$status == "path", ]
    sd <- sd[order(as.integer(sd$pair_id)), ]
    sdk <- stats::setNames(line_keys(sd), paste0("sdm_", as.integer(sd$pair_id)))
    out$sdk <- sdk
    allowed$tn_paths_sdm <- unique(unlist(sdk))
  }
  out$allowed <- allowed
  out
}

# The checks of a saved file of fig_07 or fig_08 that are its own. Returns
# a data frame: group, check, value, pass.
map_qa_fig78 <- function(rd, ex, k5) {
  out <- list()
  add <- function(group, check, value, pass) {
    out[[length(out) + 1L]] <<- data.frame(
      group = group, check = check, value = as.character(value),
      pass = isTRUE(pass), stringsAsFactors = FALSE)
  }
  f07 <- ex$fig == "fig_07"
  j <- rd$json[[1]]
  calls <- j$x$calls
  meth <- vapply(calls, function(cl) as.character(cl$method), character(1))
  pane_of <- function(cl) {
    for (a in cl$args) if (is.list(a) && !is.null(a[["pane"]])) return(as.character(a[["pane"]])[1])
    NA_character_
  }
  pn <- vapply(calls, pane_of, character(1))
  get <- function(m, p) calls[which(meth == m & pn %in% p)]
  chr <- function(x) as.character(unlist(x))
  num <- function(x) as.numeric(unlist(x))
  hexu <- function(x) toupper(chr(x))
  key <- function(p) sprintf("%.*f,%.*f", MAP_DIGITS, p[, 1], MAP_DIGITS, p[, 2])
  # The panes (pn1).
  cp <- calls[meth == "createMapPane"]
  pane_tab <- stats::setNames(vapply(cp, function(cl) num(cl$args[[2]])[1], numeric(1)),
                              vapply(cp, function(cl) chr(cl$args[[1]])[1], character(1)))
  want_p <- if (f07) c("tn_cells", "tn_states", "tn_reserves", "tn_hatch", "tn_paths") else
    c("tn_states", "tn_reserves", "tn_hatch", "tn_paths_sdm", "tn_paths")
  add("layers", "the panes of the map, each with its zIndex of MAP_PANES (pn1)",
      paste(length(pane_tab), "panes"),
      setequal(names(pane_tab), want_p) && !anyDuplicated(names(pane_tab)) &&
        all(pane_tab[want_p] == MAP_PANES[want_p]))
  n_np <- sum(is.na(pn) & meth %in% c("addPolygons", "addPolylines"))
  add("layers", "each call with a point is in a pane (kp1)",
      paste(n_np, "calls with no pane"), n_np == 0)
  # The state lines and the reserve outlines.
  st <- get("addPolygons", "tn_states")
  add("layers", "the state lines: one layer, no fill, no hover, one feature for each state, the sources in the attribution (tx1, sr1)",
      paste(length(st), "layer(s)"),
      length(st) == 1L && length(st[[1]]$args[[1]]) == ex$n_states &&
        isFALSE(st[[1]]$args[[4]]$fill) &&
        isFALSE(st[[1]]$args[[4]]$interactive) &&
        identical(chr(st[[1]]$args[[4]]$attribution), ex$sources))
  rs <- get("addPolygons", "tn_reserves")
  rtip <- if (length(rs) == 1L) chr(rs[[1]]$args[[7]]) else character(0)
  r_ok <- length(rs) == 1L && length(rtip) == ex$n_res &&
    isFALSE(rs[[1]]$args[[4]]$fill) &&
    identical(unique(hexu(rs[[1]]$args[[4]]$color)), toupper(k5$INK)) &&
    all(vapply(seq_along(rtip), function(i) {
      v <- map_qa_tip_fields(rtip[i])
      identical(unname(v[".name"]), ex$res_names[i]) &&
        identical(unname(v["state"]), ex$res_states[i])
    }, logical(1)))
  add("layers", "the reserve outlines: one layer, no fill (the hover on the line only), the INK line, one feature for each reserve with a polygon, with its name and state (oh1)",
      paste(length(rtip), "of", ex$n_res, "reserves"), r_ok)
  # The cells of fig_07 (C2 with Sf1; FC1; co1).
  if (f07) {
    cc <- get("addPolygons", "tn_cells")
    one <- length(cc) == 1L
    feats <- if (one) cc[[1]]$args[[1]] else list()
    n_f <- length(feats)
    cell_key <- character(n_f); corner_ok <- logical(n_f)
    for (i in seq_len(n_f)) {
      p <- map_qa_points(feats[[i]])$pts
      if (nrow(p) == 0) next
      lo <- key(cbind(min(p[, 1]), min(p[, 2])))
      cell_key[i] <- lo
      k <- match(lo, ex$ll)
      corner_ok[i] <- nrow(p) == 5L && !is.na(k) &&
        setequal(key(p), ex$corners(k)) && all(p[1, ] == p[5, ])
    }
    kc <- match(cell_key, ex$ll)
    set_ok <- one && n_f == length(ex$id) && !anyNA(kc) && !anyDuplicated(kc)
    add("cells", "one polygon for each model cell, with the 4 corners of its cell (multiples of 0.2 degrees) and no other point (Sf1)",
        paste(n_f, "polygons;", length(ex$id), "model cells;", sum(!corner_ok),
              "not the corners"), set_ok && all(corner_ok))
    lid <- if (one) cc[[1]]$args[[2]] else NULL
    txt <- map_qa_strings(j)
    tok <- unlist(regmatches(txt, gregexpr("[0-9]{6,}", txt)))
    n_id_txt <- sum(suppressWarnings(as.numeric(tok)) %in% ex$id)
    add("cells", "no cell id and no current value in the file: no layer id of a cell, and no text with a cell id (Decision 29 points 5 and 7)",
        paste(length(unlist(lid)), "layer ids;", n_id_txt, "texts"),
        length(unlist(lid)) == 0 && n_id_txt == 0)
    opt <- if (one) cc[[1]]$args[[4]] else list()
    fc <- hexu(opt$fillColor)
    col_bad <- if (!set_ok || length(fc) != n_f) NA else sum(fc != ex$colour[kc])
    add("cells", "the colour of each cell is the colour of its class of the current by rank in the PNG file (FC1, PL1); the fill opacity is MAP_CELL_OPACITY (cc1, co1)",
        paste(col_bad, "not the colour"),
        identical(col_bad, 0L) &&
          isTRUE(all.equal(unique(num(opt$fillOpacity)), MAP_CELL_OPACITY)))
    ctip <- if (one) chr(cc[[1]]$args[[7]]) else character(0)
    cpop <- if (one) chr(cc[[1]]$args[[5]]) else character(0)
    lab <- fig_class_labels(SDMRES_FIG_N_CLASSES)
    tip_bad <- if (!set_ok || length(ctip) != n_f || !identical(ctip, cpop)) NA else
      sum(!vapply(seq_len(n_f), function(i) {
        v <- map_qa_tip_fields(ctip[i]); k <- kc[i]
        want_n <- c(".name", MAP_FIG07_HOVER_CELL,
                    if (ex$oor[k]) MAP_FIG45_HOVER[["hatch"]])
        identical(names(v), want_n) &&
          identical(unname(v[".name"]), MAP_CELL_TITLE) &&
          identical(unname(v[MAP_FIG07_HOVER_CELL]), unname(lab[as.character(ex$cls[k])])) &&
          (!ex$oor[k] || identical(unname(v[MAP_FIG45_HOVER[["hatch"]]]), MAP_HATCH_LABEL))
      }, logical(1)))
    add("cells", "the hover text of each cell: its class of the current (no value), and the line of the hatch for a hatched cell only (hf1)",
        paste(tip_bad, "not as the source"), identical(tip_bad, 0L))
  }
  # The hatch (H3, ht1); in fig_08 the outline has the hover of the hatch.
  ho <- get("addPolygons", "tn_hatch")
  hk <- if (length(ho) == 1L) vapply(ho[[1]]$args[[1]], function(fe) {
    p <- map_qa_points(fe)$pts
    if (nrow(p) == 5L) key(cbind(min(p[, 1]), min(p[, 2]))) else NA_character_
  }, character(1)) else character(0)
  htip <- if (length(ho) == 1L) chr(ho[[1]]$args[[7]]) else character(0)
  hover_ok <- if (f07) isFALSE(ho[[1]]$args[[4]]$interactive) else
    length(htip) == length(hk) && all(vapply(htip, function(t) {
      v <- map_qa_tip_fields(t)
      identical(unname(v[".name"]), MAP_CELL_TITLE) &&
        identical(unname(v[MAP_FIG45_HOVER[["hatch"]]]), MAP_HATCH_LABEL)
    }, logical(1)))
  ho_ok <- length(ho) == 1L && length(hk) == length(ex$hatch_ll) &&
    setequal(hk, ex$hatch_ll) && isFALSE(ho[[1]]$args[[4]]$fill) && hover_ok
  hl <- get("addPolylines", "tn_hatch")
  seg_of <- function(cl) vapply(cl$args[[1]], function(fe) {
    p <- map_qa_points(fe)$pts
    if (nrow(p) != 2L) return(NA_character_)
    a <- key(p[1, , drop = FALSE]); b <- key(p[2, , drop = FALSE])
    if (a < b) paste(a, b, sep = "|") else paste(b, a, sep = "|")
  }, character(1))
  hl_ok <- length(hl) == 2L && all(vapply(hl, function(cl) {
    s <- seg_of(cl)
    !anyNA(s) && length(s) == length(ex$segs) && setequal(s, ex$segs) &&
      isFALSE(cl$args[[4]]$interactive)
  }, logical(1))) &&
    identical(vapply(hl, function(cl) toupper(chr(cl$args[[4]]$color))[1], ""),
              toupper(c(MAP_HATCH_HALO, k5$INK)))
  add("hatch", if (f07) "the hatched cells: one heavy outline for each cell outside the training range and 3 hatch lines in each (ends on the corners and the midpoints of the edges); no hover (H3, ht1)"
      else "the hatched cells: one heavy outline for each cell outside the training range with the hover of the hatch (no cell layer), and 3 hatch lines in each; the lines have no hover (H3, ht1, hf1)",
      paste(length(hk), "outlines;", length(ex$hatch_ll), "cells outside the range"),
      ho_ok && hl_ok)
  # The paths (P4, Q2): one line for each path, by its pair, with the
  # points of its line in the layer; the colours, the widths, the dash; the
  # hover values of tbl_19 (main rows) and the label.
  fmt <- site_fmt_values
  yn <- function(x) ifelse(toupper(trimws(x)) == "TRUE", "yes", "no")
  path_check <- function(cl, want_keys, prefix) {
    ids <- chr(cl$args[[2]])
    feats <- cl$args[[1]]
    if (length(ids) != length(feats) || !setequal(ids, names(want_keys)) ||
        length(ids) != length(want_keys)) return(NA)
    sum(!vapply(seq_along(ids), function(i) {
      p <- map_qa_points(feats[[i]])$pts
      identical(key(p), want_keys[[ids[i]]])
    }, logical(1)))
  }
  tip_check <- function(cl, fields) {
    ids <- as.integer(sub("^[a-z0-9]+_", "", chr(cl$args[[2]])))
    tp <- chr(cl$args[[7]]); pp <- chr(cl$args[[5]])
    if (length(tp) != length(ids) || !identical(tp, pp)) return(NA)
    sum(!vapply(seq_along(ids), function(i) {
      r <- ex$cm[as.integer(ex$cm$pair_id) == ids[i], ]
      if (nrow(r) != 1L) return(FALSE)
      v <- map_qa_tip_fields(tp[i])
      want <- vapply(fields, function(f) {
        if (f == "note") MAP_LABEL_MODELLED else
          if (f %in% c("compared", "material_route", "material_rank",
                       "material_pair")) yn(r[[f]]) else fmt(r[[f]])
      }, character(1))
      identical(names(v), c(".name", fields)) &&
        identical(unname(v[".name"]), paste(r$from_name, "\u2013", r$to_name)) &&
        identical(unname(v[fields]), unname(want))
    }, logical(1)))
  }
  s2c <- get("addPolylines", "tn_paths")
  g2 <- MAP_FIG78_GROUPS[["stage2"]]
  if (f07) {
    cas <- Filter(function(cl) isFALSE(cl$args[[4]]$interactive), s2c)
    lin <- Filter(function(cl) !isFALSE(cl$args[[4]]$interactive), s2c)
    cas_ok <- length(cas) == 1L && length(cas[[1]]$args[[1]]) == length(ex$s2k) &&
      identical(toupper(chr(cas[[1]]$args[[4]]$color))[1],
                map_hex6(SDMRES_FIG07_PATH_COL[["casing"]])) &&
      setequal(unlist(lapply(cas[[1]]$args[[1]], function(fe) key(map_qa_points(fe)$pts))),
               unlist(ex$s2k))
    col_want <- map_hex6(SDMRES_FIG07_PATH_COL[["line"]]); dash_want <- NULL
  } else {
    lin <- s2c; cas_ok <- TRUE
    col_want <- map_hex6(SDMRES_FIG08_COLOURS[["stage2"]]); dash_want <- MAP_FIG08_DASH
  }
  s2_bad <- if (length(lin) == 1L) path_check(lin[[1]], ex$s2k, "s2_") else NA
  s2_sty <- length(lin) == 1L &&
    identical(toupper(chr(lin[[1]]$args[[4]]$color))[1], col_want) &&
    identical(chr(lin[[1]]$args[[4]]$dashArray), as.character(dash_want))
  add("paths", paste0("the Stage-2 paths: one line for each of the paths of the baseline layer, by its pair, with the points of its line as built (P4a); the colour",
                      if (f07) " on the casing (L7a)" else " and the dash (L8a)"),
      paste(length(ex$s2k), "paths;", s2_bad, "not as the layer"),
      identical(s2_bad, 0L) && s2_sty && cas_ok)
  s2_tip <- if (length(lin) == 1L) tip_check(lin[[1]], if (f07) MAP_FIG07_HOVER_S2
                                            else MAP_FIG08_HOVER_S2) else NA
  add("paths", paste0("the hover text of each Stage-2 path: the pair, ",
                      if (f07) "top_current_share" else "compared (yes or no)",
                      " of the main rows of tbl_19_sdmres_compare.csv, and the label (hf1, tx1)"),
      paste(s2_tip, "not as tbl_19"), identical(s2_tip, 0L))
  if (!f07) {
    sc <- get("addPolylines", "tn_paths_sdm")
    sd_bad <- if (length(sc) == 1L) path_check(sc[[1]], ex$sdk, "sdm_") else NA
    pts <- if (length(sc) == 1L) do.call(rbind, lapply(sc[[1]]$args[[1]], function(fe)
      map_qa_points(fe)$pts)) else matrix(numeric(0), 0, 2)
    lat_ok <- nrow(pts) > 0 && all(abs(pts * 10 - round(pts * 10)) < 1e-6) &&
      all(round(pts * 10) %% 2 == 1)
    add("paths", "the paths of main: one line for each compared pair, with the points of its line in the layer, each a cell centre (an odd multiple of 0.1 degrees; Q2); the colour (L8a)",
        paste(length(ex$sdk), "paths;", sd_bad, "not as the layer"),
        identical(sd_bad, 0L) && lat_ok &&
          identical(toupper(chr(sc[[1]]$args[[4]]$color))[1],
                    map_hex6(SDMRES_FIG08_COLOURS[["sdm"]])))
    sd_tip <- if (length(sc) == 1L) tip_check(sc[[1]], MAP_FIG08_HOVER_SDM) else NA
    add("paths", "the hover text of each path of main: the pair, route_overlap, material_route, material_rank, material_pair and path_length_ratio of tbl_19 (main), and the label (hf1, tx1)",
        paste(sd_tip, "not as tbl_19"), identical(sd_tip, 0L))
  }
  # The check boxes (lc2).
  lc <- calls[meth == "addLayersControl"]
  want_g <- if (f07) unname(g2) else unname(MAP_FIG78_GROUPS[c("sdm", "stage2")])
  grp_ok <- all(vapply(s2c, function(cl) identical(unique(chr(cl$args[[3]])), unname(g2)),
                       logical(1))) &&
    (f07 || identical(unique(chr(get("addPolylines", "tn_paths_sdm")[[1]]$args[[3]])),
                      unname(MAP_FIG78_GROUPS[["sdm"]])))
  add("layers", "the check boxes: each set of paths in its group; the cells, the hatch and the outlines always show (lc2)",
      paste(chr(if (length(lc) == 1L) lc[[1]]$args[[2]] else NULL), collapse = ", "),
      length(lc) == 1L && identical(chr(lc[[1]]$args[[2]]), want_g) && grp_ok)
  # The legend (lg2; tx1, T1, ec1).
  lg <- calls[meth == "addControl"]
  lh <- if (length(lg) == 1L) chr(lg[[1]]$args[[1]]) else ""
  e <- function(z) grepl(htmltools::htmlEscape(z), lh, fixed = TRUE)
  want <- c(if (f07) c(MAP_FIG07_TITLE, MAP_FIG07_LINE, MAP_FIG07_HEADINGS,
                       fig_class_labels(SDMRES_FIG_N_CLASSES),
                       MAP_FIG78_PATH_LABELS[["stage2"]])
            else c(MAP_FIG08_TITLE, MAP_FIG08_LINE, MAP_FIG08_HEADING,
                   MAP_FIG78_PATH_LABELS),
            MAP_FIG78_T1, MAP_FIG78_CAVEAT,
            map_hatch_legend_label(length(ex$hatch_ll)))
  add("layers", "the legend: one control with the title, the label, the line of the suitability model (T1), the effort caveat, the classes, the path symbols and the hatch with its count; no address (lg2, tx1, ec1)",
      paste(length(want), "texts"),
      length(lg) == 1L && all(vapply(want, e, logical(1))) &&
        !grepl("(src|href)\\s*=|url\\(", lh))
  do.call(rbind, out)
}

# The hand-made case of STEP 20.4 for fig_07 and fig_08: both maps of the
# made-up inputs, saved, then planted errors in their JSON.
map_qa_self_test_fig78 <- function() {
  tmp <- tempfile("map78qa_"); dir.create(tmp)
  on.exit(unlink(tmp, recursive = TRUE))
  x <- map_fig78_test_inputs()
  tm <- map_fig78_test_maps(x)
  figs <- c("fig_07", "fig_08")
  f <- file.path(tmp, paste0(tm$stems, ".html"))
  for (i in 1:2) map_save_widget(tm$mp[[i]]$widget, f[i], "t")
  src <- list(cur = x$cur, pred = x$pred, s2 = x$s2, sdm = x$sdm, t19c = x$t19c,
              res = x$res, states = x$states, sources = tm$sources)
  ex <- lapply(figs, function(fg) map_qa_fig78_expect(fg, src))
  run <- function(path, i) {
    rd <- map_qa_read(path)
    q <- rbind(map_qa_leaflet(rd, tm$stems[i], ex[[i]]$allowed,
                              MAP_QA_METHODS[[tm$stems[i]]], max_zoom = 9L),
               map_qa_fig78(rd, ex[[i]], x$k5))
    stats::setNames(q$pass, paste(q$group, q$check))
  }
  re <- '(?s)(<script type="application/json" data-for="[^"]*">)(.*?)(</script>)'
  plant <- function(i, fun, name) {
    html <- readChar(f[i], file.size(f[i]), useBytes = TRUE)
    js <- sub(re, "\\2", regmatches(html, regexpr(re, html, perl = TRUE)), perl = TRUE)
    o <- fun(jsonlite::fromJSON(js, simplifyVector = FALSE))
    new <- jsonlite::toJSON(o, auto_unbox = TRUE, digits = NA, null = "null")
    p <- file.path(tmp, name)
    writeChar(sub(re, paste0("\\1", gsub("\\\\", "\\\\\\\\", new), "\\3"), html,
                  perl = TRUE), p, eos = NULL, useBytes = TRUE)
    p
  }
  ci <- function(o, m, pane, k = 1L) {
    which(vapply(o$x$calls, function(cl) {
      identical(cl$method, m) && any(vapply(cl$args, function(a)
        is.list(a) && identical(a[["pane"]], pane), logical(1)))
    }, logical(1)))[k]
  }
  g <- function(r, pat) r[grepl(pat, names(r), fixed = TRUE)]
  others_ok <- function(r, pat) all(r[!grepl(pat, names(r), fixed = TRUE)])
  ok <- lapply(1:2, function(i) run(f[i], i))
  # 1. fig_07: a cell with the colour of another class.
  r_col <- run(plant(1, function(o) {
    i <- ci(o, "addPolygons", "tn_cells")
    fc <- o$x$calls[[i]]$args[[4]]$fillColor
    fc[[1]] <- fc[[11]]
    o$x$calls[[i]]$args[[4]]$fillColor <- fc
    o }, "p1.html"), 1)
  # 2. fig_08: a vertex of a path of main moved by 0.05 degrees.
  r_mv <- run(plant(2, function(o) {
    i <- ci(o, "addPolylines", "tn_paths_sdm")
    l <- o$x$calls[[i]]$args[[1]][[1]][[1]][[1]]
    l$lng[[2]] <- l$lng[[2]] + 0.05
    o$x$calls[[i]]$args[[1]][[1]][[1]][[1]] <- l
    o }, "p2.html"), 2)
  # 3. fig_07: a Stage-2 path not in the file (line and casing).
  r_miss <- run(plant(1, function(o) {
    for (k in 1:2) {
      i <- ci(o, "addPolylines", "tn_paths", k)
      o$x$calls[[i]]$args[[1]] <- o$x$calls[[i]]$args[[1]][-1]
      if (k == 2) {
        for (a in c(2, 5, 7)) o$x$calls[[i]]$args[[a]] <- o$x$calls[[i]]$args[[a]][-1]
      }
    }
    o }, "p3.html"), 1)
  # 4. fig_07: a value of top_current_share that is not the value.
  r_tip <- run(plant(1, function(o) {
    i <- ci(o, "addPolylines", "tn_paths", 2L)
    for (a in c(5, 7)) {
      o$x$calls[[i]]$args[[a]][[1]] <- sub(
        paste0(map_field_label("top_current_share"), ": 0.937"),
        paste0(map_field_label("top_current_share"), ": 0.5"),
        o$x$calls[[i]]$args[[a]][[1]], fixed = TRUE)
    }
    o }, "p4.html"), 1)
  # 5. fig_08: the Stage-2 paths in the group of the paths of main.
  r_grp <- run(plant(2, function(o) {
    i <- ci(o, "addPolylines", "tn_paths")
    o$x$calls[[i]]$args[[3]] <- MAP_FIG78_GROUPS[["sdm"]]
    o }, "p5.html"), 2)
  # 6. fig_08: the hatch outline with no hover text.
  r_hat <- run(plant(2, function(o) {
    i <- ci(o, "addPolygons", "tn_hatch")
    o$x$calls[[i]]$args[[5]] <- NULL
    o$x$calls[[i]]$args[7] <- list(NULL)
    o }, "p6.html"), 2)
  chk <- list(
    "read and check: both maps of made-up layers pass each check" =
      all(vapply(ok, function(r) length(r) >= 15 && all(r), logical(1))),
    "fig_07: a cell with the colour of another class is found" =
      !all(g(r_col, "the colour of each cell")) &&
      others_ok(r_col, "the colour of each cell"),
    "fig_08: a vertex of a path of main that is not a cell centre is found (Q2 and K1 (ii))" =
      !all(g(r_mv, "the paths of main: one line")) && !all(g(r_mv, "allowed kind")),
    "fig_07: a Stage-2 path that is not in the file is found" =
      !all(g(r_miss, "the Stage-2 paths: one line")),
    "fig_07: a value in the hover text of a Stage-2 path that is not the value of tbl_19 is found" =
      !all(g(r_tip, "the hover text of each Stage-2 path")) &&
      others_ok(r_tip, "the hover text of each Stage-2 path"),
    "fig_08: paths in the group of the other set are found (lc2)" =
      !all(g(r_grp, "the check boxes")),
    "fig_08: a hatch outline with no hover text is found" =
      !all(g(r_hat, "the hatched cells"))
  )
  data.frame(check = names(chk),
             pass = vapply(chk, function(v) isTRUE(v), logical(1)),
             stringsAsFactors = FALSE, row.names = NULL)
}

# =============================================================================
# Task 20.5 (2026-11-29): the checks across the map files (sp1 of task 20.1)
# R13 of Decision 29 point 4 (r1 and ro1 of task 20.5): the mark of a pinch
# point of fig_03 is at the centre of its 10 km cell (N1), so it can be off
# the 1 km line of its path. STEP 20.4 counts these pinch points; no mark
# moves.
#   map_r13_distances()   the distance of each pinch point and the guards
#   map_r13_row()         the row of tbl_21: the count, the bands, the maximum
#   map_self_test_r13()   the hand-made case (made-up lines and cells)
# SENSITIVE DATA: the function reads the 10 km centres of tbl_03b and the
# Stage-2 edge paths (both are in the map file of fig_03). The distances
# stay in the script; only the counts, the bands and the maximum go into
# tbl_21. No distance of a pinch point is written or printed.
# =============================================================================

# The distance (km, EPSG:7755) from the centre of the 10 km cell of each
# pinch point to the nearest drawn edge path of its links (r1).
#   t03b  : tbl_03b_pinch_points.csv (text): links, n_edges, grid10_x_km,
#           grid10_y_km
#   t13   : tbl_13_network_links.csv (text): pair_id, link_role, from_name,
#           to_name
#   paths : the Stage-2 baseline layer (sf, EPSG:7755, with pair_id)
#   edge_roles : the link roles that the map draws (MAP_FIG03_EDGE_ROLES)
# A link of tbl_03b is "<from_name> - <to_name>" (pinch_site_table()); the
# links of a pinch point are separated by "; ". Returns a list: d_km (one
# value for each row of t03b; NA if no drawn edge path), ok (the guards),
# and the counts of the guards: unknown (link names not in tbl_13), dup
# (names in tbl_13 more than once), bad_edges (rows where the drawn edge
# paths found are not n_edges), no_path (rows with no distance), crs_ok.
map_r13_distances <- function(t03b, t13, paths,
                              edge_roles = MAP_FIG03_EDGE_ROLES) {
  need_b <- c("links", "n_edges", "grid10_x_km", "grid10_y_km")
  need_l <- c("pair_id", "link_role", "from_name", "to_name")
  if (!all(need_b %in% names(t03b)) || !all(need_l %in% names(t13)) ||
      !"pair_id" %in% names(paths)) {
    stop("map_r13_distances(): a column is missing (tbl_03b: ",
         paste(need_b, collapse = ", "), "; tbl_13: ",
         paste(need_l, collapse = ", "), "; the paths: pair_id).",
         call. = FALSE)
  }
  nm13 <- paste(t13$from_name, "-", t13$to_name)
  is_e <- t13$link_role %in% edge_roles
  nm_e <- nm13[is_e]
  pid_e <- as.integer(t13$pair_id[is_e])
  crs_ok <- isTRUE(sf::st_crs(paths) == sf::st_crs(CRS_ANALYSIS))
  lines <- paths[as.integer(paths$pair_id) %in% pid_e &
                   !sf::st_is_empty(paths), ]
  lk <- strsplit(as.character(t03b$links), "; ", fixed = TRUE)
  own <- lapply(lk, function(x) {
    k <- match(unique(x), nm_e)
    pid_e[k[!is.na(k)]]
  })
  n_found <- vapply(own, function(p) sum(p %in% as.integer(lines$pair_id)),
                    integer(1))
  x <- as.numeric(t03b$grid10_x_km) * 1000
  y <- as.numeric(t03b$grid10_y_km) * 1000
  d_km <- rep(NA_real_, nrow(t03b))
  if (crs_ok && nrow(t03b) > 0 && nrow(lines) > 0 && !anyNA(c(x, y))) {
    pts <- sf::st_sfc(lapply(seq_along(x), function(i) sf::st_point(c(x[i], y[i]))),
                      crs = sf::st_crs(paths))
    dm <- matrix(as.numeric(sf::st_distance(pts, sf::st_geometry(lines))),
                 nrow = length(pts))
    lp <- as.integer(lines$pair_id)
    d_km <- vapply(seq_along(own), function(i) {
      j <- which(lp %in% own[[i]])
      if (length(j) == 0) NA_real_ else min(dm[i, j]) / 1000
    }, numeric(1))
  }
  unknown <- sum(!unlist(lk) %in% nm13)
  dup <- sum(duplicated(nm13))
  bad_edges <- sum(n_found != as.integer(t03b$n_edges))
  no_path <- sum(is.na(d_km))
  list(d_km = d_km, unknown = unknown, dup = dup, bad_edges = bad_edges,
       no_path = no_path, crs_ok = crs_ok,
       ok = crs_ok && nrow(t03b) > 0 && unknown == 0 && dup == 0 &&
         bad_edges == 0 && no_path == 0)
}

# The row of tbl_21 for R13 (ro1): the count above off_km, the bands and the
# maximum. pass: the guards of map_r13_distances(). No value of a single
# pinch point other than the maximum.
map_r13_row <- function(r, off_km = MAP_R13_OFF_KM, bands = MAP_R13_BANDS_KM) {
  d <- r$d_km
  ok_d <- d[!is.na(d)]
  b <- findInterval(ok_d, bands, left.open = TRUE)
  cnt <- tabulate(b + 1L, nbins = length(bands) + 1L)
  lab <- c(paste("at most", bands[1], "km"),
           if (length(bands) > 1)
             paste(bands[-length(bands)], "to", bands[-1], "km"),
           paste("above", bands[length(bands)], "km"))
  value <- paste0(
    length(d), " pinch points; ", sum(ok_d > off_km), " more than ", off_km,
    " km from the line (", paste(paste0(lab, ": ", cnt), collapse = "; "),
    "); the maximum ",
    if (length(ok_d)) paste(site_fmt_values(max(ok_d)), "km") else "none",
    "; ", r$no_path, " with no drawn edge path; ", r$unknown,
    " link names not in tbl_13; ", r$bad_edges, " not n_edges")
  data.frame(
    group = "pinch points",
    check = paste0("R13 (Decision 29 point 4; r1, ro1 of task 20.5): the ",
                   "pinch points whose mark (the centre of the 10 km cell) ",
                   "is more than ", off_km, " km from the nearest drawn edge ",
                   "path of their links (EPSG:7755); no mark moves; each ",
                   "pinch point has its edge paths of tbl_13 and a distance"),
    value = value, pass = isTRUE(r$ok), stringsAsFactors = FALSE)
}

# The hand-made case of R13 (made-up lines and cells in EPSG:7755). Returns
# a data frame: check, pass.
map_self_test_r13 <- function() {
  x0 <- 4e6; y0 <- 3e6
  ln <- function(xy) sf::st_linestring(matrix(xy, ncol = 2, byrow = TRUE))
  paths <- sf::st_sf(
    pair_id = c(1L, 2L, 3L),
    geometry = sf::st_sfc(ln(c(x0, y0, x0 + 2e4, y0)),
                          ln(c(x0 + 2e4, y0, x0 + 2e4, y0 + 2e4)),
                          ln(c(x0, y0 + 5000, x0 + 2e4, y0 + 5000)),
                          crs = CRS_ANALYSIS))
  t13 <- data.frame(pair_id = c("1", "2", "3"),
                    link_role = c("edge", "edge", "parallel"),
                    from_name = c("A", "B", "A"), to_name = c("B", "C", "C"),
                    stringsAsFactors = FALSE)
  # s1 0.3 km from A - B; s2 4 km from A - B (5 km from B - C); s3 1.2 km
  # from B - C (0.1 km from the parallel link A - C, which the map does not
  # draw); s4 6 km from A - B.
  t03b <- data.frame(
    site_id = c("1", "2", "3", "4"),
    links = c("A - B", "A - B; B - C", "A - C; B - C", "A - B"),
    n_edges = c("1", "2", "1", "1"),
    grid10_x_km = as.character((x0 + c(5000, 15000, 18800, 10000)) / 1000),
    grid10_y_km = as.character((y0 + c(300, 4000, 5100, -6000)) / 1000),
    stringsAsFactors = FALSE)
  r <- map_r13_distances(t03b, t13, paths, edge_roles = "edge")
  row <- map_r13_row(r, off_km = 0.5, bands = c(0.5, 2, 5))
  bad1 <- t03b; bad1$links[1] <- "A - Z"
  bad2 <- t03b; bad2$n_edges[1] <- "2"
  bad3 <- t03b; bad3$links[4] <- "A - C"; bad3$n_edges[4] <- "0"
  r1 <- map_r13_distances(bad1, t13, paths, edge_roles = "edge")
  r2 <- map_r13_distances(bad2, t13, paths, edge_roles = "edge")
  r3 <- map_r13_distances(bad3, t13, paths, edge_roles = "edge")
  r4 <- map_r13_distances(t03b, t13, sf::st_transform(paths, 4326),
                          edge_roles = "edge")
  want <- paste0("4 pinch points; 3 more than 0.5 km from the line (at most ",
                 "0.5 km: 1; 0.5 to 2 km: 1; 2 to 5 km: 1; above 5 km: 1); ",
                 "the maximum 6 km; 0 with no drawn edge path; 0 link names ",
                 "not in tbl_13; 0 not n_edges")
  chk <- list(
    "R13: the distance to the nearest drawn edge path of the links (a parallel link is not drawn); the bands and the count above 0.5 km" =
      isTRUE(r$ok) && isTRUE(all.equal(r$d_km, c(0.3, 4, 1.2, 6))),
    "R13: a link name that is not in tbl_13, and a count of edge paths that is not n_edges, are found" =
      !r1$ok && r1$unknown == 1L && !r2$ok && r2$bad_edges == 1L,
    "R13: a pinch point with no drawn edge path, and paths in another CRS, are found" =
      !r3$ok && r3$no_path == 1L && !r4$ok && !r4$crs_ok,
    "R13: the row of tbl_21 holds the counts, the bands and the maximum only; it passes" =
      identical(row$value, want) && isTRUE(row$pass) &&
      !isTRUE(map_r13_row(r1)$pass)
  )
  data.frame(check = names(chk),
             pass = vapply(chk, function(v) isTRUE(v), logical(1)),
             stringsAsFactors = FALSE, row.names = NULL)
}
