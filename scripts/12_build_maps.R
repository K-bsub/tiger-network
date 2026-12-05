# =============================================================================
# 12_build_maps.R  [STAGE 4 — THE STORY SITE, Weeks 19-20]
# The interactive figures of Decision 29 (2026-11-26): for each figure of
# SITE_MAPS, a self-contained HTML file site/widgets/<the stem of its PNG
# file>.html (nm1 of task 19.2), shown in a frame of its page (Decision 28
# R8; fr1). The PNG files stay the record in the repository (Decision 28 P1).
# This script writes no page and no file outside site/widgets/ (and, from
# task 19.4, its QA table).
#
# Decision 29: A1; B1; P4 with P4a; N1; S3 with Sf1; G2; C2; Q2; H3; T2; Z2;
#   D1; K1; the readings R11 and R13.
# Process choices of task 19.2 (2026-11-26): mt1, ch1, bm1, zm1, sc1, nm1,
#   lv1, fg1, fr1, hv1, rd1, ht1, sz1, vy1, ck1, rv1, ts1.
#
# STEPS:
#   STEP 19.1 (task 19.3)  the hand-made case (map_self_test()); the guards;
#              fig_01: the chart (ggiraph, ch1) from
#              tbl_01_reserve_growth.csv; fig_02: the map (leaflet, mt1 and
#              fg1) from the reserve layer and the state layer (tier T0), one
#              layer for each census round; for the map, the check K1 (i) of
#              Decision 29 point 13 on the widget object; the save of each
#              file (self-contained; the size limit of sz1; a write only if
#              the bytes change)
#   STEP 19.2 (task 19.4)  the QA of the saved files by a second path: K1
#              (ii) on the JSON of each file (the map_qa_* functions; the
#              hand-made case map_qa_self_test() first): for each file one
#              widget, self-contained, the size; for fig_02 each point
#              against the vertices of the two layers, the calls (no other
#              layer), the bounds, the zoom, the features of each layer,
#              the rounds, the hover texts and the colours against the
#              source (fs2); for fig_01 the bars and the hover texts
#              against tbl_01 and no geometry; no decimal degree in a text
#              -> outputs/tables/tbl_21_map_qa.csv (with the MD5 of each
#              file, for check l of STEP 18.2), then a stop if a check
#              fails
#              (2026-11-28, sp1 of task 20.1: STEP 19.2 keeps its checks,
#              but STEP 20.4 writes tbl_21 with its rows and stops if a
#              check fails. ec1: a check of the line of the census caveat in
#              the legend of fig_02.)
#   STEP 20.1 (task 20.2)  the map of fig_03 (Decision 29 points 3 and 4;
#              the process choices of task 20.1): the hand-made case
#              (map_self_test_fig03()); the guards; the read list of rg1
#              (map_reader()); the reserves (ro1; the fill of the PNG
#              file: cf2 of task 20.2), the 73 edge paths
#              of the baseline layer as built (P4a), the node marks at the
#              point of pinch_node_points() and the pinch points at the
#              centre of their 10 km cell with its outline, one mark for
#              each cell (N1, pm1); the legend (lg2), the check boxes (lc2),
#              the panes (pn1); K1 (i) with a list of allowed points for each
#              pane (kp1); the save
#   STEP 20.2 (task 20.3)  the maps of fig_04, fig_05 and fig_06 (Decision 29
#              points 5, 6 and 9; lv1: two maps for fig_04 and fig_05): the
#              hand-made case (map_self_test_cells()); the guards; the read
#              lists of rg1; the 6,969 model cells from their cell index
#              (Sf1) with the class and the value (fig_04, fig_05) or the
#              Gi* class (fig_06) in the colours of the PNG files (cc1; co1
#              of task 20.3), the hatch of the cells outside the training
#              range (H3, ht1), the reserve outlines and the state lines; the
#              legends (lg2); the guards against the captions (vy1; ca1 of
#              task 20.3: the area range of the cells); K1 (i) by pane (kp1);
#              the saves
#   STEP 20.3 (task 20.4)  the maps of fig_07 and fig_08 (Decision 29 points
#              3, 7, 8 and 9): the hand-made case (map_self_test_fig78());
#              the guards; the read lists of rg1; fig_07: the model cells
#              with the class of the phase-1 current of main by rank (FC1;
#              no value), the hatch and the 97 Stage-2 paths (cyan on a
#              casing); fig_08: the 94 paths of main through the cell
#              centres (the guard of Q2), the 97 Stage-2 paths (grey dashes)
#              and the hatch (its outline with the hover of the hatch); the
#              check boxes of the paths (lc2); the legends; the guards
#              against the captions (vy1; nz1 of task 20.4); K1 (i) by pane;
#              the saves
#   STEP 20.4 (tasks 20.2-20.4)  the QA of the new map files by a second path
#              (sp1; the hand-made case map_qa_self_test_fig03() first): for
#              fig_03 K1 (ii) by pane, the panes, the layers, each path, node
#              mark, 10 km cell and pinch-point mark against the inputs read
#              again (own code: map_qa_fig03_expect()), the hover texts, the
#              check boxes and the legend; the vertices of the two reserve
#              layers (ro1); (task 20.3; map_qa_self_test_cells() first)
#              for fig_04-fig_06 K1 (ii) by pane, the panes, the layers, each
#              cell against its corners, its colour and its hover text (own
#              code: map_qa_cells_expect(); the colours of fig_05 by ggplot2
#              itself), no cell id in a file, the hatch and the legend;
#              (task 20.4; map_qa_self_test_fig78() first) for fig_07 and
#              fig_08 the cells and their classes (own rank code), each path
#              by its pair against the layer, the cell centres of the paths
#              of main, the hover values against tbl_19, the check boxes;
#              (task 20.5; map_self_test_r13() first) R13 for fig_03: the
#              count of the pinch points whose mark is more than
#              MAP_R13_OFF_KM from the nearest drawn edge path of their
#              links (r1; one row, ro1) ->
#              outputs/tables/tbl_21_map_qa.csv (the rows of STEPs 19.2 and
#              20.4), then a stop if a check fails
#
# RUN (sc1 of task 19.2): in a NEW R session with tiger-network.Rproj open
# (the .Rprofile pins PROJ_LIB; a fresh session avoids the PROJ clash):
#   source("scripts/11_build_site.R")   # STEP 18.1: the site files
#   source("scripts/12_build_maps.R")   # this script
# then in the RStudio Terminal, from the root of the repository:
#   quarto render site
# then source scripts/11_build_site.R again (STEP 18.2, the QA of the
# render; its check l reads tbl_21_map_qa.csv of STEP 20.4). The first run
# that writes tbl_21: see the NOTE of STEP 20.4 (one more render). A file is
# written only if its bytes change, so a second run changes no time stamp.
# A PUSH TO main THAT CHANGES site/** DEPLOYS THE SITE (Decision 28 d1).
# Commit site/ only after the QA of STEP 20.4 and of STEP 18.2 passes.
#
# SENSITIVE DATA (docs/sensitive-data-policy.md; Decision 29): fig_01 and
# fig_02 are tier T0. The script reads the tables of SITE_VARS_TABLES and
# the two layers of MAP_FIG02_LAYERS under data/processed/; it reads no tiger
# record, no model layer and no Gi* layer. The console shows names, counts
# and TRUE/FALSE only.
# (2026-11-28, task 20.2) fig_03: the files of MAP_FIG03_FILES only (rg1).
# The map file holds the Stage-2 paths as built, each vertex the centre of a
# 1 km cell (Decision 29 P4a: a reader with a road map can find a modelled
# road crossing to about 1 km); each pinch point is the 10 km cell of
# tbl_03b, and no 1 km crossing is read. Each path and pinch point is
# labelled "modelled, not observed".
# (2026-11-28, task 20.3) fig_04-fig_06: the files of MAP_FIG45_FILES and
# MAP_FIG06_FILES only (rg1). The map files hold the 0.2 degree model cells
# (tier T1) with the class and the value, or the Gi* class of the
# effort_inat Gi*; no cell id, rank, covariate, presence or background
# field, Gi* value or p-value (Decision 29 points 5 and 6). The script reads
# no tiger Gi* layer, no tiger record and no model file.
# (2026-11-29, task 20.4) fig_07 and fig_08: the files of MAP_FIG07_FILES
# and MAP_FIG08_FILES only (rg1). fig_07 holds the model cells with the
# class of the current by rank (no value); both maps hold the 97 Stage-2
# paths as built (each vertex a centre of a 1 km cell; P4a) and fig_08 the
# 94 paths of main through the centres of the 0.2 degree cells (Q2). Each
# path is labelled "modelled, not observed".
# (2026-11-29, task 20.5) R13: STEP 20.4 computes the distance from the
# centre of the 10 km cell of each pinch point to the drawn edge paths, from
# the files that it reads for fig_03. The distances stay in the session; the
# console and tbl_21 hold the count, the bands and the maximum only.
#
# INPUTS:  outputs/tables/tbl_01_reserve_growth.csv; tbl_02_regional_rollup.csv
#          and tbl_07_census_join_check.csv (the values of the captions, to
#          check that the chart and the map agree with them; mb1);
#          data/processed/stats_reserve_census_7755.gpkg and
#          boundary_states_7755.gpkg; scripts/05_growth_analysis.R (its
#          constants, parsed by map_read_constants(), not run).
#          (task 20.2) MAP_FIG03_FILES: data/processed/
#          boundary_reserves_all_7755.gpkg, boundary_states_7755.gpkg,
#          lcp_reserve_network_7755.gpkg (layer baseline),
#          resist_tiger_baseline_7755.tif (its header only: the grid);
#          outputs/tables/tbl_03_reserve_network.csv, tbl_03b_pinch_points.csv,
#          tbl_13_network_links.csv; tbl_14_pinch_variant_comparison.csv
#          (the caption); scripts/07_connectivity.R (its constants, parsed,
#          not run).
#          (task 20.3) MAP_FIG45_FILES and MAP_FIG06_FILES: data/processed/
#          sdm_prediction_cell02.csv, hot_effort_inat_cell02.csv,
#          boundary_reserves_all_7755.gpkg, boundary_states_7755.gpkg;
#          data/raw/gbif/gbif_tiger_download_doi.txt and
#          data/raw/gbif_background/background_download_doi.txt (the DOIs);
#          outputs/tables/tbl_16_sdm_counts.csv, tbl_16_sdm_prediction.csv,
#          tbl_18_gistar.csv; for the captions also tbl_00_data_audit.csv,
#          tbl_16_sdm_cv.csv, tbl_16_sdm_sensitivity.csv and
#          tbl_16_sdm_reserve_check.csv.
#          (task 20.4) MAP_FIG07_FILES and MAP_FIG08_FILES: data/processed/
#          circ_current_main_phase1_cell02.csv, sdm_prediction_cell02.csv
#          (the flag of the hatch), lcp_reserve_network_7755.gpkg (layer
#          baseline), lcp_sdm_network_7755.gpkg (layer main_phase1), the
#          reserve and state layers, the two DOI files;
#          outputs/tables/tbl_19_sdmres_compare.csv, tbl_19_sdmres_qa.csv;
#          for the captions also tbl_19_sdmres_compare_summary.csv and
#          tbl_19_sdmres_pairs.csv.
# OUTPUTS: site/widgets/fig_01_growth_ranking.html,
#          site/widgets/fig_02_growth_animation.html and (task 20.2)
#          site/widgets/fig_03_reserve_network.html and (task 20.3)
#          fig_04_suitability_classes.html, fig_05_suitability_value.html,
#          fig_06_effort_gistar.html and (task 20.4) fig_07_sdm_current.html,
#          fig_08_sdm_paths.html (committed with the site, after the QA);
#          outputs/tables/tbl_21_map_qa.csv.
# =============================================================================

