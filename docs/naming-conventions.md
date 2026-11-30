# Naming Conventions

R-based project. Conventions follow the Bay Area sister project, not the ArcGIS
tiger Phase 1 (no PascalCase feature classes, no `.gdb`).

---

## 1. Species and unit codes

| Code | Meaning |
|---|---|
| `tiger` | *Panthera tigris* — the only focal species here |

Single-species project, so a species token is optional in filenames. Use it
where a layer could otherwise be ambiguous.

---

## 2. Files and directories

- **snake_case throughout.** No spaces, no capitals, no hyphens in data files.
- Hyphens are permitted **only** in documentation filenames (`data-sources.md`).
- Pattern for data layers:

```
<theme>_<subject>_<qualifier>_<crs>.<ext>
```

Examples:

```
boundary_reserves_all_7755.gpkg
boundary_states_7755.gpkg
occ_tiger_gbif_clean_7755.gpkg
effort_background_tgs_7755.gpkg
cov_stack_1km_7755.tif
resist_tiger_baseline_7755.tif
lcp_reserve_network_7755.gpkg
kde_effort_2006_2022_1km_7755.tif
stats_reserve_census_7755.gpkg
sdm_tiger_suitability_1km_7755.tif
```

**Always end data filenames with the EPSG code.** This is the single most useful
habit for avoiding silent CRS mistakes.

**Theme prefixes:**

| Prefix | Contents |
|---|---|
| `boundary_` | Reserve, state, and study-area boundaries |
| `occ_` | Occurrence records |
| `effort_` | Sampling-effort / background layers |
| `cov_` | Environmental and anthropogenic covariates |
| `kde_` | Kernel density surfaces |
| `hot_` | Hot spot (Gi*) results |
| `resist_` | Resistance surfaces |
| `lcp_` | Least-cost paths and corridors |
| `sdm_` | Species distribution / suitability surfaces |
| `stats_` | Tabular summaries joined to geometry |
| `circ_` | Circuit-theory outputs, for example a total current *(added 2026-11-14, n1 of task 17.2; Decision 27)* |

---

## 3. Scripts

```
NN_verb_object.R
```

Two-digit prefix sets execution order (`00a`, `00b`, `01`, `02`, ...). Function
files in `R/` use the `00_functions_<domain>.R` pattern and are sourced, never
run standalone.

*(2026-11-21, task 18.5: `scripts/11_build_site.R` and
`R/00_functions_site.R` — the files of the story site (Decision 28).)*

*(2026-11-26, sc1 and nm1 of task 19.2: `scripts/12_build_maps.R` and
`R/00_functions_map.R` — the maps and the chart of Decision 29 (reserved;
built from task 19.3). Run order: `scripts/11` (STEP 18.1), `scripts/12`,
the render, `scripts/11` again (STEP 18.2).)*
*(2026-11-27, tasks 19.3–19.4: built — STEP 19.1 (the maps and the chart)
and STEP 19.2 (their QA, the second path: the functions `map_qa_*`).)*
*(2026-11-28, task 20.2: STEP 20.1 (the map of `fig_03`) and STEP 20.4
(the QA of the new map files; it writes `tbl_21`). The functions of a map
are `map_fig<NN>_*`; their QA, `map_qa_fig<NN>*`. The constants of a map
are `MAP_FIG<NN>_*`. Run order of a map task: `scripts/12`, the render,
`scripts/11`; `scripts/11` first when a caption key is new.)*
*(2026-11-29, task 20.3: STEP 20.2 (the maps of `fig_04`–`fig_06`). The
functions and constants of two maps that share their data carry both
numbers: `map_fig45_*`, `MAP_FIG45_*`; the functions of the 0.2° cells of
all such maps are `map_cell_*` and `map_cells_*`.)*
*(2026-11-29, task 20.4: STEP 20.3 (the maps of `fig_07` and `fig_08`).
The same rule: `map_fig78_*` and `MAP_FIG78_*` for the two maps, with
`map_fig07_*`, `map_fig08_*`, `MAP_FIG07_*` and `MAP_FIG08_*` for one
map.)*
*(2026-11-29, task 20.5: the checks across the map files — `map_r13_*`
and `MAP_R13_*` (R13 of Decision 29 point 4, in STEP 20.4); `site_qa_*`
and `SITE_QA_*` for the new checks of STEP 18.2 (the frames, fa1; the
sizes, pz1; the group `m sizes` of `tbl_20`).)*