suppressPackageStartupMessages({
  library(here)
  library(sf)
  library(ggplot2)    # theme_tiger of scripts/05 calls ggplot2 by name
  library(ggiraph)
  library(leaflet)
  library(htmlwidgets)
})

source(here("R", "00_config.R"))
source(here("R", "00_functions_io.R"))         # read_vec()
source(here("R", "00_functions_sensitive.R"))  # assert_publishable_table()
source(here("R", "00_functions_site.R"))       # site_read_table(), site_fmt_values()
source(here("R", "00_functions_pinch.R"))      # pinch_node_points() (task 20.2)
source(here("R", "00_functions_fig.R"))        # fig_class_labels(), fig_quad_area_km2() (task 20.3)
source(here("R", "00_functions_sdm.R"))        # SDM_ID_BASE (task 20.3)
source(here("R", "00_functions_map.R"))

options(width = 120)
rule <- function(txt) cat("\n", strrep("=", 78), "\n", txt, "\n",
                          strrep("=", 78), "\n", sep = "")

# A named list of TRUE/FALSE: print the count; stop with the names that fail.
run_guards <- function(chk, label) {
  pass <- vapply(chk, isTRUE, logical(1))
  cat(label, ": ", sum(pass), " of ", length(pass), " pass\n", sep = "")
  if (!all(pass)) {
    stop(label, " failed:\n  - ",
         paste(names(chk)[!pass], collapse = "\n  - "), call. = FALSE)
  }
  invisible(TRUE)
}
fmt_n <- function(x) format(x, big.mark = ",", scientific = FALSE)

# ==============================================================================
# STEP 19.1 — the chart of fig_01 and the map of fig_02 (task 19.3)
# ==============================================================================
rule("STEP 19.1 — the chart of fig_01 and the map of fig_02 (task 19.3)")

# ---- The hand-made case first ------------------------------------------------------
st <- map_self_test()
print(st, right = FALSE, row.names = FALSE)
if (!all(st$pass)) {
  stop("The hand-made case of STEP 19.1 failed; no file was written.",
       call. = FALSE)
}

# ---- The guards --------------------------------------------------------------------
run_guards(map_check_config(), "MAP_* settings")
f01_name <- "fig_01_growth_ranking"
f02_name <- "fig_02_growth_animation"
src_t01 <- file.path(DIR_TABLES, paste0(MAP_FIG01_TABLE, ".csv"))
src_cap <- file.path(DIR_TABLES, paste0(SITE_VARS_TABLES, ".csv"))
names(src_cap) <- names(SITE_VARS_TABLES)
src_lay <- file.path(DIR_PROCESSED, MAP_FIG02_LAYERS)
names(src_lay) <- names(MAP_FIG02_LAYERS)
norm <- function(p) tolower(normalizePath(p, winslash = "/", mustWork = FALSE))
run_guards(list(
  "pandoc is available to rmarkdown (mt1)" = rmarkdown::pandoc_available(),
  "tbl_01_reserve_growth.csv is in outputs/tables/" = file.exists(src_t01),
  "the tables of the captions are in outputs/tables/; tbl_01 is the same file (mb1)" =
    all(file.exists(src_cap)) &&
    identical(MAP_FIG01_TABLE, SITE_VARS_TABLES[["t01"]]),
  "the two layers of fig_02 are in data/processed/" =
    all(file.exists(src_lay)),
  "scripts/05_growth_analysis.R exists (its constants)" =
    file.exists(MAP_GROWTH_SCRIPT),
  "SITE_MAPS holds the two files of this STEP" =
    all(paste0(c(f01_name, f02_name), ".html") %in% SITE_MAPS$file),
  "the output folder is site/widgets/" =
    identical(norm(MAP_OUT_DIR), norm(file.path(DIR_SITE, SITE_WIDGET_DIR)))
), "STEP 19.1 guards")
cat("versions: pandoc ", format(rmarkdown::pandoc_version()),
    " | leaflet ", format(utils::packageVersion("leaflet")),
    " | ggiraph ", format(utils::packageVersion("ggiraph")),
    " | gdtools ", format(utils::packageVersion("gdtools")),
    " | htmlwidgets ", format(utils::packageVersion("htmlwidgets")), "\n",
    sep = "")

k <- map_read_constants(MAP_GROWTH_SCRIPT, MAP_GROWTH_NAMES)
cat("constants read from scripts/05 (parsed, not run):", length(k), "of",
    length(MAP_GROWTH_NAMES), "\n")
run_guards(list(
  "RANK_METRIC of scripts/05 is SITE_VARS_METRIC (the numbers of the captions)" =
    identical(k$RANK_METRIC, SITE_VARS_METRIC)
), "constants")

# ---- fig_01: the chart (ch1) -----------------------------------------------------------
cat("\n--- fig_01: the chart ---\n")
t01 <- site_read_table(src_t01)
need <- unique(c("unit_id", "unit_name", "landscape_complex",
                 k$RANK_METRIC, MAP_FIG01_HOVER))
miss <- setdiff(need, names(t01))
if (length(miss) > 0) {
  stop("tbl_01_reserve_growth.csv has no column(s): ",
       paste(miss, collapse = ", "), call. = FALSE)
}
assert_publishable_table(t01, name = MAP_FIG01_TABLE)
# The values of the captions, as STEP 18.1 of scripts/11 writes them to
# site/_variables.yml (mb1): the chart and the map must agree with them.
vars_cap <- site_vars_growth(t01, site_read_table(src_cap[["t02"]]),
                             site_read_table(src_cap[["t07"]]))
d1 <- map_fig01_data(t01, k)
ch <- map_fig01_chart(d1, k, f01_name)
tip_fields <- setdiff(MAP_FIG01_HOVER, "unit_name")
run_guards(list(
  "one bar for each reserve with a value of RANK_METRIC" =
    d1$n_ranked == sum(!is.na(t01[[k$RANK_METRIC]])),
  "the bars and the reserves not ranked are the rows of tbl_01" =
    d1$n_ranked + d1$n_not_ranked == nrow(t01),
  "a hover text for each bar, with each field of MAP_FIG01_HOVER" =
    length(d1$ranked$tip) == d1$n_ranked &&
    all(vapply(tip_fields, function(f) {
      all(grepl(paste0("<br>", map_field_label(f), ": "), d1$ranked$tip,
                fixed = TRUE))   # hl2 (2026-12-05): the label of the field
    }, logical(1))),
  "no decimal degree in a hover text" = all(map_text_ok(d1$ranked$tip)),
  "the counts and the reserves with no panel are those of the caption (mb1)" =
    identical(vars_cap[["fig01.n_ranked"]], fmt_n(d1$n_ranked)) &&
    identical(vars_cap[["fig01.n_not_ranked"]], fmt_n(d1$n_not_ranked)) &&
    identical(vars_cap[["fig01.no_panel"]],
              if (length(d1$no_panel) == 0) "none" else
                paste(d1$no_panel, collapse = ", ")),
  "the widget is a girafe chart with the fixed id of its file" =
    inherits(ch$widget, "girafe") &&
    identical(ch$widget$elementId, f01_name)
), "fig_01 checks")
f01 <- file.path(MAP_OUT_DIR, paste0(f01_name, ".html"))
s01 <- map_save_widget(ch$widget, f01, MAP_FIG01_TITLE, background = k$PAPER)
cat("bars:", d1$n_ranked, "| not ranked:", d1$n_not_ranked, "| panels:",
    d1$n_facets, "| SVG", MAP_FIG01_WIDTH_IN, "x", round(ch$height_in, 2),
    "in\n")
cat("panels:", paste(d1$facets, collapse = " | "), "\n")
cat("not ranked, no panel:", if (length(d1$no_panel) == 0) "none" else
      paste(d1$no_panel, collapse = ", "), "\n")
cat(basename(f01), ":", s01$status, ",", fmt_n(s01$bytes), "bytes\n")

# ---- fig_02: the map (mt1, fg1) ----------------------------------------------------------
cat("\n--- fig_02: the map ---\n")
res_all <- read_vec(src_lay[["reserves"]])
states  <- read_vec(src_lay[["states"]])
need2 <- c("unit_id", "unit_name", "state", "geometry_present",
           paste0("pop_", MAP_FIG02_ROUNDS))
miss2 <- setdiff(need2, names(res_all))
if (length(miss2) > 0) {
  stop(basename(src_lay[["reserves"]]), " has no field(s): ",
       paste(miss2, collapse = ", "), call. = FALSE)
}
has <- as.logical(res_all$geometry_present) & !sf::st_is_empty(res_all)
absent <- sort(res_all$unit_name[!has])
res <- sf::st_transform(res_all[has, c("unit_id", "unit_name", "state",
                                       paste0("pop_", MAP_FIG02_ROUNDS))],
                        CRS_WGS84)
sf::st_geometry(res) <- map_round_sfc(sf::st_geometry(res))
st4 <- map_round_sfc(sf::st_geometry(sf::st_transform(states, CRS_WGS84)))
assert_no_raw_points(res)
mp <- map_fig02_map(res, st4, k, f02_name)
cat("reserves read:", nrow(res_all), "| with a polygon:", nrow(res),
    "| not drawn (no polygon):", paste(absent, collapse = ", "), "\n")
run_guards(list(
  "the reserves with no polygon are fig02.not_drawn of the caption (tbl_07; mb1)" =
    identical(vars_cap[["fig02.not_drawn"]],
              if (length(absent) == 0) "none" else
                paste(sort(absent, method = "radix"), collapse = ", ")) &&
    identical(vars_cap[["fig02.n_not_drawn"]], fmt_n(length(absent))),
  "the map holds no text box: no addControl call (mb1)" =
    !any(vapply(mp$widget$x$calls, function(cl) identical(cl$method, "addControl"),
                logical(1))),
  "the legend heading holds the title; the attribution line holds the sources (T2)" =
    any(grepl(MAP_FIG02_TITLE, mp$texts, fixed = TRUE)) &&
    MAP_FIG02_SOURCES %in% mp$texts,
  "the legend heading holds the line of the census caveat (ec1 of task 20.1)" =
    any(grepl(htmltools::htmlEscape(MAP_FIG02_CAVEAT), mp$texts, fixed = TRUE))
), "fig_02 page text (mb1)")
cat("vertices (rounded, unique): reserves", fmt_n(length(map_sfc_keys(res))),
    "| states", fmt_n(length(map_sfc_keys(st4))), "\n")
run_guards(map_check_leaflet(mp$widget, mp$keys, mp$bounds, mp$methods,
                             mp$texts),
           "fig_02 K1 (i) (Decision 29 point 13)")
calls <- mp$widget$x$calls
polys <- Filter(function(cl) identical(cl$method, "addPolygons"), calls)
hook <- mp$widget$jsHooks$render[[1]]$data
lc <- Filter(function(cl) identical(cl$method, "addLayersControl"), calls)
class_ok <- vapply(MAP_FIG02_ROUNDS, function(yr) {
  pop <- suppressWarnings(as.numeric(res[[paste0("pop_", yr)]]))
  cls <- as.character(map_bin_pop(pop, k$POP_BREAKS, k$POP_LABELS))
  all(cls[is.na(pop)] == "No estimate") &&
    all(cls[!is.na(pop) & pop == 0] == k$POP_LABELS[1]) &&
    !any(cls[!is.na(pop)] == "No estimate")
}, logical(1))
run_guards(list(
  "two layers: the state lines, then the reserve outlines once, with the unit_id of each (fs2)" =
    length(polys) == 2L && is.null(polys[[1]]$args[[2]]) &&
    identical(as.character(unlist(polys[[2]]$args[[2]])),
              as.character(res$unit_id)),
  "a colour and a hover text for each reserve in each round (fs2)" =
    setequal(names(hook$fill), as.character(MAP_FIG02_ROUNDS)) &&
    setequal(names(hook$tip), as.character(MAP_FIG02_ROUNDS)) &&
    all(lengths(hook$fill) == nrow(res)) && all(lengths(hook$tip) == nrow(res)),
  "the layer shows the colours and the labels of the round MAP_FIG02_FIRST (fs2)" =
    identical(unlist(polys[[2]]$args[[4]]$fillColor),
              unlist(hook$fill[[as.character(MAP_FIG02_FIRST)]])) &&
    identical(as.character(unlist(polys[[2]]$args[[5]])),
              unlist(hook$tip[[as.character(MAP_FIG02_FIRST)]])),
  "the radio buttons list the round MAP_FIG02_FIRST first" =
    length(lc) == 1L &&
    identical(as.character(lc[[1]]$args[[1]][1]), as.character(MAP_FIG02_FIRST)),
  "each round: NA is 'No estimate', a real 0 is the first class" =
    all(class_ok),
  "each round: the classes count each reserve with a polygon once" =
    all(vapply(mp$classes, sum, numeric(1)) == nrow(res))
), "fig_02 checks")
cls_tab <- do.call(rbind, lapply(mp$classes, function(t) as.integer(t)))
colnames(cls_tab) <- names(mp$classes[[1]])
cat("reserves by class and round (counts):\n")
print(cls_tab[as.character(MAP_FIG02_ROUNDS), , drop = FALSE])
f02 <- file.path(MAP_OUT_DIR, paste0(f02_name, ".html"))
s02 <- map_save_widget(mp$widget, f02, MAP_FIG02_TITLE)
cat(basename(f02), ":", s02$status, ",", fmt_n(s02$bytes), "bytes",
    "| the maximum zoom:", MAP_MAX_ZOOM[[f02_name]], "\n")