---

## 4. R objects

- **snake_case** for all objects and functions.
- Suffix spatial objects by type so their class is obvious:

| Suffix | Class |
|---|---|
| `_sf` | `sf` vector object |
| `_r` | `terra::SpatRaster` |
| `_v` | `terra::SpatVector` |
| `_ppp` | `spatstat` point pattern |
| `_fit` | fitted model object |
| `_df` / `_tbl` | plain data frame / tibble |

Examples: `reserves_sf`, `landcover_r`, `occ_tiger_ppp`, `tiger_sdm_fit`

- Functions are verbs: `read_vec()`, `build_resistance()`, `fit_sdm()`.

---

## 5. Fields / columns

- **snake_case**, lowercase.
- Units embedded in the name: `area_km2`, `dist_road_m`, `elev_mean_m`.
- Year suffix for temporal fields: `pop_2014`, `pop_2022` (census columns exist
  for 2014/2018/2022 only — Decision 6).

Standard identifiers used across layers:

| Field | Type | Meaning |
|---|---|---|
| `unit_id` | integer | Stable ID for a reserve (join key) |
| `unit_name` | character | Reserve display name |
| `unit_name_std` | character | Standardised name for joins across sources |
| `state` | character | State name |
| `landscape_complex` | character | One of `LANDSCAPE_COMPLEXES` (see `R/00_config.R`) |
| `pop_<year>` | numeric | Reserve population estimate for a census year |
| `source` | character | `ntca`, `gbif`, `isfr`, `kba`, `wii` |
| `coord_uncert_m` | numeric | Coordinate uncertainty in metres |

---

## 6. Outputs

```
outputs/figures/fig_<nn>_<slug>.png
outputs/tables/tbl_<nn>_<slug>.csv
outputs/models/<species>_<model>_<date>.rds
```

Examples: `fig_01_growth_ranking.png`, `tbl_01_reserve_growth.csv`,
`tiger_sdm_maxnet_20260901.rds`

*(2026-10-25, Decision 24 m1: the tiger model file is not under
`outputs/models/`. It is `data/processed/tiger_sdm_maxnet_cell02_<date>.rds`
(gitignored), written by `save_model(..., dir = DIR_PROCESSED)`, so each
file made from the tiger records stays under `data/` and the QA check "no
file with 'tiger' in its name under `outputs/`" (`scripts/08` STEP 13.5)
stays as it is.)* *(2026-10-25, task 14.5: as built,
`data/processed/tiger_sdm_maxnet_cell02_20261025.rds`. Each run of
`scripts/09` writes the file again; a run on another date writes one more
file.)*

Execution-order numbers (script prefixes) and output table numbers are
**independent counters**. A script header matches its filename; output table
numbers are their own sequence.

**Table numbers group; slugs identify.** One table number can hold more than one
related table (the tables of one task, week, or check). The **slug is the unique
key** — the full filename must be unique, the number alone need not be. A letter
suffix marks a companion table to a numbered one (`tbl_05b_…`). As built:

| Number | Tables |
|---|---|
| `tbl_00` | `data_audit`, `kba_tr_match` |
| `tbl_01` | `reserve_growth` (`scripts/04`, Week 6) |
| `tbl_02` | `reserve_build_report` (`scripts/02`), `regional_rollup` (`scripts/05`) |
| `tbl_03` / `tbl_03b` | `reserve_network` / `pinch_points` — the publishable Stage-2 tables (`scripts/07` STEP 12.6; publish check `assert_publishable_table()`); `tbl_03_notes.md` — the note file of the two tables (what a pinch point is here) |
| `tbl_04` | `census_source_map`, `spotcheck_log` (`.md`), `secondary_sources_2006_2010` (`.md`) |
| `tbl_05` / `tbl_05b` | `area_source_map` / `isfr_area_crosscheck` |
| `tbl_06` to `tbl_09` | one QA table each: `census_wide_check` (`tbl_06`), `census_join_check` (`tbl_07`), `area_overwrite_check` (`tbl_08`), `density_check` (`tbl_09`) — all `scripts/03`, Week 5 |
| `tbl_10` | `covariate_stack_qa` (`scripts/06`, Week 8) |
| `tbl_11` | `ghm_gap_relevance_<state>` × 5 (`prefill`, `postfill`, `postfill_d12`, `postfill_d13`, `postfill_d13f`; `scripts/07` STEP 9.2), `resistance_qa`, `resistance_qa_pred16` (`scripts/07` STEP 9.8) |
| `tbl_12` | `reserve_pairs` (STEP 10.1), `lcp_validation` (STEP 10.2b), `lcp_qa` (STEPs 10.3–10.4), `lcp_variant_comparison`, `lcp_variant_summary` (STEP 10.4), `lcp_ntca_overlap`, `lcp_ntca_corridors` (STEP 10.5) — all `scripts/07` |
| `tbl_13` | `network_links` (STEP 11.1), `network_metrics` (STEP 11.2; written again by STEP 11.3), `network_threshold_scan` (STEP 11.2), `network_variant_comparison` (STEP 11.3), `network_qa` (STEP 11.4) — all `scripts/07` |
| `tbl_14` | `road_crossings` (STEP 12.2; written again by STEP 12.3), `pinch_points` (STEP 12.3; one row per site; written again by STEP 12.4), `pinch_link_summary` (STEP 12.3), `pinch_variant_comparison` (STEP 12.4), `pinch_qa` (STEP 12.5) — all `scripts/07` |
| `tbl_15` | `occ_raw_counts` (STEP 13.1), `occ_cleaning`, `occ_cleaning_by_dataset`, `occ_sets`, `occ_dataset_check` (STEP 13.2; written again by STEP 13.3 with the background rows), `background_taxa` (STEP 13.3), `occ_window_counts`, `kde_summary` (STEP 13.4), `occ_qa`, `kde_radius_compare` (STEP 13.5), `occ_by_reserve` (STEP 13.6; publishable) — all `scripts/08`. Counts, names and statistics only; no position (Decision 21 point 10; Decision 22 point 9) |
| `tbl_16` | `sdm_counts` (STEP 14.1, task 14.4); `sdm_covariates`, `sdm_covariate_cor`, `sdm_aicc`, `sdm_cv`, `sdm_sensitivity` (STEP 14.2, task 14.5, process choice t1); `sdm_qa` (STEP 14.3, task 14.6; reserved by process choice t1 of task 14.2) — all `scripts/09`. Counts and statistics only; no 0.2° cell id or corner and no data row (Decision 23 point 9). Later Week-15 and Week-16 tables of `scripts/09` take their slugs in their tasks. *(2026-10-31, process choice t1 of task 15.2: `sdm_prediction` (STEP 15.1), `sdm_reserve_check` (STEP 15.2), `sdm_pred_qa` (STEP 15.3) reserved. No `tbl_16` table holds a reserve name (check s1 of task 14.6))* *(built 2026-11-01: `sdm_prediction`, `sdm_reserve_check`, `sdm_pred_qa`)* |
| `tbl_17` | `reserve_suitability` — the publishable table of the reserve values (Decision 25 point 7; `scripts/09` STEP 15.2, task 15.4; reserved by process choice n1 of task 15.2). One row per reserve; no presence column *(built 2026-11-01: 58 rows)* |
| `tbl_18` | `gistar` — the publishable statistics of the Gi\* (Decision 26 point 7; `scripts/09` STEP 16.1, task 16.3); `gistar_qa` — the QA of STEP 16.3 (task 16.5). Reserved by t1 of task 16.2 (2026-11-07). A landscape-complex name only in the `tiger_5km` rows of `gistar` *(built 2026-11-07: `gistar`, 92 rows; `gistar_qa`, 113 rows)* |
| `tbl_19` | `sdmres_surface`, `sdmres_pairs`, `sdmres_compare`, `sdmres_compare_summary`, `sdmres_phase2`, `sdmres_phase2_summary`, `sdmres_qa`, `sdmres_phase2_qa` — the SDM-based resistance and the circuit-theory check (Decision 27; `scripts/10`). Reserved by n1 of task 17.2 (2026-11-14); `sdmres_compare_summary` added by TB1 of task 17.5; `sdmres_phase2_summary` and `sdmres_phase2_qa` added by T2a and Q2a of task 17.6b. Counts, statistics and pair rows with reserve names; no position and no cell id (Decision 27 point 10) *(built 2026-11-14: `sdmres_surface`, 52 rows; `sdmres_pairs`, 212 rows; `sdmres_compare`, 194 rows; `sdmres_compare_summary`, 2 rows; `sdmres_qa`, 196 rows; built 2026-11-15: `sdmres_phase2`, 3,080 rows; `sdmres_phase2_summary`, 48 rows; `sdmres_phase2_qa`, 62 rows)* |
| `tbl_20` | `site_qa` — the QA of the render of the story site (`scripts/11` STEP 18.2, task 18.6; Decision 28). Check names, counts and file names; no position *(built 2026-11-21: 45 rows)* *(2026-11-29, Week 20: 72 rows; the groups `b frames`, `l map QA` and `m sizes` are new since Week 19)* |
| `tbl_21` | `map_qa` — the QA of the map and chart files (`scripts/12` STEP 19.2, task 19.4; Decision 29 point 13). Reserved by nm1 of task 19.2 (2026-11-26). Check names, counts and file names; no position *(built 2026-11-27: 52 rows; the columns of `tbl_20` and `file`; one row of each file holds its MD5)* *(2026-11-28, task 20.2: written by STEP 20.4; 104 rows)* *(2026-11-29, task 20.3: 188 rows)* *(2026-11-29, task 20.4: 252 rows)* *(2026-11-29, task 20.5: 257 rows; the row of R13)* |