# ---- Summary of STEP 19.1 ----------------------------------------------------------------
n_written <- sum(c(s01$status, s02$status) == "written")
cat("\nfiles written in this run:", n_written, "of 2 (a file that is the",
    "same is not written)\n")
rule("STEP 19.1 done.")

# ==============================================================================
rule("STEP 19.2 — the QA of the saved files, by a second path (K1 (ii); task 19.4)")
# Each saved file is read again (map_qa_read(): the JSON of the widget in
# the file), and the source layers and tbl_01 are read again. No object of
# STEP 19.1 is used but the constants of scripts/05 (the colours and the
# breaks of the source). The QA table holds counts, names, TRUE/FALSE and
# the MD5 of each file; no coordinate.
mqst <- map_qa_self_test()
print(mqst, right = FALSE, row.names = FALSE)
if (!all(mqst$pass)) {
  stop("The hand-made case of STEP 19.2 failed; no QA table was written.",
       call. = FALSE)
}
qa <- data.frame(file = "test case", group = "test case",
                 check = c(paste("STEP 19.1:", map_self_test()$check),
                           paste("STEP 19.2:", mqst$check)),
                 value = "pass", stringsAsFactors = FALSE)
qa$pass <- c(map_self_test()$pass, mqst$pass)
qa$value[!qa$pass] <- "fail"
add_file <- function(q, file) {
  rbind(qa, data.frame(file = file, q[, c("group", "check", "value", "pass")],
                       stringsAsFactors = FALSE))
}
# fig_01: the chart (no geometry; the bars and the hover texts against
# tbl_01).
t01_qa <- site_read_table(src_t01)
qa <- add_file(map_qa_chart(map_qa_read(f01), f01_name, t01_qa,
                            SITE_VARS_METRIC), basename(f01))
# fig_02: the map (each point against the vertices of the two layers; the
# layers, the rounds, the hover texts and the colours against the source).
res_qa <- read_vec(src_lay[["reserves"]])
states_qa <- read_vec(src_lay[["states"]])
has_qa <- as.logical(res_qa$geometry_present) & !sf::st_is_empty(res_qa)
allowed_qa <- unique(c(map_qa_keys(res_qa[has_qa, ]), map_qa_keys(states_qa)))
rd02 <- map_qa_read(f02)
qa <- add_file(rbind(map_qa_leaflet(rd02, f02_name, allowed_qa,
                                    MAP_QA_METHODS[[f02_name]]),
                     map_qa_fig02(rd02, res_qa, states_qa, k)),
               basename(f02))
# Print the rows of the files of STEP 19.2. (2026-11-28, sp1 of task 20.1:
# STEP 19.2 does not write tbl_21 and does not stop; STEP 20.4 writes the
# table with these rows and its own, then stops if a check fails.)
print_qa_files <- function(qa, files) {
  for (fl in files) {
    q <- qa[qa$file == fl, ]
    cat("\n", fl, "\n", sep = "")
    cat(sprintf("  %-5s  %-12s  %s [%s]\n", ifelse(q$pass, "TRUE", "FALSE"),
                q$group, q$check, q$value), sep = "")
  }
}
print_qa_files(qa, unique(qa$file[qa$group != "test case"]))
n_192 <- nrow(qa)
cat("\nQA of STEP 19.2: ", sum(qa$pass), " of ", nrow(qa), " pass (",
    sum(qa$group == "test case"), " of them hand-made checks). STEP 20.4 ",
    "writes the table.\n", sep = "")
rule("STEP 19.2 done (the rows go into tbl_21 with STEP 20.4).")

# ==============================================================================
# STEP 20.1 — the map of fig_03 (task 20.2)
# ==============================================================================
# Decision 29 points 3 and 4 (P4a, N1, R13); the process choices of task 20.1
# (ro1, oh1, hf1, tx1, lg2, mk1, pm1, lc2, pn1, rn1, cc1, rg1, kp1) and of
# task 20.2 (cf2, fo1, oh2: the reserves have the fill of the PNG file and
# the hover on the whole reserve; so1, cv1, rd1: no change). The map
# reads only the files of MAP_FIG03_FILES (rg1): the reserve layer (ro1), the
# state layer, the Stage-2 baseline layer of the paths, the header of the
# analysis grid (the 10 km grid of Decision 20 p1), tbl_03, tbl_03b and
# tbl_13. It reads no 1 km crossing: each pinch point is the 10 km cell of
# tbl_03b. The colours are the constants of scripts/07 STEP 12.7 (parsed,
# not run; cc1).
rule("STEP 20.1 — the map of fig_03 (task 20.2)")
st20 <- map_self_test_fig03()
print(st20, right = FALSE, row.names = FALSE)
if (!all(st20$pass)) {
  stop("The hand-made case of STEP 20.1 failed; no file was written.",
       call. = FALSE)
}
f03_name <- "fig_03_reserve_network"
mk_names <- unique(stats::na.omit(c(MAP_FIG03_MARKS$fill, MAP_FIG03_MARKS$colour,
                                    MAP_FIG03_PATH_STYLE$colour,
                                    MAP_FIG03_RESERVE_FILL)))
run_guards(list(
  "SITE_MAPS holds the file of this STEP" =
    paste0(f03_name, ".html") %in% SITE_MAPS$file,
  "the inputs of fig_03 exist (MAP_FIG03_FILES)" =
    all(file.exists(MAP_FIG03_FILES)),
  "scripts/07_connectivity.R exists (its constants; cc1)" =
    file.exists(MAP_CONNECT_SCRIPT),
  "MAP_QA_METHODS and MAP_MAX_ZOOM hold fig_03" =
    f03_name %in% names(MAP_QA_METHODS) && f03_name %in% names(MAP_MAX_ZOOM),
  "each colour of MAP_FIG03_MARKS, MAP_FIG03_PATH_STYLE and MAP_FIG03_RESERVE_FILL is a name of MAP_CONNECT_NAMES" =
    all(mk_names %in% MAP_CONNECT_NAMES),
  "each pane of MAP_FIG03_MARKS is in MAP_PANES (pn1)" =
    all(MAP_FIG03_MARKS$pane %in% names(MAP_PANES)),
  "no input of fig_03 is a tiger record, a tiger surface, a tiger Gi* or the model file (rg1)" =
    !any(grepl(MAP_READ_REFUSED, basename(MAP_FIG03_FILES)))
), "STEP 20.1 guards")
k7 <- map_read_constants(MAP_CONNECT_SCRIPT, MAP_CONNECT_NAMES)
cat("constants read from scripts/07 (parsed, not run):", length(k7), "of",
    length(MAP_CONNECT_NAMES), "\n")
rd03 <- map_reader(list(fig_03 = unname(MAP_FIG03_FILES)))
res03 <- rd03$read(MAP_FIG03_FILES[["reserves"]], "fig_03")
st03  <- rd03$read(MAP_FIG03_FILES[["states"]], "fig_03")
pa03  <- rd03$read(MAP_FIG03_FILES[["paths"]], "fig_03",
                   layer = MAP_FIG03_PATH_LAYER)
gr03  <- rd03$read(MAP_FIG03_FILES[["grid"]], "fig_03")
t03   <- rd03$read(MAP_FIG03_FILES[["t03"]], "fig_03")
t03b  <- rd03$read(MAP_FIG03_FILES[["t03b"]], "fig_03")
t13   <- rd03$read(MAP_FIG03_FILES[["t13"]], "fig_03")
assert_publishable_table(t03, name = "tbl_03_reserve_network.csv")
assert_publishable_table(t13, name = "tbl_13_network_links.csv")
d03 <- map_fig03_data(res03, st03, pa03, gr03, t03, t03b, t13)
mp03 <- map_fig03_map(d03, k, k7, f03_name)
cat("reserves (outlines):", d03$n$reserves, "| nodes:", d03$n$nodes,
    "| cut nodes:", d03$n$cut, "| edge paths:", d03$n$paths,
    "(bridge links:", d03$n$bridges, ")\n")
cat("pinch points:", d03$n$pinch, "in", d03$n$cells, "cells of 10 km (cells",
    "with two or more:", d03$n$cells_two, ") | tiers 1, 2, 3:",
    paste(as.integer(d03$n$tiers), collapse = ", "), "\n")
cat("node marks by class:", paste(names(table(d03$nodes$cls)),
                                  as.integer(table(d03$nodes$cls)),
                                  sep = " ", collapse = ", "), "\n")
cat("vertices (rounded, unique): paths", fmt_n(length(mp03$keys$tn_paths)),
    "| reserves", fmt_n(length(mp03$keys$tn_reserves)), "| states",
    fmt_n(length(mp03$keys$tn_states)), "\n")
# The values of the caption (vy1), as STEP 18.1 of scripts/11 writes them:
# the map must agree with them.
v03 <- site_vars_fig03(site_read_table(src_cap[["t01"]]), t03, t03b, t13,
                       site_read_table(src_cap[["t14p"]]))
run_guards(list(
  "the counts of the map are those of the caption (vy1): nodes, reserves, paths, bridge links" =
    identical(v03[["fig03.n_nodes"]], fmt_n(d03$n$nodes)) &&
    identical(v03[["fig03.n_reserves"]], fmt_n(d03$n$reserves)) &&
    identical(v03[["fig03.n_links"]], fmt_n(d03$n$paths)) &&
    identical(v03[["fig03.n_bridges"]], fmt_n(d03$n$bridges)),
  "the counts of the map are those of the caption (vy1): pinch points, 10 km cells, cells with two" =
    identical(v03[["fig03.n_pinch"]], fmt_n(d03$n$pinch)) &&
    identical(v03[["fig03.n_cells10"]], fmt_n(d03$n$cells)) &&
    identical(v03[["fig03.n_cells10_two"]], fmt_n(d03$n$cells_two)),
  "the legend holds the title and the label of the paths and the pinch points (T2, tx1)" =
    grepl(MAP_FIG03_TITLE, mp03$legend, fixed = TRUE) &&
    grepl(MAP_LABEL_MODELLED, mp03$legend, fixed = TRUE),
  "each hover text of a path and of a 10 km cell holds the label (tx1)" =
    all(grepl(MAP_LABEL_MODELLED, c(d03$paths$tip, d03$cells$tip), fixed = TRUE)),
  "the attribution holds the sources (tx1)" = MAP_FIG03_SOURCES %in% mp03$texts
), "fig_03 checks")
run_guards(map_check_leaflet(mp03$widget, mp03$keys, mp03$bounds,
                             mp03$methods, mp03$texts),
           "fig_03 K1 (i) (Decision 29 point 13; kp1)")
cat("files read by the map (rg1):\n")
print(rd03$log(), row.names = FALSE, right = FALSE)
f03 <- file.path(MAP_OUT_DIR, paste0(f03_name, ".html"))
s03 <- map_save_widget(mp03$widget, f03, MAP_FIG03_TITLE)
cat(basename(f03), ":", s03$status, ",", fmt_n(s03$bytes), "bytes",
    "| the maximum zoom:", MAP_MAX_ZOOM[[f03_name]], "\n")
rule("STEP 20.1 done.")

# ==============================================================================
# STEP 20.2 — the maps of fig_04, fig_05 and fig_06 (task 20.3)
# ==============================================================================
# Decision 29 points 5, 6, 9 and 10 (S3 with Sf1, G2, H3, T2); the process
# choices of tasks 19.2 (lv1: two maps for fig_04 and fig_05; rd1; ht1;
# zm1), 20.1 (cc1, hf1, tx1, ec1, lg2, pn1, rg1, kp1) and 20.3 (co1, ca1,
# sr1). The maps read only the files of MAP_FIG45_FILES and MAP_FIG06_FILES
# (rg1): the prediction layer (id, value, class, flag; the rank is not
# used), the effort_inat Gi* layer (id and class only), the reserve layer,
# the state layer, the GBIF DOI files and two committed tables for the
# guards. The model cells are built again from their cell index (Sf1); the
# grid file is not read. No tiger Gi*, no tiger record and no model file.
rule("STEP 20.2 — the maps of fig_04, fig_05 and fig_06 (task 20.3)")
st22 <- map_self_test_cells()
print(st22, right = FALSE, row.names = FALSE)
if (!all(st22$pass)) {
  stop("The hand-made case of STEP 20.2 failed; no file was written.",
       call. = FALSE)
}
f45_name <- c("fig_04_suitability_classes", "fig_05_suitability_value")
f06_name <- "fig_06_effort_gistar"
f456 <- c(f45_name, f06_name)
run_guards(list(
  "SITE_MAPS holds the files of this STEP" =
    all(paste0(f456, ".html") %in% SITE_MAPS$file),
  "the inputs of fig_04-fig_06 exist (MAP_FIG45_FILES, MAP_FIG06_FILES)" =
    all(file.exists(c(MAP_FIG45_FILES, MAP_FIG06_FILES))),
  "MAP_QA_METHODS and MAP_MAX_ZOOM hold the three maps" =
    all(f456 %in% names(MAP_QA_METHODS)) && all(f456 %in% names(MAP_MAX_ZOOM)),
  "no input is a tiger record, a tiger surface, a tiger Gi* or the model file (rg1)" =
    !any(grepl(MAP_READ_REFUSED, basename(c(MAP_FIG45_FILES, MAP_FIG06_FILES)))),
  "fig_06 reads the effort_inat Gi* (Decision 26 f1; Decision 29 G2)" =
    identical(GISTAR_PUB_FIG_GISTAR, "effort_inat") &&
    !grepl("tiger", basename(MAP_FIG06_FILES[["hot"]])),
  "the colours of fig_06 name the four classes; 5 classes for fig_04 (fig_class_labels())" =
    identical(names(FIG_GISTAR_COLOURS), GISTAR_CLASSES) &&
    identical(as.integer(SDM_PUB_N_CLASSES), 5L),
  "each pane of the three maps is in MAP_PANES (pn1)" =
    all(c("tn_cells", "tn_states", "tn_reserves", "tn_hatch") %in% names(MAP_PANES))
), "STEP 20.2 guards")
rd22 <- map_reader(list(fig_04_05 = unname(MAP_FIG45_FILES),
                        fig_06 = unname(MAP_FIG06_FILES)))
pred45 <- rd22$read(MAP_FIG45_FILES[["pred"]], "fig_04_05")
res45  <- rd22$read(MAP_FIG45_FILES[["reserves"]], "fig_04_05")
st45   <- rd22$read(MAP_FIG45_FILES[["states"]], "fig_04_05")
doi_t  <- map_doi(rd22$read(MAP_FIG45_FILES[["doi_tiger"]], "fig_04_05"))
doi_m  <- map_doi(rd22$read(MAP_FIG45_FILES[["doi_mammals"]], "fig_04_05"))
t16c   <- rd22$read(MAP_FIG45_FILES[["t16c"]], "fig_04_05")
t16p   <- rd22$read(MAP_FIG45_FILES[["t16p"]], "fig_04_05")
hot06  <- rd22$read(MAP_FIG06_FILES[["hot"]], "fig_06")
res06  <- rd22$read(MAP_FIG06_FILES[["reserves"]], "fig_06")
st06   <- rd22$read(MAP_FIG06_FILES[["states"]], "fig_06")
doi_m6 <- map_doi(rd22$read(MAP_FIG06_FILES[["doi_mammals"]], "fig_06"))
t18    <- rd22$read(MAP_FIG06_FILES[["t18"]], "fig_06")
src45 <- sprintf(MAP_FIG45_SOURCES, doi_t, doi_m)
src06 <- sprintf(MAP_FIG06_SOURCES, doi_m6)
d45 <- map_fig45_data(pred45, res45, st45)
d06 <- map_fig06_data(hot06, res06, st06)
mp45 <- lapply(f45_name, function(z) map_fig45_map(d45, k, z, src45))
names(mp45) <- f45_name
mp06 <- map_fig06_map(d06, k, f06_name, src06)
cat("fig_04 and fig_05: model cells:", fmt_n(d45$n$cells), "| classes 5 to 1:",
    paste(fmt_n(as.integer(d45$n$classes)), collapse = ", "),
    "| hatched cells:", d45$n$oor, "| hatch lines:", length(d45$hatch_lines),
    "| area of a cell:", paste(d45$n$area, collapse = "-"), "km2\n")
cat("fig_06: model cells:", fmt_n(d06$n$cells), "| classes",
    paste(paste(names(d06$n$classes), fmt_n(as.integer(d06$n$classes))),
          collapse = ", "), "\n")
cat("vertices (rounded, unique): cells", fmt_n(length(d45$keys$tn_cells)),
    "| reserves", fmt_n(length(d45$keys$tn_reserves)), "| states",
    fmt_n(length(d45$keys$tn_states)), "\n")