Before a new table is written, check that its full filename is not already in
use. A new, unrelated table takes the next free number.

*(2026-10-17: the rows `tbl_01` and `tbl_06` to `tbl_10` were added from
`data-dictionary.md` and the handoff. They are not yet checked against a
listing of `outputs/tables/`.)* *(2026-10-18: checked. A listing of
`outputs/tables/` after the Week-13 commit has 53 files; each file is in a
row of this table, and each row has its files. The stale
`tbl_05_census_wide_check.csv` is not on disk. `tbl_16` is the next free
number.)*
*(2026-10-25: `tbl_16` is in use (`scripts/09`, Week 14); the next free
number is `tbl_17`.)*

**Figures as built:** `fig_01_growth_ranking.png` and
`fig_02_growth_animation.gif` (`scripts/05`); `fig_03_reserve_network.png`
(`scripts/07` STEP 12.7). `fig_04` is the next free number.
*(2026-10-31, Decision 25 f3: `fig_04` and `fig_05` are reserved for the
two suitability figures — `fig_04` the five classes, `fig_05` the cloglog
value (`SDM_PUB_FIG_CLASS`, `SDM_PUB_FIG_VALUE`). Their slugs are set in
Week 16; a slug does not hold "tiger" (the QA check "no file with 'tiger'
in its name under `outputs/`"). `fig_06` is the next free number. The
published reserve table of Decision 25 point 7 takes its number in task
15.2: the `tbl_16` group, if the scan of `scripts/09` STEP 14.3 changes,
or `tbl_17`.)* *(2026-10-31, task 15.2 (n1): `tbl_17_reserve_suitability.csv`;
`tbl_18` is the next free table number.)*
*(2026-11-07, Decision 26 f1: `fig_06` is reserved for the figure of the
effort Gi\* (`effort_inat`; `GISTAR_PUB_FIG`). Its slug is set in task
16.2 and does not hold "tiger". `fig_07` is the next free number. The Gi\*
layers take the prefix `hot_` (§2) and stay under `data/processed/`; the
tiger Gi\* layers are never committed.)*
*(2026-11-07, task 16.2: the slugs (g1) are `fig_04_suitability_classes.png`,
`fig_05_suitability_value.png` and `fig_06_effort_gistar.png`. The Gi\*
layers (n1) are `hot_effort_inat_cell02.csv`, `hot_tiger_obscured_cell02.csv`,
`hot_effort_all_cell02.csv` and `hot_tiger_5km_cell02.csv` (no geometry, so
no CRS code, as `sdm_prediction_cell02.csv`). `tbl_18` is in use (t1);
`tbl_19` is the next free table number.)*
*(2026-11-07, task 16.4: the three figures are built (`scripts/09` STEP
16.2). `fig_07` is the next free number.)*
*(2026-11-14, Decision 27 g3 and n1 of task 17.2: `fig_07_sdm_current.png`
(the phase-1 total current; P3a) and `fig_08_sdm_paths.png` (the paths of
the `main` surface and the Stage-2 paths; F2) are reserved
(`SDMRES_PUB_FIGS`, `SDMRES_FIG_SLUGS`). `fig_09` is the next free figure
number; `tbl_19` is in use and `tbl_20` is the next free table number. The
layers of Decision 27 (gitignored): `resist_sdm_<surface>_cell02.csv`,
`lcp_sdm_network_7755.gpkg` (one layer for each surface and phase) and
`circ_current_<surface>_<phase>_cell02.csv` (no geometry, so no CRS code,
as `sdm_prediction_cell02.csv`).)*
*(2026-11-14, task 17.5: `fig_07_sdm_current.png` and `fig_08_sdm_paths.png`
are built (`scripts/10` STEP 17.3); a sixth `tbl_19` slug,
`sdmres_compare_summary` (TB1). `fig_09` and `tbl_20` are the next free
numbers.)*
*(2026-11-15, task 17.6b: two more `tbl_19` slugs, `sdmres_phase2_summary`
and `sdmres_phase2_qa` (T2a, Q2a); the layers `main_phase2` and
`negexp8_phase2` and the phase-2 current files are built (gitignored).
`fig_09` and `tbl_20` are still the next free numbers.)*
*(2026-11-21, tasks 18.5–18.6: `tbl_20_site_qa.csv` is built. `tbl_21` and
`fig_09` are the next free numbers.)*
*(2026-11-26, nm1 of task 19.2: `tbl_21_map_qa.csv` is reserved; `tbl_22`
and `fig_09` are the next free numbers. The map and chart files are
`site/widgets/<PNG stem>.html`, one for each figure
(`fig_01_growth_ranking.html` to `fig_08_sdm_paths.html`). They are site
files, written by `scripts/12`; they take no figure number, and the PNG
files stay the record (Decision 28 P1).)*
*(2026-11-27, tasks 19.3–19.4: `fig_01_growth_ranking.html` and
`fig_02_growth_animation.html` are built; `tbl_21_map_qa.csv` is built.
`tbl_22` and `fig_09` are the next free numbers.)*

**Site files** *(2026-11-21, Decision 28, task 18.5)*: `site/figures/` holds
copies of the committed figures, with the same file names. `site/tables/`
holds the include files: `_<table name>.md` for a table on a page,
`_links_<page>.md` for the links of a page to its longer tables,
`_links_tables.md` for the list of all tables, and `_tbl_03_notes.md`. The
underscore prefix tells Quarto not to render the file as a page.
*(2026-11-29, Week 20: each figure of the site is a frame of its file in
`site/widgets/`; the copy in `site/figures/` is the file of the link
"Static version (PNG)" after the frame.)*
`scripts/11_build_site.R` writes all of these files; do not edit them by
hand. A page file has a short name of its page; the page "Habitat" is
`suitability.qmd`.
*(2026-11-27, tasks 19.3–19.4: `site/widgets/<PNG stem>.html` — the map
and chart files, written by `scripts/12_build_maps.R`; `site/_variables.yml`
— the values of the captions, written by `scripts/11` (keys `fig01.<name>`
and `fig02.<name>`, for example `fig02.not_drawn`). In a page, the
description of a frame is a div with the id `desc-<PNG stem>`, which the
`aria-describedby` of the frame names, and a map frame has the class
`tn-map`.)*
*(2026-11-28, task 20.2: `fig_03_reserve_network.html` is built; the keys
`fig03.<name>` (for example `fig03.n_cells10`). In a map file, a pane is
`tn_<layer>` (`MAP_PANES`, for example `tn_pinch1`), and a feature id is
`<kind>_<id>` (`pair_<pair id>`, `node_<node id>`, `cut_<node id>`,
`cell10_<grid10 id>`, `pinch_<grid10 id>`). The CSS rule of the class
`tn-map` is in `site/_quarto.yml`.)*
*(2026-11-29, task 20.3: the keys `fig04.<name>` serve the captions of
`fig_04` and `fig_05`; `fig06.<name>` the caption of `fig_06`. A model cell
of a map file has no feature id (Decision 29 point 5).)*
*(2026-11-29, task 20.4: the keys `fig07.<name>` serve the captions of
`fig_07` and `fig_08`. A Stage-2 path of `fig_07` and `fig_08` is
`s2_<pair id>`, and a path of the main surface of `fig_08` is
`sdm_<pair id>`; the casing line of `fig_07` has no feature id. The pane
of the paths of main is `tn_paths_sdm`.)*

---

## 7. Git

- Branches: `main` (stable), `week-NN-<topic>` for working branches.
- Commit messages: imperative present tense, scope prefix.
  - `data: add GBIF re-download script`
  - `analysis: compute reserve growth metrics`
  - `docs: record boundary-source decision`
  - `site: add the skeleton pages of Decision 28`
- Documentation commits and site commits are always **separate** from analysis
  commits.