# The values of the captions (vy1), as STEP 18.1 of scripts/11 writes them:
# the maps must agree with them. ca1: the area range of the model cells is
# SDM_CELL_AREA_KM2.
v456 <- c(site_vars_fig04(site_read_table(src_cap[["t00"]]), t16c,
                          site_read_table(src_cap[["t16v"]]),
                          site_read_table(src_cap[["t16s"]]), t16p,
                          site_read_table(src_cap[["t16r"]])),
          site_vars_fig06(site_read_table(src_cap[["t00"]]), t18))
gs <- function(b, grp, i) {
  as.numeric(t18$value[t18$gistar == GISTAR_PUB_FIG_GISTAR & t18$band == b &
                         t18$group == grp & t18$item == i])
}
b50 <- paste0("band", GISTAR_BAND_KM, "_km")
run_guards(list(
  "the model cells are those of the caption and of tbl_16_sdm_counts (vy1)" =
    identical(v456[["fig04.n_model_cells"]], fmt_n(d45$n$cells)) &&
    identical(v456[["fig06.n_model_cells"]], fmt_n(d06$n$cells)) &&
    setequal(d45$cells$id, d06$cells$id),
  "ca1: the area range of the model cells is SDM_CELL_AREA_KM2" =
    identical(as.numeric(d45$n$area), as.numeric(SDM_CELL_AREA_KM2)),
  "the class sizes are those of tbl_16_sdm_prediction.csv (Decision 25 point 3)" =
    all(vapply(SDM_PUB_N_CLASSES:1, function(z) {
      as.numeric(t16p$value[t16p$group == "class" &
                              t16p$item == paste0("class_", z, "_cells")]) ==
        sum(d45$cells$cls == z)
    }, logical(1))),
  "the hatched cells are the cells outside the training range of tbl_16_sdm_prediction.csv and of the caption (H3)" =
    identical(v456[["fig04.n_hatch"]], fmt_n(d45$n$oor)) &&
    length(d45$hatch_lines) == 3L * d45$n$oor,
  "the Gi* classes are the counts of tbl_18_gistar.csv at the main band and of the caption (G2)" =
    all(vapply(GISTAR_CLASSES, function(z) {
      gs(b50, "class", z) == sum(d06$cells$cls == z)
    }, logical(1))) &&
    identical(v456[["fig06.n_hot"]], fmt_n(sum(d06$cells$cls == "hot"))),
  "the DOIs of the DOI files are the DOIs of tbl_00 (the page and the map name the same downloads)" =
    identical(v456[["fig04.doi_tiger"]], doi_t) &&
    identical(v456[["fig04.doi_mammals"]], doi_m) && identical(doi_m, doi_m6),
  "the legends hold the title and the labels (T2, tx1, T1, ec1)" =
    all(vapply(mp45, function(z) {
      grepl(MAP_FIG45_TITLE, z$legend, fixed = TRUE) &&
        grepl(MAP_LABEL_SUITABILITY, z$legend, fixed = TRUE) &&
        grepl(htmltools::htmlEscape(MAP_FIG45_CAVEAT), z$legend, fixed = TRUE)
    }, logical(1))) &&
    grepl(htmltools::htmlEscape(MAP_FIG06_CAVEAT), mp06$legend, fixed = TRUE),
  "each hover text of a cell of fig_04 and fig_05 holds the label of Decision 25 point 6 (tx1)" =
    all(grepl(htmltools::htmlEscape(SDM_PUB_VALUE_LABEL), d45$cells$tip,
              fixed = TRUE))
), "fig_04-fig_06 checks")
mp456 <- c(mp45, stats::setNames(list(mp06), f06_name))
for (z in f456) {
  run_guards(map_check_leaflet(mp456[[z]]$widget, mp456[[z]]$keys,
                               mp456[[z]]$bounds, mp456[[z]]$methods,
                               mp456[[z]]$texts),
             paste(z, "K1 (i) (Decision 29 point 13; kp1)"))
}
cat("files read by the maps (rg1):\n")
print(rd22$log(), row.names = FALSE, right = FALSE)
f456_path <- stats::setNames(file.path(MAP_OUT_DIR, paste0(f456, ".html")), f456)
for (z in f456) {
  title <- if (z == f06_name) MAP_FIG06_TITLE else MAP_FIG45_TITLE
  s456 <- map_save_widget(mp456[[z]]$widget, f456_path[[z]], title)
  cat(basename(f456_path[[z]]), ":", s456$status, ",", fmt_n(s456$bytes),
      "bytes | the maximum zoom:", MAP_MAX_ZOOM[[z]], "\n")
}
rule("STEP 20.2 done.")

# ==============================================================================
# STEP 20.3 — the maps of fig_07 and fig_08 (task 20.4)
# ==============================================================================
# Decision 29 points 3, 7, 8, 9 and 10 (P4 with P4a, C2, Q2, H3, T2); the
# process choices of tasks 19.2, 20.1 (cc1, hf1, tx1, ec1, lg2, lc2, pn1,
# rg1, kp1), 20.3 (co1, sr1) and 20.4 (nz1). The maps read only the files of
# MAP_FIG07_FILES and MAP_FIG08_FILES (rg1): the phase-1 current of main
# (id, current), the prediction layer (the flag of the hatch only), the
# Stage-2 baseline paths, the phase-1 paths of main, the reserve layer, the
# state layer, the GBIF DOI files and tbl_19 (the hover values; nz1). The
# classes of the current are made again by sdm_rank_class() (FC1).
rule("STEP 20.3 — the maps of fig_07 and fig_08 (task 20.4)")
st23 <- map_self_test_fig78()
print(st23, right = FALSE, row.names = FALSE)
if (!all(st23$pass)) {
  stop("The hand-made case of STEP 20.3 failed; no file was written.",
       call. = FALSE)
}
f07_name <- "fig_07_sdm_current"
f08_name <- "fig_08_sdm_paths"
f78 <- c(f07_name, f08_name)
run_guards(list(
  "SITE_MAPS holds the files of this STEP" =
    all(paste0(f78, ".html") %in% SITE_MAPS$file),
  "the inputs of fig_07 and fig_08 exist (MAP_FIG07_FILES, MAP_FIG08_FILES)" =
    all(file.exists(c(MAP_FIG07_FILES, MAP_FIG08_FILES))),
  "MAP_QA_METHODS and MAP_MAX_ZOOM hold the two maps" =
    all(f78 %in% names(MAP_QA_METHODS)) && all(f78 %in% names(MAP_MAX_ZOOM)),
  "no input is a tiger record, a tiger surface, a tiger Gi* or the model file (rg1)" =
    !any(grepl(MAP_READ_REFUSED, basename(c(MAP_FIG07_FILES, MAP_FIG08_FILES)))),
  "fig_07 reads the phase-1 current of main (Decision 27 point 9, P3a)" =
    identical(SDMRES_FIG07_PHASE, "phase1") &&
    grepl("^circ_current_main_phase1_", basename(MAP_FIG07_FILES[["current"]])),
  "the colours of fig_07 and fig_08 are hex colours; 5 classes (fig_class_labels())" =
    map_hex_ok(map_hex6(c(SDMRES_FIG07_PATH_COL, SDMRES_FIG08_COLOURS))) &&
    identical(as.integer(SDMRES_FIG_N_CLASSES), 5L),
  "each pane of the two maps is in MAP_PANES (pn1)" =
    all(c("tn_cells", "tn_states", "tn_reserves", "tn_hatch", "tn_paths_sdm",
          "tn_paths") %in% names(MAP_PANES))
), "STEP 20.3 guards")
rd23 <- map_reader(list(fig_07 = unname(MAP_FIG07_FILES),
                        fig_08 = unname(MAP_FIG08_FILES)))
cur07  <- rd23$read(MAP_FIG07_FILES[["current"]], "fig_07")
pred07 <- rd23$read(MAP_FIG07_FILES[["pred"]], "fig_07")
s207   <- rd23$read(MAP_FIG07_FILES[["stage2"]], "fig_07",
                    layer = MAP_FIG78_STAGE2_LAYER)
res07  <- rd23$read(MAP_FIG07_FILES[["reserves"]], "fig_07")
st07   <- rd23$read(MAP_FIG07_FILES[["states"]], "fig_07")
doi_t7 <- map_doi(rd23$read(MAP_FIG07_FILES[["doi_tiger"]], "fig_07"))
doi_m7 <- map_doi(rd23$read(MAP_FIG07_FILES[["doi_mammals"]], "fig_07"))
t19c7  <- rd23$read(MAP_FIG07_FILES[["t19c"]], "fig_07")
t19q7  <- rd23$read(MAP_FIG07_FILES[["t19q"]], "fig_07")
sdm08  <- rd23$read(MAP_FIG08_FILES[["sdm"]], "fig_08", layer = MAP_FIG08_SDM_LAYER)
pred08 <- rd23$read(MAP_FIG08_FILES[["pred"]], "fig_08")
s208   <- rd23$read(MAP_FIG08_FILES[["stage2"]], "fig_08",
                    layer = MAP_FIG78_STAGE2_LAYER)
res08  <- rd23$read(MAP_FIG08_FILES[["reserves"]], "fig_08")
st08   <- rd23$read(MAP_FIG08_FILES[["states"]], "fig_08")
doi_t8 <- map_doi(rd23$read(MAP_FIG08_FILES[["doi_tiger"]], "fig_08"))
doi_m8 <- map_doi(rd23$read(MAP_FIG08_FILES[["doi_mammals"]], "fig_08"))
t19c8  <- rd23$read(MAP_FIG08_FILES[["t19c"]], "fig_08")
src07 <- sprintf(MAP_FIG45_SOURCES, doi_t7, doi_m7)
src08 <- sprintf(MAP_FIG45_SOURCES, doi_t8, doi_m8)
cm7 <- map_fig78_compare(t19c7)
cm8 <- map_fig78_compare(t19c8)
d07 <- map_fig07_data(cur07, pred07, s207, cm7, res07, st07)
d08 <- map_fig08_data(sdm08, pred08, s208, cm8, res08, st08)
mp07 <- map_fig78_map(d07, k, f07_name, src07)
mp08 <- map_fig78_map(d08, k, f08_name, src08)
cat("fig_07: model cells:", fmt_n(d07$n$cells), "| classes 5 to 1:",
    paste(fmt_n(as.integer(d07$n$classes)), collapse = ", "),
    "| cells with no current:", d07$n$zero, "| hatched cells:", d07$n$oor,
    "| Stage-2 paths:", d07$n$stage2, "\n")
cat("fig_08: paths of main:", d08$n$sdm, "| Stage-2 paths:", d08$n$stage2,
    "| hatched cells:", d08$n$oor, "\n")
cat("vertices (rounded, unique): Stage-2 paths", fmt_n(length(d07$keys$tn_paths)),
    "| paths of main", fmt_n(length(d08$keys$tn_paths_sdm)), "| cells",
    fmt_n(length(d07$keys$tn_cells)), "\n")
# The values of the captions (vy1), as STEP 18.1 of scripts/11 writes them.
v78 <- site_vars_fig07(t19c7, site_read_table(src_cap[["t19s"]]),
                       site_read_table(src_cap[["t19p"]]), t19q7)
n_k <- SDMRES_FIG_N_CLASSES; n_c <- d07$n$cells
run_guards(list(
  "the model cells of fig_07 are the cells of fig_04 (the prediction layer)" =
    setequal(d07$cells$id, d45$cells$id),
  "FC1: the class sizes are ceiling(j n / k) - ceiling((j - 1) n / k) (classes 5 to 1)" =
    identical(as.numeric(d07$n$classes), vapply(seq_len(n_k), function(j) {
      ceiling(j * n_c / n_k) - ceiling((j - 1) * n_c / n_k)
    }, numeric(1))),
  "nz1: the cells with no current are the count of tbl_19_sdmres_qa.csv and of the caption, all in the lowest class" =
    identical(map_no_current_count(t19q7), as.integer(d07$n$zero)) &&
    identical(v78[["fig07.n_zero"]], fmt_n(d07$n$zero)) &&
    all(d07$cells$cls[d07$cells$zero] == 1L),
  "the Stage-2 paths are the paths of the caption and of tbl_19 (main rows)" =
    identical(v78[["fig07.n_s2"]], fmt_n(d07$n$stage2)) &&
    d08$n$stage2 == d07$n$stage2,
  "the paths of main are the compared pairs of the caption (R3)" =
    identical(v78[["fig07.n_cmp"]], fmt_n(d08$n$sdm)),
  "the hatched cells are those of fig_04 and fig_05 (H3)" =
    d07$n$oor == d45$n$oor && d08$n$oor == d45$n$oor,
  "the DOIs are those of the maps of fig_04 and fig_05" =
    identical(c(doi_t7, doi_m7, doi_t8, doi_m8), c(doi_t, doi_m, doi_t, doi_m)),
  "each path holds the label \"modelled, not observed\" in its hover text (tx1)" =
    all(grepl(MAP_LABEL_MODELLED, c(d07$stage2$tip07, d08$stage2$tip08,
                                    d08$sdm$tip), fixed = TRUE)),
  "the legends hold the title, the label, T1 and the caveat (T2, tx1, ec1)" =
    all(vapply(list(mp07, mp08), function(z) {
      grepl(MAP_LABEL_MODELLED, z$legend, fixed = TRUE) &&
        grepl(htmltools::htmlEscape(MAP_FIG78_T1), z$legend, fixed = TRUE) &&
        grepl(htmltools::htmlEscape(MAP_FIG78_CAVEAT), z$legend, fixed = TRUE)
    }, logical(1)))
), "fig_07 and fig_08 checks")
mp78 <- stats::setNames(list(mp07, mp08), f78)
for (z in f78) {
  run_guards(map_check_leaflet(mp78[[z]]$widget, mp78[[z]]$keys,
                               mp78[[z]]$bounds, mp78[[z]]$methods,
                               mp78[[z]]$texts),
             paste(z, "K1 (i) (Decision 29 point 13; kp1)"))
}
cat("files read by the maps (rg1):\n")
print(rd23$log(), row.names = FALSE, right = FALSE)
f78_path <- stats::setNames(file.path(MAP_OUT_DIR, paste0(f78, ".html")), f78)
for (z in f78) {
  title <- if (z == f07_name) MAP_FIG07_TITLE else MAP_FIG08_TITLE
  s78 <- map_save_widget(mp78[[z]]$widget, f78_path[[z]], title)
  cat(basename(f78_path[[z]]), ":", s78$status, ",", fmt_n(s78$bytes),
      "bytes | the maximum zoom:", MAP_MAX_ZOOM[[z]], "\n")
}
rule("STEP 20.3 done.")

# ==============================================================================
# STEP 20.4 — the QA of the new map files, by a second path (tasks 20.2-20.4)
# ==============================================================================
# sp1 of task 20.1: this STEP gets the checks of each map in the task that
# writes the map (task 20.2: fig_03; task 20.3: fig_04-fig_06; task 20.4:
# fig_07 and fig_08). It reads
# each file again (map_qa_read()) and the inputs again (map_reader(); own
# code for the node marks, the 10 km cells and the edges:
# map_qa_fig03_expect(); for the model cells: map_qa_cells_expect()). Only
# the constants of scripts/05 and scripts/07 and the paths of the saved
# files come from the STEPs above. It
# writes tbl_21_map_qa.csv with the rows of STEP 19.2 and its own, then
# stops if a check fails.
rule("STEP 20.4 — the QA of the new map files, by a second path (K1 (ii); tasks 20.2-20.4)")
mq20 <- map_qa_self_test_fig03()
print(mq20, right = FALSE, row.names = FALSE)
# (2026-11-28, task 20.3) the hand-made case of the maps of fig_04-fig_06.
mq22 <- map_qa_self_test_cells()
print(mq22, right = FALSE, row.names = FALSE)
# (2026-11-29, task 20.4) the hand-made case of the maps of fig_07, fig_08.
mq23 <- map_qa_self_test_fig78()
print(mq23, right = FALSE, row.names = FALSE)
# (2026-11-29, task 20.5) the hand-made case of R13 (r1, ro1).
mq25 <- map_self_test_r13()
print(mq25, right = FALSE, row.names = FALSE)
if (!all(mq20$pass) || !all(mq22$pass) || !all(mq23$pass) || !all(mq25$pass)) {
  stop("The hand-made case of STEP 20.4 failed; no QA table was written.",
       call. = FALSE)
}
tc <- c(paste("STEP 20.1:", st20$check), paste("STEP 20.2:", st22$check),
        paste("STEP 20.3:", st23$check), paste("STEP 20.4:", mq20$check),
        paste("STEP 20.4:", mq22$check), paste("STEP 20.4:", mq23$check),
        paste("STEP 20.4:", mq25$check))
tp <- c(st20$pass, st22$pass, st23$pass, mq20$pass, mq22$pass, mq23$pass,
        mq25$pass)
qa <- rbind(qa, data.frame(
  file = "test case", group = "test case", check = tc,
  value = ifelse(tp, "pass", "fail"), pass = tp, stringsAsFactors = FALSE))
stats_in <- file.path(DIR_PROCESSED, MAP_FIG02_LAYERS[["reserves"]])
rq <- map_reader(list(qa03 = unname(c(MAP_FIG03_FILES, stats_in))))
src03 <- list(
  res = rq$read(MAP_FIG03_FILES[["reserves"]], "qa03"),
  states = rq$read(MAP_FIG03_FILES[["states"]], "qa03"),
  paths = rq$read(MAP_FIG03_FILES[["paths"]], "qa03", layer = MAP_FIG03_PATH_LAYER),
  grid = rq$read(MAP_FIG03_FILES[["grid"]], "qa03"),
  t03 = rq$read(MAP_FIG03_FILES[["t03"]], "qa03"),
  t03b = rq$read(MAP_FIG03_FILES[["t03b"]], "qa03"),
  t13 = rq$read(MAP_FIG03_FILES[["t13"]], "qa03"))
ex03 <- map_qa_fig03_expect(src03)
rd3 <- map_qa_read(f03)
qa <- add_file(rbind(map_qa_leaflet(rd3, f03_name, ex03$allowed,
                                    MAP_QA_METHODS[[f03_name]]),
                     map_qa_fig03(rd3, ex03, k, k7)), basename(f03))
# (2026-11-29, task 20.5) R13 of Decision 29 point 4 (r1, ro1): the pinch
# points of fig_03 whose mark is more than MAP_R13_OFF_KM from the nearest
# drawn edge path of their links, from the inputs read again (EPSG:7755).
# One row of tbl_21: the count, the bands and the maximum; no mark moves.
r13 <- map_r13_distances(src03$t03b, src03$t13, src03$paths)
qa <- add_file(map_r13_row(r13), basename(f03))
cat("R13 (fig_03): ", qa$value[nrow(qa)], "\n", sep = "")
# ro1 of task 20.1: the reserve outlines of the maps of fig_03-fig_08 and of
# fig_02 come from two files (the stats layer is the left join of the
# census onto the reserve layer, scripts/03 STEP 6); their vertices must be
# the same.
stats_res <- rq$read(stats_in, "qa03")
ra <- src03$res[map_bool(src03$res$geometry_present) & !sf::st_is_empty(src03$res), ]
rb <- stats_res[map_bool(stats_res$geometry_present) & !sf::st_is_empty(stats_res), ]
same_v <- vapply(as.integer(ra$unit_id), function(u) {
  a <- sf::st_coordinates(ra[as.integer(ra$unit_id) == u, ])
  b <- sf::st_coordinates(rb[as.integer(rb$unit_id) == u, ])
  identical(dim(a), dim(b)) && all(a == b)
}, logical(1))
qa <- rbind(qa, data.frame(
  file = "sources", group = "sources",
  check = paste("the reserve outlines of boundary_reserves_all_7755.gpkg and of",
                "stats_reserve_census_7755.gpkg have the same vertices (ro1)"),
  value = paste(sum(same_v), "of", length(same_v), "reserves;", nrow(rb),
                "in the stats layer"),
  pass = all(same_v) && nrow(ra) == nrow(rb), stringsAsFactors = FALSE))
# (2026-11-28, task 20.3) fig_04-fig_06: the inputs read again (own read
# list), the expected cells, colours and hover fields by own code
# (map_qa_cells_expect(); the colours of fig_05 by ggplot2 itself), then the
# checks of each saved file.
rq2 <- map_reader(list(qa45 = unname(MAP_FIG45_FILES),
                       qa06 = unname(MAP_FIG06_FILES)))
q_res <- rq2$read(MAP_FIG45_FILES[["reserves"]], "qa45")
q_st  <- rq2$read(MAP_FIG45_FILES[["states"]], "qa45")
q_s45 <- sprintf(MAP_FIG45_SOURCES,
                 map_doi(rq2$read(MAP_FIG45_FILES[["doi_tiger"]], "qa45")),
                 map_doi(rq2$read(MAP_FIG45_FILES[["doi_mammals"]], "qa45")))
q_s06 <- sprintf(MAP_FIG06_SOURCES,
                 map_doi(rq2$read(MAP_FIG06_FILES[["doi_mammals"]], "qa06")))
q_pred <- rq2$read(MAP_FIG45_FILES[["pred"]], "qa45")
q_hot  <- rq2$read(MAP_FIG06_FILES[["hot"]], "qa06")
for (z in f456) {
  fig <- substr(z, 1, 6)
  exz <- map_qa_cells_expect(fig, if (fig == "fig_06") q_hot else q_pred,
                             q_res, q_st, if (fig == "fig_06") q_s06 else q_s45)
  rdz <- map_qa_read(f456_path[[z]])
  qa <- add_file(rbind(map_qa_leaflet(rdz, z, exz$allowed, MAP_QA_METHODS[[z]]),
                       map_qa_cells(rdz, exz, k)), basename(f456_path[[z]]))
}
# (2026-11-29, task 20.4) fig_07 and fig_08: the inputs read again (own
# read list), the expected cells, classes (own rank code), hatch, paths by
# pair and hover values (map_qa_fig78_expect()), then the checks of each
# saved file.
rq3 <- map_reader(list(qa07 = unname(MAP_FIG07_FILES),
                       qa08 = unname(MAP_FIG08_FILES)))
q78 <- list(
  cur = rq3$read(MAP_FIG07_FILES[["current"]], "qa07"),
  pred = rq3$read(MAP_FIG07_FILES[["pred"]], "qa07"),
  s2 = rq3$read(MAP_FIG07_FILES[["stage2"]], "qa07", layer = MAP_FIG78_STAGE2_LAYER),
  sdm = rq3$read(MAP_FIG08_FILES[["sdm"]], "qa08", layer = MAP_FIG08_SDM_LAYER),
  t19c = rq3$read(MAP_FIG07_FILES[["t19c"]], "qa07"),
  res = rq3$read(MAP_FIG07_FILES[["reserves"]], "qa07"),
  states = rq3$read(MAP_FIG07_FILES[["states"]], "qa07"),
  sources = sprintf(MAP_FIG45_SOURCES,
                    map_doi(rq3$read(MAP_FIG07_FILES[["doi_tiger"]], "qa07")),
                    map_doi(rq3$read(MAP_FIG07_FILES[["doi_mammals"]], "qa07"))))
for (z in f78) {
  exz <- map_qa_fig78_expect(substr(z, 1, 6), q78)
  rdz <- map_qa_read(f78_path[[z]])
  qa <- add_file(rbind(map_qa_leaflet(rdz, z, exz$allowed, MAP_QA_METHODS[[z]]),
                       map_qa_fig78(rdz, exz, k)), basename(f78_path[[z]]))
}
qa_file <- file.path(DIR_TABLES, sprintf("tbl_%02d_%s.csv", MAP_QA_TABLE_NN,
                                         MAP_QA_TABLE_SLUG))
qa_new <- !file.exists(qa_file)
write_table(qa, MAP_QA_TABLE_NN, MAP_QA_TABLE_SLUG)
print_qa_files(qa, c(basename(f03), "sources", basename(f456_path),
                    basename(f78_path)))
cat("\nQA of STEP 20.4: ", sum(qa$pass[-seq_len(n_192)]), " of ",
    nrow(qa) - n_192, " pass | tbl_21 (STEPs 19.2 and 20.4): ", sum(qa$pass),
    " of ", nrow(qa), " pass (", sum(qa$group == "test case"),
    " of them hand-made checks)\n", sep = "")
if (qa_new) {
  cat("NOTE: ", basename(qa_file), " is a new table. The list of all tables ",
      "of the Data page does not hold it yet: after the render, source ",
      "scripts/11 (STEP 18.1 writes the list again), render again, and ",
      "source scripts/11 once more for STEP 18.2.\n", sep = "")
}
if (!all(qa$pass)) {
  stop("STEP 20.4: ", sum(!qa$pass), " check(s) fail (see ", basename(qa_file),
       "). Do not commit site/.", call. = FALSE)
}
rule(paste("STEP 20.4 done: the QA of the map files passes. Next: quarto render",
           "site (Terminal); then source scripts/11_build_site.R (STEP 18.2)."))
