# Methodology

**Project:** India's Tiger Network
**Author:** Kiran Balasubramanian
**Status:** **Week 20 done to task 20.7 (2026-11-28 to 2026-11-29) —
the process choices of the maps of `fig_03`–`fig_08`; the interactive
`fig_03` (STEP 20.1); the interactive `fig_04`, `fig_05` and `fig_06`
(STEP 20.2); the interactive `fig_07` and `fig_08` (STEP 20.3); their QA
and the checks across the map files (R13, the sizes, the frames; STEP
20.4: 201 of 201; `tbl_21` 257 of 257; STEP 18.2: 72 of 72) (the change
log, 2026-11-28 and 2026-11-29); the layout in a wide window and the
placeholder notes (task 20.6); the docs and the Week-21 plan (task 20.7).
Task 20.8: the commit of the docs, by the author (done: `ebd5f24`,
2026-11-29).** **Week 21, task 21.1 done (2026-12-01): the process choices
before the text — or2, lp1, hd1, tc2, nw1, dn1, wk1 (the change log,
2026-12-01). Task 21.5 done (2026-12-01 to 2026-12-04): pd1, uv1, rf1,
rg1, li1; the policy sentence deleted; the reference check, batches 1–11,
all 29 sections (213 of the entries verified, 24 corrected, 1 not
verified); rc1 (2026-12-03); lm1 and rl2 (2026-12-04): the Limitations,
rows 28–29, the data sources and the reference list (205 works), with the
site part of task 21.6 (STEP 18.2: 79 of 79; `0297ca0`, `4e33b1b`,
`69865d7`, pushed). 2026-12-05: dc1, tb1 and hl2 (the layout of the
text and the table of the Decisions; readable hover labels), `MAP_MIN_ZOOM`
3.5, and the draft texts of tasks 21.2–21.4; the full run passes (STEP
20.4 201 of 201, `tbl_21` 258 of 258, STEP 18.2 79 of 79). Next: the
commits, the author's look (also on a phone), the author's texts. Then
(2026-12-05, after the look on a phone): the legend button (nw1 (iii)), the
larger chart text (ft1), opaque cells, the narrow frame of 560 px, the
map texts, and the draft texts on the pages; the full run passes (STEP
18.2 79 of 79), pushed (`edd4ff8`); task 21.6 done (the author's look on a
phone). Then the author's edit of the texts (tasks 21.2–21.4): on the
pages, with the notes deleted and the A8 keys (`site_vars_text()`); f1,
s3 and sp3 (the US spelling "modeled" on the pages, in the maps and in
the PNG files), dr2, dd1, and all US spellings on the site; the full run
passes (STEP 18.2 80 of 80); tasks 21.2–21.4 done, pushed (`cdee491`,
`6749599`, `4495eb6`). Task 21.7 (2026-12-05 (4)): the accessibility check
and the QC; sk1, ft1, hv1, kb2 and fv1 (a skip link, the keyboard text, the
focus outline of the maps); the run passes (STEP 20.4 201 of 201, STEP 18.2
80 of 80), pushed (`bd7ba0d`, `f6937f9`, `89652fc`); the author's keyboard
check: "Everything works as expected". Task 21.7 done. Task 21.8
(2026-12-05 (5)): the docs close of Week 21 and the Week-22 plan. Week 21
complete (tasks 21.1–21.8; the commit of the docs of task 21.8: `76299a2`).
Week 22 (2026-12-05 (6)): task 22.1 — fr1, dl1, fw1, rd1, lc2, le1, ci1;
task 22.2 — `SITE_QA_FINAL` = `TRUE`; next: the run, the commits and the
Action.**
**Week 19 complete
(2026-11-26 to 2026-11-27): tasks 19.1–19.6 done —
Decision 29 (the published layers; the pending item "Published layers" is
closed); the process choices of the maps and the chart; the interactive
`fig_01` (a chart) and `fig_02` (a map) (STEP 19.1); the QA of the map
files (STEP 19.2: 52 of 52; STEP 18.2: 57 of 57); the docs and the
Week-20 plan. Task 19.6: the commits and the push (the push deploys the
site; done on 2026-11-27, `cf1bf3d` and `2717e71`).** **Week 18 complete (2026-11-21; tasks 18.1–18.7): the four
open items closed; Decision 28 (the form of the story site); the site
skeleton built, checked (QA 45 of 45) and deployed (`90ac814`,
`c908447`); the Week-19 plan (W19a: Stage 4 in Weeks 18–22).**
**Week 17 complete (2026-11-14 to 2026-11-15; tasks
17.1–17.7; the author committed each task with code; the commit of task
17.7 is task 17.8, done on 2026-11-15: `0ee2243`).** **Week 16 complete (2026-11-07; tasks 16.1–16.6, each
committed by the author); Stage 3 (habitat suitability) complete.**
**Week 15 complete (2026-11-01; tasks 15.1–15.2 on 2026-10-31,
tasks 15.3–15.6 on 2026-11-01; the commit, task 15.7, by the author);
Week 14 complete (2026-10-25).** Stage 3 (habitat
suitability) has a fitted model. **Decision 23:** a `maxnet` model on the
obscured iNaturalist tiger records at the 0.2° grain of the iNaturalist
obscuring grid, with a background of the clean iNaturalist Mammalia
records; the count gave `planned_model` (104 presence cells, 1,486
background cells, 6,969 model cells). **Decision 24:** the model settings,
fixed before any covariate summary. As run (`scripts/09_model_suitability.R`):
6 of the 9 candidate covariates kept (the terrain as `elev_mean` only);
`lq` with multiplier 1 by AICc; over 5 folds of 2° spatial blocks, a mean
test Boyce index of 0.668, a mean test AUC of 0.749 and a mean OR10 of
0.165; both sensitivity runs "robust"; QA 133 of 133. **Week 15, task 15.1
(2026-10-31): Decision 25** — the prediction and its published form, fixed
before any prediction file: the model file of 2026-10-25, cloglog with
clamping; cells outside the training range flagged and hatched; five
equal-count classes by rank; no layer before Week 18; two static figures
(`fig_04` classes, `fig_05` value); a reserve table; the cells of the
reserve check; point 9 (added in task 15.2) prevents a link of a reserve
name to a presence state. **Task 15.2 (2026-10-31):** the process choices.
**Task 15.3 (2026-11-01):** the prediction of the 6,969 model cells (under
`data/processed/`, gitignored); the gate of Decision 24 point 8 is open
(mean test Boyce 0.668); classes of 1,394 and 1,393 cells; 32 cells outside
the training range. **Task 15.4 (2026-11-01):** the reserve check — r1
"agrees" (ρ = 0.379, n = 51, p = 0.00614); r2 not published (Decision 25
point 9); z1 0; `tbl_17_reserve_suitability.csv` (58 rows). **Task 15.5
(2026-11-01):** the QA of Decision 25, 84 of 84. **Task 15.6:** the docs
of Week 15 and the Week-16 plan. No map yet. Week 15 is committed (`7ae300a`). **Week 16, task 16.1 (2026-11-07):
Decision 26** — the Gi* settings, fixed before any Gi*: four Gi* (the
iNaturalist effort with the obscured tiger set; the effort of all datasets
with the tiger 5 km set), 0/1 values on the model cells, a 50 km band, an
exact p and a false discovery rate; `fig_06` for the iNaturalist effort
Gi*; the tiger Gi* never published. **Task 16.2 (2026-11-07):** the process choices, and Amendment 1 of
Decision 26 (the distance between cells on the sphere). **Task 16.3
(2026-11-07):** STEP 16.1, the four Gi*: at 50 km, `effort_inat` 654 hot
cells and `effort_all` 559, no cold cell; `tiger_obscured` 200 hot cells
(85 also hot in `effort_inat`); `tiger_5km` 52 (20). **Task 16.4
(2026-11-07):** STEP 16.2, the figures `fig_04` (the five classes),
`fig_05` (the model output) and `fig_06` (the `effort_inat` Gi*), with
caption drafts. **Task 16.5 (2026-11-07):** STEP 16.3, the QA of
Decision 26 and of the figures: 113 of 113. **Task 16.6 (2026-11-07):** the
docs of the Stage-3 close; the author's choices R4 and S1. **Next: Week
17** (R4) — a resistance surface from the suitability and a circuit-theory
check against the Stage-2 paths (the pending item), with Decision 27
first. Stage 4 (the story site) moves to Weeks 18–21.
**Week 17, tasks 17.1–17.2 (2026-11-14): Decision 27** — a resistance
surface from the rank of the suitability (a linear main surface and a
negative-exponential variant), circuit theory and least-cost paths on
the 0.2° model cells, a comparison with the Stage-2 paths (phase 1, the
106 pairs of Decision 17) and a check of the pair rule (phase 2, all
1,540 pairs); the process choices of task 17.2. **Task 17.3
(2026-11-14):** STEP 17.1 — the two surfaces, the graph of the 6,969
model cells (5 connected sets) and the cells of the reserves; 94 of the
97 pairs to compare. **Task 17.4 (2026-11-14):** STEP 17.2 — phase 1
on both surfaces: 94 pairs solved, each with its checks; the paths, the
total currents and `tbl_19_sdmres_pairs.csv`. **Task 17.5
(2026-11-14):** the process choices of the comparison and the figures;
STEP 17.3 — point 7: the `main` paths against the Stage-2 baseline paths
"differs" (46 of 94 pairs material; ρ 0.758); the variant `negexp8`
against `main` "sensitive" (29 of 94; ρ 0.887); `fig_07` and `fig_08`.
**Task 17.6 (2026-11-14):** STEP 17.4 — the QA of phase 1, a second path
for each result: 196 of 196 checks; the author's choice NT1 (ties of
values equal but for the last bits) after the first run. **Task 17.6b
(2026-11-15):** STEP 17.5 — phase 2 on both surfaces: the 1,540 pairs of
the 56 reserves (12 contiguous at 0.2°, 1,528 solved); point 8 on
`main`: 51 of the 106 pairs of Decision 17 are among the 106 pairs with
the lowest effective resistance (share 0.481) — "differs"; QA 62 of 62.
**Task 17.7 (2026-11-15):** the docs of the Week-17 close and the Week-18
plan (the author's answer "W1 + W2"). **Next: Week 18** — the open
analysis items first, then Decision 28 (the form of the story site) and
the site skeleton.
**Week 18, task 18.1 (2026-11-21):** the author's choices for the four
open items — a1, b1, c3, d1 (the change log). No rule changed.
**Task 18.2 (2026-11-21):** the four items are closed. b1: `scripts/03`
reads the census text in `I()`; the author's console check passed (the
same table, no warning). (a), (c) and (d): docs only. Committed at the
split point (`eb9557d`, `b6ce1a6`). **Task 18.3 (2026-11-21): Decision
28** — the form of the story site: seven pages (a page of its own for
the check of Week 17); interactive maps and an interactive `fig_01`
where the rule of "Published layers" (Week 19) allows, with the PNG
files as the record in the repository; captions as page text with the
numbers from code; no R code in the pages; deploy on push; a publish
check in code. **Tasks 18.4–18.6:** the process choices, the site build
(`scripts/11_build_site.R`) and its QA (45 of 45); committed and
deployed by the author. **Task 18.7:** the docs close and the Week-19
plan. **Week 19, task 19.1 (2026-11-26): Decision 29** — the
published layers, fixed before any map file: a map holds only the layers
of its figure; the reserve outlines and the Stage-2 paths as built (the
paths at 1 km with a maximum zoom; policy §3 amended, P4a); the 0.2°
cells from their corners, with the class, and the value for the
suitability; the hatch as an outline and lines; labels in each map file;
no download; a check of each coordinate of a map file. **Task 19.2
(2026-11-26):** the process choices of the maps and the chart: `leaflet`
maps and a `ggiraph` chart, saved as self-contained files in
`site/widgets/` by a new script `scripts/12_build_maps.R`. **Tasks
19.3–19.4 (2026-11-26 to 2026-11-27):** STEP 19.1 writes the interactive
`fig_01` (a `ggiraph` chart; 207,062 bytes) and `fig_02` (a `leaflet` map;
the reserve outlines once, and the colours and the hover texts of each
round as data, fs2; 4,026,202 bytes); STEP 19.2 checks the saved files by
a second path (52 of 52; `tbl_21_map_qa.csv`), and STEP 18.2 checks the
frames and the map files (57 of 57). **Task 19.5:** the docs and the
Week-20 plan. **Task 19.6:** the commits and the push (2026-11-27;
`cf1bf3d`, `2717e71`; the deploy). **Week 20, task 20.1 (2026-11-28):**
the process choices of the maps of `fig_03`–`fig_08`. **Task 20.2
(2026-11-28):** STEP 20.1 writes the interactive `fig_03` (the 73 edge
paths at 1 km, the 47 node marks, the 200 pinch points in 194 cells of
10 km; 4,565,569 bytes); STEP 20.4 checks it by the second path (48 of
48); K1 reads the points of the markers (kp1); the map of `fig_02` has
the line of its census caveat (ec1). **Task 20.3 (2026-11-29):** STEP
20.2 writes the interactive `fig_04` and `fig_05` (the 6,969 model cells
with the class or the value, the hatch of the 32 cells) and `fig_06` (the
effort Gi* class); STEP 20.4 checks them (132 of 132 with `fig_03`); the
Habitat page shows them in frames (19.9 MB). **Task 20.4 (2026-11-29):**
STEP 20.3 writes the interactive `fig_07` (the current class of the 6,969
model cells, the 97 Stage-2 paths, the hatch) and `fig_08` (the 94 paths
of the main surface through the cell centres, the 97 Stage-2 paths, the
hatch); STEP 20.4 checks them (196 of 196 with `fig_03`–`fig_06`); the
Check page shows them in frames (10.8 MB). **Task 20.5 (2026-11-29):**
the checks across the map files — R13 (170 of the 200 pinch-point marks of
`fig_03` are more than 0.5 km from the line of their path; the maximum
6.52 km), the bytes of the map files of each page (raw and gzip) and of
`_site/` (42.1 MB), and the class, the lazy load and the CSS rule of the
frames. **Task 20.6 (2026-11-29):** a wider body column in a wide window
(`grid: body-width: 1200px`; the frame of `fig_01` at most 900 px wide) and
the placeholder notes of the pages set to Week 21. **Task 20.7
(2026-11-29):** the docs close and the Week-21 plan. **Task 20.8:** the
docs commit (`ebd5f24`). **Week 21, task 21.1 (2026-12-01):** the process
choices before the text. **Next:** task 21.5, with the site part of task
21.6 (or2 of task 21.1).
Earlier stages: **Stage 1 (Growth) complete in Week 7; Stage 2
(Connectivity) complete in Week 12** — least-cost paths (Decisions 17–18),
the reserve network (Decision 19) and road pinch points (Decision 20; they
are sensitive to the gHM multiplier). **Week 13:** occurrence cleaning
(Decision 21; no 1 km model) and effort surfaces (Decision 22; the tiger
surface is never published).
*(2026-10-25: the change-log entries of Weeks 3–13 are now in
`docs/methodology-changelog-archive.md`, word for word; the results of
the closed stages stay in the change log here.)*

This document is the processing log and the decision record. Every significant
choice becomes a **numbered Decision** with a date and a justification, recorded
**before** results are examined. This pre-registration discipline is carried
from the earlier projects.

---

## 5. Methods overview

### 5.1 Coordinate reference system

All analysis uses **EPSG:7755 (WGS 84 / India NSF LCC)**, a national frame
suited to a country-wide extent. Raw data is ingested in EPSG:4326 and
reprojected on load. This differs from tiger Phase 1, which used UTM 43N
(EPSG:32643) — correct for Central India but distorting at national scale.

### 5.2 Growth (priority 1)

Per-reserve census metrics on the within-reserve SECR series **2014 / 2018 /
2022** (Decision 6): absolute change, percent growth, average annual growth rate
(AAGR), and density (tigers/100 km²). Each reserve uses its own baseline → 2022
span; missing (reserve, round) cells are `NA` (Decision 7); real zeros follow
Decision 9. The 2006 and 2010 rounds have no per-reserve table and are context
only. Roll-up to landscape complex and state. Animated choropleth across the
three census rounds (3 frames).

### 5.3 Connectivity (priority 2)

Resistance surfaces from land cover (ESA WorldCover), a human-pressure (gHM)
multiplier and major roads as barriers (Decisions 14–16), with three
sensitivity variants. Least-cost paths between neighbouring reserve pairs,
edge to edge, on our own 16-neighbour cell graph (`terra` + `igraph`,
`R/00_functions_lcp.R`). Decision 17 fixes the pair rule, the path method and
the engine; Decision 18 fixes the variant comparison. No least-cost-path
package is in the pipeline; `gdistance` is for validation only. Reserve
network as a graph (`igraph`; rules in Decision 19 — no cost threshold,
contiguous reserves merged into one node): betweenness identifies linchpin
reserves, components identify isolated reserves. Road crossings of the paths
give pinch points (rules in Decision 20: a crossing is a run of barrier-road
cells on a path; crossings at most 5 km apart are one site; a pinch point is
a site on a bridge edge or a site that two or more edges use — not the
pinch point of circuit-theory mapping). The outputs for publication are
`tbl_03_reserve_network.csv`, `tbl_03b_pinch_points.csv` (with the note file
`tbl_03_notes.md`) and `fig_03_reserve_network.png`; a crossing or a pinch
point is given as a 10 km grid cell with its state and district.
All Stage-2 steps (Weeks 9–12: resistance, least-cost paths, network graph,
pinch points) are built in **one script, `scripts/07_connectivity.R`**, with one
STEP block per task.

**A check from the suitability (Decision 27; Week 17;
`scripts/10_check_sdm_connectivity.R`).** *(Added 2026-11-15 at the
Week-17 close.)*
- **Surfaces:** two resistance surfaces on the 6,969 model cells of 0.2°,
  from the rank of the suitability of §5.4: `main`, R = 1 + 99 × (1 − x),
  and the variant `negexp8`, a negative exponential with c = 8. R is 1 to
  100, as in Stage 2.
- **Method:** a graph of the model cells (8 neighbours; distance on the
  sphere). For each pair: circuit theory (the effective resistance and
  the current; own code with `Matrix`) and a least-cost path (`igraph`).
- **Phase 1** (the 106 pairs of Decision 17): the `main` paths against
  the Stage-2 baseline paths by the rule of Decision 18 at d = 20 km:
  **"differs"** (46 of 94 compared pairs material; ρ of the path costs
  0.758). `negexp8` against `main`: **"sensitive"** (29 of 94; ρ 0.887).
  12 pairs share a model cell and have no path.
- **Phase 2** (all 1,540 pairs of the 56 reserves): a check of the pair
  rule of Decision 17. 51 of its 106 pairs are among the 106 pairs with
  the lowest effective resistance on `main` (share 0.481): **"differs"**.
- **Published form:** `fig_07_sdm_current.png`, `fig_08_sdm_paths.png`
  (caption drafts) and the `tbl_19_sdmres_*` tables; no layer. QA 196 of
  196 (phase 1) and 62 of 62 (phase 2).
- The Stage-2 outputs (`tbl_03`, `tbl_03b`, `fig_03`) do not change:
  Decision 27 is a check.

### 5.4 Habitat suitability (priority 3)

*(2026-11-15, Week-17 close: the rank of the prediction is also the input
of the resistance surfaces of Decision 27; see §5.3.)* *(2026-11-07,
Week-16 close: the figures and the cell range of the model
cells.)* *(Written again 2026-11-01 at the Week-15 close; the dated notes of
Decision 25 are in this text now. Earlier texts: 2026-10-25 (Week 14) and
the first text, which named a `maxnet` SDM at 1 km on the cleaned
occurrences.)*

`maxnet` SDM at a coarser grain (Decision 23). There is no 1 km model: the
tiger records with a position good to 1 km are 45 records in 17 cells,
below the minimum of 25 (Decision 21 point 8).

- **Grain:** the cells of the iNaturalist obscuring grid, 0.2° × 0.2°
  (404–489 km² for the model cells, on the WGS 84 ellipsoid; *corrected
  2026-11-07, task 16.4: the text said 396–488 km², the chat's arithmetic
  for India*). A cell is a model cell if complete-case 1 km
  cells cover 50 % or more of it: 6,969 model cells.
- **Presences:** the obscured iNaturalist tiger records (Decision 21 point
  4): 104 presence cells.
- **Background:** the clean iNaturalist Mammalia records on the same grid,
  a target-group background from the same platform (Decision 5): 1,486
  cells. The main model has no bias covariate (Decision 24).
- **Settings (Decision 24):** summaries of the 1 km covariate stack over
  each cell; a collinearity check; AICc selection of the feature classes
  and the regularisation; evaluation by 2° spatial blocks in 5 folds; a
  gate on the Boyce index; a reserve check against the 2022 census density;
  two sensitivity runs. As run: six covariates (the mean of gHM, elevation
  and distance to road; the shares of forest, open natural and built
  land), `lq` with multiplier 1, a mean test Boyce index of 0.668.
- **Prediction (Decision 25; Week 15):** the model file of 2026-10-25,
  cloglog with clamping, over the 6,969 model cells
  (`data/processed/sdm_prediction_cell02.csv`, gitignored). The gate is
  open. Five classes of equal count by rank (1,394 cells, and 1,393 in
  class 1); the value is relative, not a probability of presence. 32 cells
  are outside the training range of one or more covariates: they keep
  their value and are hatched in the figures. The statistics:
  `tbl_16_sdm_prediction.csv`.
- **Reserve check (Decision 24 point 9; Decision 25 points 7–9):** a
  reserve value is the mean over the complete-case 1 km cells whose centre
  is in the core polygon; a 1 km cell outside the model cells has no value.
  56 of 58 reserves have a value (`tbl_17_reserve_suitability.csv`, the
  published table). r1: Spearman ρ = 0.379 with the 2022 census density
  (n = 51, p = 0.006) → "agrees". r2 is not published (Decision 25 point
  9). QA of Week 15: 84 of 84.
- **Published form (as built in Week 16):** two static figures at
  national scale, `fig_04_suitability_classes.png` (the five classes) and
  `fig_05_suitability_value.png` (the value), with the nine caption items
  of Decision 25 point 5 (drafts of the chat; the author's edit is open)
  and the hatch on the 32 cells; the tables of statistics; the reserve
  table. QA of the figures in STEP 16.3 (Decision 26, "Result of STEP
  16.3"). No layer that a reader can zoom or download before the rule of
  the pending item "Published layers" (Week 19 since 2026-11-07).

**This is suitability, not occupancy** (Decision 1). At a grain of about
20 km it is not habitat at the scale of a reserve.

### 5.5 Effort thread (cross-cutting)

*(Written again 2026-10-25 at the Week-14 close.)*

Target-group background (all Mammalia, tiger excluded — Decision 5) as the
effort proxy.

- **Density surfaces (Decision 22, Week 13):** effort (the clean Mammalia
  background), tiger records and city/town settlements, with a quartic
  kernel of 20 km radius. The tiger surface is not published.
- **In the model (Decisions 23 and 24):** the target-group background of
  the model is the main bias correction; the city/town surface is a bias
  covariate in one sensitivity run only.
- **Getis-Ord Gi\* (Decision 23 point 8):** one Gi* of the effort and one
  of the tiger records in the Phase-1 form, for a comparison with the
  Phase-1 Ranthambore cold spot. The tiger Gi* is never published. A
  numbered Decision fixes the settings before any Gi* is computed (Week 16
  in the plan draft of 2026-10-25).
  *(2026-11-07, Decision 26: four Gi\* on the 0.2° model cells, each tiger
  set against the effort Gi\* of its observer group; no comparison with
  Phase 1. The tiger Gi\* cannot show a cold spot (Decision 26 point 6).)*
  *(2026-11-07, Week 16, as run: at 50 km, the effort Gi\* of iNaturalist
  has 654 `hot` cells and no `cold` cell (1,408 `cold` cells at the 75 km
  QA band); `fig_06_effort_gistar.png` shows it. The effort Gi\* of all
  datasets has 559 `hot` cells (a table only). The tiger Gi\*: 200 `hot`
  cells (the obscured set), 85 of them also `hot` in the iNaturalist
  effort Gi\*; 52 (the 5 km set), 20 of them also `hot` in the effort Gi\*
  of all datasets. QA 113 of 113.)*
- No ratio of the tiger and the effort surfaces.

### 5.6 Story site (Decision 28; Stage 4)

*(Added 2026-11-21 at the Week-18 close.)*

- **Pages:** seven Quarto pages in `site/` — Story, Growth, Connectivity,
  Habitat, Check (the SDM-based check of Decision 27), Methods, Data &
  References. The narrative is the author's (Week 21 since W19a).
- **Outputs on the pages:** the figures `fig_01`–`fig_08`, and the tables
  of 60 rows or fewer; a longer table is a link to its CSV file in the
  repository. In Week 18 each figure is its PNG file as a static stand-in;
  from Week 19 an interactive map or chart takes its place where the rule
  of the pending item "Published layers" (Decision 29) allows its layer
  (`fig_01` is an interactive chart).
- **The build:** `scripts/11_build_site.R` STEP 18.1 copies the figures
  into `site/figures/` and writes the tables as include files in
  `site/tables/`; the pages hold no R code, and the Action renders with
  Quarto only (pinned to 1.10.18). STEP 18.2 checks the render
  (`tbl_20_site_qa.csv`).
- **Publication:** each push to `main` that changes `site/**` deploys the
  site (`gh-pages`). The publish check of Decision 28 point 8 runs before
  each write and on the render: no position finer than a 10 km cell, no
  layer before the rule of "Published layers", no tiger Gi\*, the `<3`
  rule of `tbl_15_occ_by_reserve.csv`.

---

## Decision log

### Decision 1 — "Occupancy" reframed as habitat suitability (SDM)
**Date:** 2026-09-06
**Choice:** Model habitat suitability with `maxnet`, not occupancy.
**Reason:** Occupancy needs a detection history (repeat visits to fixed sites).
Opportunistic GBIF tiger records cannot supply one; Phase 1 kept only ~116 clean
baseline points and showed strong observer bias. SDM is defensible with these
data; occupancy is not. Framing is fixed before any modelling so the claim is
not overstated later.

### Decision 2 — Analysis unit is the reserve, rolled up to region/state
**Date:** 2026-09-06
**Choice:** Reserve-level analysis; landscape complex and state as roll-up units.
**Reason:** Connectivity is inherently reserve-to-reserve, and growth data is
reserve-level. Country-level growth is already known (1,411 → 3,682); it is a
framing number, not the analysis. Regional roll-up carries the narrative.

### Decision 3 — Analysis CRS EPSG:7755 (national), not UTM 43N
**Date:** 2026-09-06
**Choice:** EPSG:7755 (India NSF LCC) for all analysis.
**Reason:** The study extent is national. A single UTM zone distorts across the
country. A national conformal/equal-area frame is appropriate for country-wide
distance and area work.

### Decision 4 — Reserve boundary source and area basis
**Date:** 2026-09-07
**Choice:** Use the NTCA Decision Support System `PA_TR_Corridor_Final` KML as
the single geometry source for reserve boundaries and corridors. Do not use it
for reserve area. Compute all area and density metrics from the official NTCA
census total area (core + buffer), not from the KML polygon geometry.

**Reason (what the Week-2 check found):**
Task 2.1 tested each candidate source against the 58 official tiger reserves.
The result removed two of the three options and showed a shared limit in the
rest.

1. **Authoritative WII/NTCA all-reserve boundary layer — not available.** The
   WII PAN portal needs a login or a purchase. Bhuvan shows protected-area
   vectors but does not let you download them. No open all-reserve TR vector was
   found.
2. **WDPA (Protected Planet) — no national data for India.** The India country
   profile states, for both the WDPA and the WD-OECM: "Number of national
   designations only = 0". The public WDPA India extract holds only
   international designations (Ramsar sites, World Heritage Sites, one Biosphere
   Reserve) — 63 polygons, no national parks, no sanctuaries, no tiger reserves.
   India has not shared its national protected-area geometry with the WDPA. WDPA
   cannot supply reserve boundaries.
3. **KBA and the NTCA KML — both hold the core protected area, not the legal
   tiger-reserve extent.** A name match against the 58 reserves found:
   - KBA: 51 of 58 reserves, median area deviation 47 % from the legal total.
   - NTCA KML: 55 of 58 reserves, plus the corridor geometry, median deviation
     55 % from the legal total.
   The deviations are almost all negative (for example Kaziranga -65 %, Manas
   -82 %, Buxa -95 %). Both sources store the core national park or sanctuary
   polygon, not the notified core-plus-buffer tiger-reserve extent. This is the
   opposite of the Phase-1 KBA problem (which was area *inflation* from a
   buffer-inclusive polygon); at national scale the sources under-state area
   because they carry the core protected area only.

**Why the NTCA KML, and why area comes from the census (Option C):**
- The KML is the authoritative NTCA source, has the best coverage (55 of 58),
  and is the only source that also carries tiger corridors — which the
  connectivity track (priority 2) needs. One source, one licence.
- No open source holds legal tiger-reserve extents, so the boundary geometry is
  used for mapping and connectivity only. Reserve area and density come from the
  official NTCA census figures (the 58-reserve core/buffer/total table). Density
  is census population divided by official total area — never divided by the KML
  polygon area. This removes the area error from every reported metric.
- This follows the sibling Phase-2 project, which already treated this KML as
  authoritative for approximate extents only and paired it with the NTCA/ISFR
  tabular data.

**Carried limitations (added to the Limitations section):**
- The KML is a July-2022 infrastructure-clearance dataset, not peer-reviewed
  research spatial data. It is authoritative for approximate extents only.
- KML geometry is the core protected area, not the legal tiger-reserve extent.
  All published reserve polygons must state this basis. Area and density never
  use the polygon geometry.
- Coverage is 55 of 58. Three reserves are not found by name (Amrabad,
  Pilibhit, Dholpur-Karauli) and two matches are false (Bor matched Great
  Himalayan NP; Kamlang matched Namdapha-Kamlang). These are resolved by hand
  during the Week-3 boundary build, not now.
  *(As built — see the Week-3 change log: the "false matches" were name-lookup
  artefacts. Bor and Kamlang both have correct in-state polygons and are matched.
  The true gaps are the three reserves above.)*
- Corridor centrelines in the source KML are largely unnamed; names are assigned
  during the connectivity track (as in Phase 2).
  *(As built: the corridors are named polygons — the `Corridor` field carries a
  name, some blank — not unnamed centrelines. See the Week-3 change log.)*

**Verification artefacts:** `scripts/00c_verify_wdpa_boundaries.R` (WDPA check),
`outputs/tables/tbl_00_kba_tr_match.csv` (KBA match), and the NTCA-KML match run.

### Decision 5 — Target-group background is Mammalia only, not all vertebrates
**Date:** 2026-09-07
**Choice:** Build the SDM target-group background from all Mammalia occurrences
(tiger excluded), 2006–2022, national extent. Do not use the all-vertebrate
background that the sibling Bay Area project used.
**Reason:** The target-group method assumes the background taxa share the focal
species' sampling bias (Phillips et al. 2009; Barber et al. 2022). In India that
holds for mammals but not for all vertebrates:
- Birds (Aves) are recorded by a very large, separate birdwatcher/eBird
  community whose spatial bias (wetlands, coasts, IBAs) differs from the
  mammal-observer bias that shapes tiger records. Including birds would model
  birder effort, not tiger-relevant effort, and would swamp the mammal signal.
- Fish and amphibians are recorded by aquatic surveys — a different footprint
  again.
Mammalia is the widely used target group for mammal/carnivore SDMs and matches
how tigers are recorded (sightings, camera traps, sign). The Bay Area project
used all vertebrates because it built an *occupancy* non-detection history (any
vertebrate record = "someone surveyed here"); this project uses a target-group
*SDM*, where the shared-bias criterion governs and mammals are correct.
**Open sub-choice (Week 13/14):** all Mammalia vs a narrower large-bodied guild
(carnivores + ungulates, the camera-trap/sighting group). Pulled all Mammalia
now; the narrowing is decided from observed volumes at model fit, not here.

### Decision 6 — Census figure type and growth-series baseline
**Date:** 2026-09-12
**Choice:** For the growth track, use the **within-reserve SECR** per-reserve
estimate from each round that publishes one — **2014, 2018, 2022**. Baseline the
all-reserve growth series at **2014**. Do **not** build an all-reserve
2006→2022 series from the census reports. Treat **2006 and 2010** as
**7-reserve Phase-1 context only**, extracted from landscape-chapter prose and
labelled as a different spatial unit, never mixed into the all-reserve series.

**Reason (what task 4.1 found when locating the per-reserve tables):**
The five rounds do not report reserve-level population the same way.

1. **2014 / 2018 / 2022 — per-reserve SECR tables.** Each has a single table of
   within-reserve estimates:
   - 2014 — Table 2.2 (pp. 22–23), 44 reserves, `Tiger Population` midpoint with
     `Lower SE Limit` / `Upper SE Limit`.
   - 2018 — Table 3.4 (pp. 42–43), 50 reserves, `Number` + `SE`, split into
     "tigers **within** the reserve" and "tigers **utilising** the reserve".
   - 2022 — Table I.3.3 (pp. 28–29), ~56 reserves, `value ± SE`, same
     within/utilising split. (Its PDF text layer is corrupt; values must be
     transcribed from a page raster.)
   The comparable figure is the **within-reserve** column (2014 has only the one
   column; 2018 and 2022 split, and the "utilising" column double-counts tigers
   shared between abutting reserves — the 2018 report states the within figure is
   the one to use).
2. **2006 / 2010 — no per-reserve table.** The finest tabulated unit is
   **state × landscape complex** (Table ES.1 in each). Reserve-anchored numbers
   exist only in **landscape-chapter prose** (e.g. 2006: Panna "89 (± 1 se range
   73–105)", Pench "33 (27–39)"; 2010: Kanha "60 (45–75)", Ranthambhore "30–32").
   These are: **partial** (~18 reserves in 2006, ~26 in 2010, not all 58);
   **double-sampling**, not SECR; and estimated over the **reserve + surrounding
   occupied forest** (the "source population"; occupancy area typically exceeds
   the reserve), not the within-reserve boundary. Naming blends reserve and
   landscape ("Panna landscape", "Kanha-Pench"), so mapping to `unit_id` is a
   hand judgement, not a string join.

**Why baseline at 2014, not 2006:**
- Splicing a 2006/2010 reserve-and-surrounds prose figure to a 2014+
  within-reserve SECR figure mixes two spatial units and two methods in one
  series. It would **understate** early density (larger denominator area) and
  **understate** growth, an artefact that looks like a real trend.
- Coverage is incomplete before 2014, so an all-reserve 2006/2010 column would be
  mostly missing anyway and would force imputation on the least comparable rounds.
- The country-level 2006→2022 trajectory (1,411 → 3,682) is already the framing
  number (Decision 2); the all-reserve *reserve-level* series is what 2014 onward
  supports cleanly.
- Phase 1 already reconstructed 2006/2010 for its **7 featured reserves** from
  exactly these chapters. Those stay available for the 7-reserve narrative, with
  an explicit note that they are reserve-and-surrounds, double-sampling figures.

**Consequences for the pipeline:**
- The growth metrics (absolute change, % growth, AAGR) are computed on the
  2014/2018/2022 series. `baseline_year` in `stats_reserve_census_7755.gpkg` is
  2014 for reserves present in the 2014 table, later where a reserve first
  appears (e.g. Amrabad, Mukundara, Rajaji-2018; several reserves 2022-only).
- Reserves notified after 2022 (Guru Ghasidas-Tamor Pingla, Veerangana
  Durgavati, Ratapani, Madhav, Dholpur-Karauli) have **no census figure in any
  round** and carry `NA` population with a flag; they map but do not enter growth
  stats.
- This resolves the **baseline** part of the [Week 4] missing-year question
  (series starts 2014; 2006/2010 are not an all-reserve baseline). The remaining
  part — reserves absent from a round within the series — is fixed in Decision 7.
- Locators for every round are recorded in
  `outputs/tables/tbl_04_census_source_map.csv` (task 4.1).

### Decision 7 — Missing-year census handling (leave `NA`, no imputation)
**Date:** 2026-09-12
**Choice:** Where a reserve has no census figure in a round, **store `NA`**. Do
**not** carry forward, interpolate, or gap-fill population values. Growth metrics
are computed only over the rounds a reserve actually has, and each reserve's
`baseline_year` is its **first round with a figure**. The Singh & Sen (2015)
gap-fill is **not** used in the all-reserve series.

**Reason (what the gap structure actually is):**
Across the three SECR rounds that form the series (Decision 6), the per-reserve
availability is not a scatter of random holes — it is almost entirely
**left-censoring** (a reserve enters the series when it is first notified /
first estimated) with **no true internal gaps**:

- **42 reserves** are present in all three rounds (2014, 2018, 2022).
- **~5 reserves** first appear in **2018** (Kamlang, Orang, Mukundara, Amrabad,
  Rajaji) — no 2014 figure because they were not yet estimated as reserves.
- **~5 reserves** first appear in **2022** (Navegaon-Nagzira, Ramgarh Vishdhari,
  Srivilliputhur-Meghamalai, Ranipur, Sundarban within-figure) — 2022 baseline.
- **5 reserves** (Guru Ghasidas-Tamor Pingla, Veerangana Durgavati, Ratapani,
  Madhav, Dholpur-Karauli) have **no figure in any round** (post-2022
  notifications) — they map but carry `NA` population and are excluded from
  growth stats.
- **No reserve** is present-then-absent-then-present within 2014–2022. The one
  apparent "2014+2018 but not 2022" case (Satpura) is a name-match artefact; its
  2022 figure exists. So there is no genuine interior hole to interpolate across.

**Why `NA`, not the alternatives — evaluated:**
- **Carry-forward** (repeat the previous round's value): fabricates stability.
  For a late-entry reserve there is no previous value to carry; for a real reserve
  it would invent an unchanged population and bias AAGR toward zero. Rejected.
- **Interpolate** (linear between bracketing rounds): needs an interior gap to
  interpolate across, and the data has none. It would only ever apply to
  left-censored reserves, where there is nothing on the left to interpolate from.
  Inapplicable by construction. Rejected.
- **Singh & Sen (2015) gap-fill:** it fills the **2006–2010** Bandipur/Nagarahole
  gap. Decision 6 already excludes 2006/2010 from the all-reserve series, so this
  fill has no target in the series. Kept only as optional context for the
  7-reserve Phase-1 panel, clearly labelled as a secondary source. Not entered as
  primary census data.
- **Leave `NA` (chosen):** honest about coverage, keeps every stored value a real
  published SECR figure, and matches the pre-registration discipline (no invented
  data before results are seen). Growth over a shorter observed span is still
  valid; a reserve with only a 2022 figure simply has no growth metric yet.

**Implementation consequences:**
- `pop_<year>` is `NA` for any (reserve, round) with no published figure.
- `baseline_year` = earliest round with a non-`NA` figure (2014 for the 42-reserve
  core; 2018 or 2022 for late entries).
- `change_abs`, `change_pct`, `aagr` use each reserve's own baseline→2022 span;
  reserves with a single round get `NA` growth metrics, not a fabricated 0.
- `density_2022` needs only the 2022 figure and the census area, so it is
  available for every reserve with a 2022 row regardless of history.
- The five never-estimated reserves are flagged (a `census_status` note) so they
  are visibly "mapped, not measured" rather than silently missing.

This closes the **[Week 4] Missing-year census handling** pending item.

### Decision 8 — Reserve area source (core+buffer notified total; A1-revised)
**Date:** 2026-09-13
**Choice:** Set each reserve's `area_km2` (the Decision-4 census/notified area) to
the **NTCA-notified core + buffer total**, for all 58 reserves, `area_source =
ntca_notification`. Assemble it from the NTCA / state tiger-reserve notifications
(consolidated in the Wikipedia "Tiger reserves of India" table, which cites the
NTCA notifications and FSI ISFR 2021). Use **FSI ISFR 2021 Ch.4 as a cross-check
only**, never as the area value. Do not use the KML polygon area (Decision 4).

**Reason (what task 5.1 found across three source classes):**
1. **The census reports carry no area table.** Read directly: 2018 Table 3.4
   (pp.42-43, clean text) and 2022 Table I.3.3 (pp.28-29, page raster) each have
   four columns only — State, Tiger Reserve, Within +-SE, Utilising +-SE. No
   area column; no area annexure. Area is only in scattered per-reserve prose.
2. **ISFR 2021 Ch.4 does NOT carry the notified area.** On reading the chapter
   (image-only PDF; read from page rasters), its per-reserve area column
   (Table 4.5) is "**Area as per digitized Tiger Reserve Boundary**", source
   **WII Dehradun** — a GIS polygon area, not the legal notified core+buffer
   total. Its 52-reserve total is **74,710.53 km2** (report's own figure;
   independently re-summed to 74,710.41 from the transcribed column), far below
   the all-India notified total of ~84,487 km2. This is the same *class* of
   quantity Decision 4 rejected for the KML. ISFR also covers only 52 of 58.
   -> ISFR cannot be the area source; it is demoted to a cross-check.
3. **No single downloadable NTCA file lists all-58 core/buffer/total.** NTCA
   publishes the national aggregate (84,487 total; 46,701 core; 38,244.74 buffer)
   plus per-reserve notifications. The consolidated per-reserve notified figures
   are the Wikipedia table (citing those notifications). Assembled here for all 58.

**Cross-checks (raise confidence):**
- Sum of the 58 notified totals = **84,507 km2** vs NTCA stated **84,487**
  (0.02% apart). Sum core = 46,693 vs 46,701. Essentially exact.
- **ISFR cross-check (52 reserves, `tbl_05b_isfr_area_crosscheck.csv`):** median
  |difference| between ISFR digitized area and the notified total is **5.2%** —
  close for most reserves, validating the notified figures. **15 reserves diverge
  >15%** (WII polygon vs legal extent genuinely differ): most extreme Bor -84%,
  Orang -84%, Ramgarh Vishdhari -80%, Srivilliputhur-Megamalai -51%, and
  Palamau +75%. Density uses the notified total, so these do not affect any metric;
  they are flagged in `tbl_05` `notes`.
- Two-Pench collision handled: unit_id 23 = Pench (MP) total 1179.63; unit_id 33 =
  Pench (MH) total 741.22 (MP figure independently confirmed by its notification:
  core 411.33, buffer 768.30).

**Consequences for the pipeline:**
- `outputs/tables/tbl_05_area_source_map.csv` holds per-reserve core/buffer/total,
  `area_source = ntca_notification`, the ISFR cross-check columns, and a
  confidence grade (high where ISFR agrees within 15%; medium where ISFR diverges
  >15% or the reserve is post-2021 with no ISFR row).
- `area_total_km2` overwrites `boundary_reserves` `area_km2` in Week-5 `scripts/03`
  (task 5.4); `area_provisional` -> FALSE; `area_source` copied from this table.
- `density_2022 = pop_2022 / area_total_km2 * 100` (task 5.5) uses the notified total.
- `total` is used as given, not recomputed from core+buffer. Two rows have a source
  core+buffer != total quirk (Madhav -120; Sahyadri +11.88) — flagged, harmless.

**Open verification (does NOT block Week 5):**
- The notified figures were consolidated via Wikipedia (citing NTCA/FSI), not read
  from 58 individual notification PDFs. They pass both national-total and ISFR
  cross-checks. If a reserve-level value is ever disputed, confirm against that
  reserve's NTCA/state notification; record the locator in `tbl_05` `source_ref`.
- ISFR provenance is now correct: ISFR is a cross-check column, not the area source.

### Decision 9 — Real within-reserve zeros in growth metrics
**Date:** 2026-09-19
**Choice:** A published `0` is a **real within-reserve figure**, not missing data
(Decision 7), and is carried into the growth metrics as follows.
- `change_abs = pop_2022 - pop_baseline` is **always computed** where the reserve
  has a real two-round span and both endpoints are present — a zero at either
  endpoint does not make it `NA`.
- **Zero baseline** (`pop_baseline == 0`, e.g. Mukundara Hills, `unit_id` 42, a
  0→1→1 trajectory): `change_pct` and `aagr` are **`NA`**, because both divide by
  the baseline and a 0→N change is undefined as a ratio. These reserves are marked
  `growth_zero_flag = TRUE` so the `NA` is visibly **ratio-undefined**, not
  missing data.
- **Zero endpoint in 2022** (`pop_2022 == 0`, `pop_baseline > 0`, a real decline
  to local extirpation — e.g. Kamlang, Dampa, Kawal, Satkosia): `pop_2022` is a
  valid numerator, so `change_pct = -100` and `aagr = -100`%/yr are **computed and
  reported as-is**. These are not flagged (`growth_zero_flag = FALSE`) — the value
  is real, not a special-cased `NA`.
- No metric ever stores `Inf` or `NaN`.

**Reason:**
1. **A subtraction is defined at zero; a ratio is not.** `change_abs` needs no
   guard — 0→1 is +1, 12→0 is −12. Only the ratio metrics (`change_pct`, `aagr`)
   have a zero **denominator** problem, and that occurs only when the **baseline**
   is 0. Guarding on the baseline, not on "any zero", keeps every defined value.
2. **A zero baseline is genuinely undefined as growth, not −∞ or 0.** Mukundara's
   0→1 is real recovery, but "percent growth from 0" and "annual growth rate from
   0" have no finite value. Reporting `NA` (flagged) is the honest statement;
   inventing a number (or `Inf`) would misrepresent it. `change_abs = +1` already
   carries the real information for this reserve.
3. **A real decline to 0 is defined and informative.** `pop_2022 = 0` after a
   positive baseline is a −100% total change and a −100%/yr annualised rate — a
   true statement about a reserve that lost its within-reserve tigers over the
   observed span. `NA`-ing it would hide a conservation-relevant result; the
   effort/interpretation caveats belong in the narrative, not in a suppressed
   cell. (This is the wider scope task 6.5 asks for — both endpoints — beyond the
   baseline-only framing of the original pending item.)
4. **The flag separates two kinds of `NA`.** After this Decision the growth
   columns carry `NA` for three distinct reasons: single-round reserves (no span),
   `pop_2022` missing (Sundarbans), and zero baseline (ratio-undefined). Only the
   third is a *modelling* `NA`; `growth_zero_flag` marks it so a reader (and the
   Week-7 visuals) never confuses "we cannot compute a rate from 0" with "no data".

**Implementation consequences:**
- `change_abs`: computed wherever a two-round span exists (task 6.2); `NA` only
  for single-round reserves and reserves with a missing endpoint (Sundarbans, the
  5 flagged).
- `change_pct = change_abs / pop_baseline * 100`: `NA` where `pop_baseline == 0`;
  otherwise computed (including −100 for a real 2022 zero).
- `aagr = (pop_2022 / pop_baseline)^(1 / (2022 - baseline_year)) - 1`, as a
  percent: `NA` where `pop_baseline == 0`; otherwise computed (including −100 for
  a real 2022 zero). Single-round reserves have a zero-length span → `NA`, never a
  divide-by-zero.
- New column `growth_zero_flag` (logical) on `stats_reserve_census_7755.gpkg` and
  in `tbl_01_reserve_growth.csv`: `TRUE` iff the reserve has a real two-round span
  and `pop_baseline == 0`. In the current data this is Mukundara Hills only.

This closes the **[Week 6] Zero-baseline handling** pending item.

### Decision 10 — Covariate-stack cross-band NA policy (common mask; gHM gap-fill deferred)
**Date:** 2026-09-20
**Status:** **Closed 2026-09-26.** The common mask stands on the rebuilt stack
(Decision-11 gHM fill; land cover and terrain fixed at source, Decisions 12 and
13). Final: 3,067,467 complete-case cells of 3,067,565 India-grid cells; 98
dropped (91 water cells beyond the gHM fill + 7 no-class cells at WorldCover
tile corners). See the `postfill_d13` outcome under Decision 13. Confirmed
on the correctly written (`FLT4S`) stack by the `postfill_d13f` re-check.
**Choice:** In the assembled covariate stack `cov_stack_1km_7755.tif`
(`scripts/06_build_covariate_stack.R`, task 8.5), apply a **common NA mask**: a
cell is kept only where **all six bands** (`landcover`, `ghm`, `elev`, `slope`,
`tri`, `dist_road_m`) are non-`NA`; if any band is `NA` in a cell, the whole cell
is set `NA` across every band. Do **not** gap-fill any band now. A gHM
coastal/edge gap-fill is **deferred to Week 9**, to be done only if a per-reserve
relevance check shows the trimmed cells matter for the connectivity / SDM extent.

**Reason (what the Week-8 QA showed):**
- The Week-9 resistance surface and the Week-13+ `maxnet` SDM consume the stack
  as a multi-band predictor and need **complete cases** — no band should present
  a partial covariate vector for a cell. The common mask guarantees that.
- The bands do not share an identical valid footprint. Valid cells before the
  mask (`tbl_10`, `n_valid_before`): landcover 3,067,578; elev / slope / tri
  3,067,585; dist_road_m 3,067,565 (= the India grid exactly); **gHM
  3,012,007** — it is the **binding NA layer**. *(Correction, 2026-09-26: this
  Decision first cited `tbl_10` for these counts, but the Week-8 `tbl_10` held
  after-mask counts only, and it carried an unfilled figure. `scripts/06` now
  writes `n_valid_before` and `n_dropped_by_mask` to `tbl_10`; the figures here
  are from the 2026-09-26 re-run.)* gHM was built by a
  windowed 300 m COG read reprojected by bilinear (`scripts/01` Block 5); its
  valid extent is slightly smaller than WorldCover/terrain along the coast/border
  and at small interior water/fill gaps.
- The common mask therefore trims every band to gHM's footprint: **complete-case
  cells = 3,010,738 (98.15% of the 3,067,565-cell India grid); 56,827 India-grid
  cells (1.85%) lost** (the `dist_road_m` row of `tbl_10`, whose footprint is the
  India grid exactly). **55,049** are cells where only gHM is `NA`; the other
  **1,778** are India cells with no land-cover class (an edge offset found on
  2026-09-26 — see Decision 12). *(Corrected 2026-09-26. The Week-8 text gave
  "~56,840 (~1.8%)"; that was the landcover-band drop, which counted 1,791
  cells outside the India polygon and none of the 1,778 India cells without a
  class. An earlier correction called the landcover excess a "+13 halo"; +13
  is only the net of those two figures.)*

**Why defer the gap-fill rather than fill or close now:**
- Filling gHM's `NA` fringe (a focal/nearest-fill of the edge) is a covariate
  *treatment* choice, not a stacking mechanic. Making it inside the Week-8
  assembly step would bury an analytical decision in a mechanical one.
- Whether the 1.85% loss matters is an **empirical question not yet checked**:
  the concern is specific reserves on the coast/edge (Sundarbans mangrove edge,
  coastal Western Ghats reserves) losing cells inside their footprint. Deciding
  "no fill, ever" before that check would be the same premature closure the
  pre-registration discipline avoids; deciding "always fill" would add an
  unvalidated covariate edit.
- **Week-9 action:** before the resistance surface is built, intersect the
  dropped-cell set with the reserve/corridor footprints. If material coverage is
  lost inside a reserve, apply a bounded gHM edge gap-fill and re-stack (a new
  numbered Decision recording the fill method and radius); if not, the common
  mask stands as final and this Decision closes with "no fill needed".

**Consequences for the pipeline:**
- `cov_stack_1km_7755.tif` is the complete-case stack (six bands, common mask).
- `tbl_10_covariate_stack_qa.csv` records, per band, the valid cells before the
  mask (`n_valid_before`), the cells the mask removed (`n_dropped_by_mask`), and
  the complete-case count after the mask (`n_valid`), so the coverage cost is a
  saved figure, not a console figure. *(The first two columns were added on
  2026-09-26; see the change log.)*
- The interim single-purpose layers (`cov_distroad_1km_7755.tif` and the Week-2
  `cov_*_1km_7755.tif`) are **not** common-masked, so a Week-9 gap-fill can start
  from gHM's own footprint without re-deriving the others.

### Decision 11 — gHM gap-fill relevance rule (resolves Decision 10)
**Date:** 2026-09-26 (fixed **before** the check was run)
**Choice:** Decision 10 deferred a gHM gap-fill until a relevance check. The
rule for that check, and the fill used if it triggers, are fixed here. The
parameters live in `R/00_config.R` (`GAP_*`); `scripts/07_connectivity.R`
STEP 9.2 applies them.

1. **Footprint units** (each checked on its own):
   - the 55 reserve polygons with KML geometry;
   - the 59 NTCA corridor polygons (`boundary_corridors_7755.gpkg`, written by
     `scripts/02` in task 9.2a);
   - a **10 km ring outside each reserve polygon** (`GAP_BUFFER_M = 10000`), the
     approach zone that a least-cost path must cross to leave a reserve.
   The 3 geometry-absent reserves (Amrabad, Pilibhit, Dholpur-Karauli) cannot
   be checked; they are listed, not counted.
2. **Cell membership:** any 1 km cell the polygon touches
   (`terra::extract(touches = TRUE)`). Only India-grid cells count.
3. **Cells counted:** land cells — WorldCover class ≠ 80 (permanent water,
   `GAP_WATER_CLASS`). Dropped water cells are reported but not counted. An
   India cell with no WorldCover class counts as land.
4. **Materiality:** a unit is materially affected if **≥ 5 %** of its land
   cells are dropped (`GAP_MIN_PCT`) **or ≥ 25** land cells are dropped
   (`GAP_MIN_CELLS`; 25 km²).
5. **Outcome:** if **any** unit is materially affected, apply the fill (point 6),
   rebuild the stack, and re-run STEP 9.2 on the rebuilt stack. If **none** is,
   Decision 10 closes with "no fill needed" and the common mask is final.
6. **Fill method (used only if point 5 triggers):** fill a `NA` gHM cell with
   the mean of the valid gHM cells in its 3 × 3 neighbourhood (`GAP_FILL_WINDOW`),
   `NA` cells only (`terra::focal(..., na.policy = "only", na.rm = TRUE)`).
   Repeat up to 5 passes (`GAP_FILL_MAX_ITER`), so no filled cell is more than
   5 km from real gHM data. Fill only cells where the other five bands have
   values. Cells still `NA` after 5 passes stay `NA`.

**Reason and sources:**
- **Why a buffer, and why 10 km.** The reserve polygons are core-PA polygons
  that under-state the reserve (Decision 4), and a least-cost path starts at the
  polygon edge. So the zone just outside each polygon matters for connectivity
  as much as the polygon. Two independent bases give about 10 km:
  - *Policy.* India's default eco-sensitive zone around a protected area
    extends up to 10 km (Wildlife Conservation Strategy 2002; MoEF 2011 ESZ
    guidelines), and the guidelines include connectivity areas in that zone.
    Indian policy therefore already treats a zone of up to 10 km as the area
    that affects a protected area.
  - *Tiger ranging.* Mean resident female home ranges from Indian telemetry are
    56.4 km² in the Sundarban (Naha et al. 2016) and 73.6 km² in Panna
    (Sarkar et al. 2016). As circles, these have diameters of about 8.5 km and
    9.7 km. A 10 km ring is therefore about one female home-range width: the
    distance a resident animal's range reaches beyond the boundary.
  - *Rejected — narrower.* Yumnam et al. (2014) buffered least-cost corridors
    by 1.5 km, but that is a corridor **width**, not a reserve approach zone.
    It would test too few cells at the reserve edge.
  - No study was found that sets a buffer for this exact purpose (a
    covariate-coverage check). The value is a documented judgement from the
    two bases above.
- **Why 25 km² / 5 %.** 25 km² is less than half of the mean resident female
  ranges above (56.4 and 73.6 km²), so a loss below it is unlikely to remove a
  whole female territory's worth of habitat from a path or a suitability
  pattern. It is above the smallest female ranges reported in high-prey sites
  (about 10 km², reviewed in Naha et al. 2016), so it is not a lenient bound
  there. The 5 % share catches small units (for example narrow corridors),
  where fewer than 25 cells can still be a large fraction. **No published
  source gives the 5 % value; it is a judgement call** and is recorded as one.
- **Why land cells only.** A dropped water cell has no effect on the check's
  purpose: water will get a high resistance under the Week-9 land-cover values
  and adds nothing to an SDM. Counting it would make coastal units fail on sea
  and river channels. *Caveat carried to task 9.3:* Naha et al. (2016) studied
  tiger movement across water channels in the Sundarban, so treating water as
  a barrier there needs its own check when the resistance values are decided.
- **Why this fill.** The gaps are at gHM's coastal/border edge and small
  interior gaps (Decision 10). A neighbourhood mean of the valid cells is the
  standard way to fill small raster gaps, and it matches how gHM was already
  resampled (bilinear, `scripts/01` Block 5). The 5-pass bound keeps every
  filled value within about one female home-range radius (≈ 4.8 km for 73.6 km²)
  of real data, so the fill does not invent human-pressure values far inland or
  offshore. **No published study was found that prescribes a fill method for
  gHM edge gaps;** the method is a general raster technique
  (`terra::focal`, Hijmans), chosen before the result is known.

**Consequences:**
- STEP 9.2 writes `data/interim/cov_commonmask_dropped_1km_7755.tif` and
  `outputs/tables/tbl_11_ghm_gap_relevance.csv`, and prints the outcome.
- The outcome (triggered or not) is recorded in this document **before** the
  resistance STEPs (9.5+) are written.
- If triggered, where the fill code lives (in `scripts/06`, which builds the
  stack, or elsewhere) is decided then; the method itself does not change.

**Outcome — pre-fill check (2026-09-26): TRIGGERED.**
Source: `outputs/tables/tbl_11_ghm_gap_relevance_prefill.csv` (172 rows: 169
checked units + 3 geometry-absent reserves) and
`data/interim/cov_commonmask_dropped_prefill_1km_7755.tif`.
- The 56,827 dropped India-grid cells are 27,880 water (class 80) and 28,947
  land; the largest land class is cropland (class 40, 17,329 cells).
- **27 of 169 units are materially affected:** 16 of 55 buffer rings, 5 of 55
  reserves, 6 of 59 corridors. 17 fail on the 25-cell count only (share below
  5 %; mostly large buffer rings), 7 on the 5 % share only (small corridors and
  Orang), and 3 on both (Sundarbans reserve and ring, Kaziranga reserve).
- Largest losses: Nagarjunsagar-Srisailam ring 199 land cells (3.77 %; its
  polygon is over-extended, Decision 4 limitation); Sundarbans reserve 177
  (12.27 %); Satpura ring 69; Sundarbans ring 52 (10.06 %); Nagarjunsagar-
  Srisailam reserve 48.
- *Likely cause (hypothesis, not tested):* gHM is `NA` over water, and the
  bilinear resample in `scripts/01` sets a cell `NA` when a neighbour is `NA`,
  so land cells next to water are lost. Several failing units are inland next
  to reservoirs or large rivers (Nagarjunsagar/Srisailam, Satpura, Kali,
  Mukundara), which fits this.

**Implementation of the outcome (2026-09-26; process choices, not a new
Decision):**
- **Fill location:** `scripts/06` STEP 8.4b, between distance-to-road and
  stacking, switched by `GHM_GAP_FILL <- TRUE` in `R/00_config.R`. `scripts/06`
  stays the only writer of the stack. `tbl_10` gains `n_filled`.
- **Water cells:** the fill works by eligibility (other five bands present), so
  eligible water cells are filled too. Resistance for water comes from land
  cover (task 9.3), so this does not set any resistance value. *(Correction,
  2026-09-26: this became false when Decision 14 added a gHM multiplier for
  every class — in the first resistance build the imputed gHM raised water
  resistance (mean 87.4 against a class value of 50). Decision 16 exempts water
  from the multiplier, which makes the statement true again.)*
- **Pre-fill evidence kept:** `scripts/07` labels its STEP-9.2 outputs
  `_prefill` / `_postfill` from `tbl_10` `n_filled`, so the post-fill re-check
  never overwrites the pre-fill result.
- **If the post-fill re-check still triggers:** stop and decide again before
  STEP 9.3. No extra fill passes are added automatically. (Decision 11 did not
  say what to do in this case; this rule was fixed before the post-fill run.)

**Outcome — post-fill check (2026-09-26): STILL TRIGGERED — 1 unit.**
Source: `tbl_11_ghm_gap_relevance_postfill.csv`,
`cov_commonmask_dropped_postfill_1km_7755.tif`, `tbl_10` (`n_filled` 54,958).
- The fill filled **54,958** gHM cells (passes: 48,929 / 4,431 / 1,124 / 360 /
  114). **91** eligible cells stayed `NA`, all water (class 80). Complete-case
  cells rose from 3,010,738 to **3,065,696 (99.94 %)**; the India-footprint
  loss fell from 56,827 to **1,869** cells. Spot-check means of the unchanged
  bands are within 0.1 % of their sources.
- The 1,869 dropped cells are the **1,778 India cells with no land-cover class**
  plus the 91 water cells. **No dropped land cell is now caused by gHM.**
- The one failing unit is corridor `dhudwa_nepal2`: 6 of 43 land cells
  (13.95 %), all no-class cells. The fill cannot reach them by design (a cell
  with no land cover is not eligible).
- Per the rule fixed before this run, the week stopped for a new decision →
  **Decision 12.**

### Decision 12 — Post-fill trigger: gHM gap closed; land-cover edge offset fixed at source
**Date:** 2026-09-26
**Status:** made **after** the post-fill result (Decision 11 stop rule). It is a
post-result decision and is recorded as one.

**Facts that led to it:**
- After the Decision-11 fill, the remaining loss is not a gHM gap. It is 1,778
  India cells with no WorldCover class (plus 91 water cells > 5 km from gHM
  data).
- **Cause (mostly confirmed):** `scripts/01` masked WorldCover to India on its
  own grid; `scripts/06` resamples that masked layer onto the snapped template,
  which shifts the class edge by about one cell. As built, the landcover band
  had **1,791 cells outside** the India polygon and **no class in 1,778 India
  cells**. A distance check (2026-09-26) put the no-class cells a median 506 m
  from the India boundary, with 75 % within 587 m (min 204 m) — the one-cell
  shift. **But the maximum was 291 km** (mean 975 m): a small number of
  no-class cells are interior gaps that the edge shift does not explain. Their
  cause is not known.
- All 88 unmasked 1 km WorldCover tiles that `scripts/01` cached are on disk.

**Choice:**
1. **gHM:** Decision 10 closes for gHM. The Decision-11 fill resolved the gHM
   gap; the 91 water cells that stay `NA` are accepted (they are more than 5 km
   from gHM data, and water resistance comes from land cover).
2. **Land cover — fix at source.** `scripts/06` STEP 8.3 builds land cover from
   the 88 unmasked tiles (merged in the `scripts/01` order), resamples it
   (nearest) onto the template, and masks it to India **on the template** —
   the same India mask as `dist_road_m`. A guard stops the build if any India
   cell that had a class changes or loses it. `06` also writes the aligned
   land cover to `data/interim/cov_landcover_worldcover2021_aligned_1km_7755.tif`
   for `scripts/07`, and tags the build `lc_source = "tile_cache"` in `tbl_10`.
3. **Re-check:** re-run `scripts/06` and `scripts/07` STEP 9.2 (labelled
   `postfill_d12`). The Decision-11 rule applies unchanged. **Clear →** Decision
   10 closes. **Still triggered →** stop and decide again (the Decision-11 stop
   rule still applies). `scripts/07` now reports how many no-class cells are
   edge cells (within 1.5 cells of the boundary) and how many are interior.
4. The interior no-class cells are **not** addressed by this Decision.

**Rejected:**
- *Extend the gHM fill* — the stop rule forbids extra passes, and gHM is not
  the cause.
- *Majority-class fill of no-class cells* — it would invent land-cover classes
  at borders when the real classes are in the tile cache.
- *Leave the cells `NA`* — the defect has a known cause and a fix that uses
  real data.

**Consequences:**
- Edge-effect gHM cells at these 1,778 locations become eligible for the
  Decision-11 fill once they have a land-cover class, so the rebuilt stack may
  fill slightly more gHM cells than 54,958.
- Terrain and gHM still come from `scripts/01` layers masked on the
  `scripts/01` grid, so the same one-cell shift can exist for them (terrain is
  net +20 against the India count; the split is not measured). Any India cell
  that lacks terrain will show in the `postfill_d12` check as a dropped cell
  with a land-cover class.

**Outcome — `postfill_d12` check (2026-09-26): STILL TRIGGERED — 1 unit.**
Source: `tbl_11_ghm_gap_relevance_postfill_d12.csv`,
`cov_commonmask_dropped_postfill_d12_1km_7755.tif`, `tbl_10`.
- The land-cover fix worked. Guard PASS (no interior class changed or lost).
  India cells with a class rose from 3,065,787 to **3,067,558**; **7** still
  have none, all interior (31–291 km from the boundary).
- The loss did **not** change: 1,869 India cells dropped, 3,065,696
  complete-case cells, `n_filled` 54,958. The 1,771 edge cells that gained a
  class are still dropped: **terrain is `NA` there** (inferred: they have land
  cover and distance-to-road, yet the Decision-11 fill still did not treat them
  as eligible, and terrain is the only other eligibility condition). This is
  the terrain case named in the consequences above.
- Dropped cells now: 1,771 terrain-edge cells (463 of them water) + 91 water
  cells beyond the gHM fill + 7 interior no-class cells.
- Failing unit: corridor `dhudwa_nepal2` (Nepal border), 5 of 42 land cells
  (11.9 %) — terrain-edge cells. The stop rule applied → **Decision 13.**

### Decision 13 — Terrain edge shift fixed at source; interior no-class cells accepted
**Date:** 2026-09-26
**Status:** made **after** the `postfill_d12` result (stop rule). A post-result
decision, recorded as one.

**Choice:**
1. **Terrain — fix at source, the Decision-12 way.** `scripts/06` rebuilds
   elevation, slope and TRI from the cached raw DEM
   (`data/raw/terrain/dem_india_aws_z7_4326.tif`, clipped to India + 5 km) by
   repeating `scripts/01` Block 7 exactly **without its India mask**: slope and
   TRI on the native DEM; bilinear projection onto the `scripts/01` grid (India
   + 5,000 m, 1 km); then the Week-8 bilinear resample onto the template; then
   the India mask **on the template**.
2. **Guard (fixed before the run):** cells whose 5 × 5 neighbourhood lies wholly
   inside India ("core") must match the Week-8 terrain within 0.01 in each band
   (`TERR_GUARD_TOL`; the Week-8 layer is stored as 32-bit float) and must not
   lose a value; otherwise the build stops. Edge cells that gain or change a
   value are counted and reported, not stopped.
3. **Interior no-class cells (7) — accepted.** They are 31–291 km inside India,
   their cause is not known, and they are 7 of 3.07 million cells. `scripts/07`
   prints their cell centres; the list is recorded here after the re-check.
4. **gHM is not rebuilt at source.** It is now the only band masked on the
   `scripts/01` grid, but `scripts/01` read it remotely and kept no local copy;
   a source fix would need a new download. Once terrain is present at the edge
   cells, they become eligible for the Decision-11 fill.
5. **Re-check:** re-run `scripts/06` and `scripts/07` STEP 9.2. `tbl_10` now
   carries `build_tag = "d13"`, so the outputs are labelled `postfill_d13`. The
   Decision-11 rule applies unchanged. **Clear →** Decision 10 closes.
   **Still triggered →** stop and decide again.

**Rejected:**
- *Focal-mean fill of the terrain edge cells* — real values exist in the raw
  DEM.
- *Accept and close now* — every border and coastal edge cell would stay `NA`,
  and Week-10 least-cost paths cross borders at transboundary links (Dudhwa–
  Nepal, Valmiki, Manas–Bhutan, Sundarbans); `NA` cells block paths.

**Consequences:**
- The rebuilt stack should gain up to about 1,771 complete-case cells, and
  `n_filled` should rise (gHM edge cells become eligible).
- Edge-cell terrain values come from the unmasked source, so edge cells that
  already had a value may change slightly (reported by the guard as
  `changed_edge`).
- Decision numbers for Week 9: resistance values (task 9.3) → **Decision 14**;
  barrier road classes (task 9.4) → **Decision 15**.

**Outcome — `postfill_d13` check (2026-09-26): CLEAR. Decision 10 closes.**
Source: `tbl_11_ghm_gap_relevance_postfill_d13.csv` (0 units with any dropped
land cell), `cov_commonmask_dropped_postfill_d13_1km_7755.tif`, `tbl_10`
(`build_tag` d13).
- Decision-12 and Decision-13 guards PASS. Terrain core difference: **0** in
  every band; no core value lost. Terrain now covers all 3,067,565 India-grid
  cells (before: 3,065,794).
- Edge report: 1,771 edge cells gained terrain in each band. Edge cells whose
  value changed by more than 0.01: elevation 8,627, slope 5,298, TRI 8,096.
  These are expected (the Week-8 edge values were interpolated from a masked
  source); the size of the changes was not measured.
- gHM fill: **56,729** cells filled (was 54,958; the edge cells became
  eligible); 91 eligible cells stay `NA`, all water.
- **Complete-case cells: 3,067,467** (100.00 % of the India grid after
  rounding; exactly 3,067,565 − 98). Dropped: **98** = 91 water cells more
  than 5 km from gHM data + 7 India cells with no WorldCover class.
- Spot-check (stack vs source mean): gHM 0.377 / 0.377; elevation 571.309 /
  571.291; slope 2.506 / 2.506; TRI 23.117 / 23.116; distance-to-road 2,044.3 /
  2,045.0; land cover modal 40, 11 classes.
- **The 7 no-class cells (accepted, Decision 13):** cell centres in EPSG:7755 —
  (5294500, 4060500), (5294500, 4059500) ≈ 92.99°E 24.00°N;
  (4697500, 4020500), (4697500, 4019500), (4697500, 4018500), (4697500, 4017500)
  ≈ 86.99°E 24.00–24.03°N; (3500500, 4008500) ≈ 74.99°E 24.00°N. All 7 sit on
  **3° WorldCover tile corners** (24°N with 75°E, 87°E, 93°E). *Likely cause:*
  a seam where `scripts/01` reprojected each 3° tile on its own and snapped it
  onto the shared grid. Not tested further; no unit is affected.
- Elevation minimum in the stack is now **−434.2 m** (edge water cells now
  have terrain) — see the Week-14 pending item.

### Decision 14 — Land-cover resistance values, human-pressure multiplier, Sundarban water, and a sensitivity variant
**Date:** 2026-09-26 (fixed **before** any resistance surface is built)
**Choice:** The baseline resistance surface for Stage 2 is built from land cover
and human pressure; the road barrier (Decision 15) is added after this step.
All values live in `R/00_config.R`; `scripts/07_connectivity.R` STEP 9.5 reads
them.

1. **Class values** (`WORLDCOVER_RESISTANCE`, scale 1 = easiest … 100 = maximum):

   | WorldCover class | Starting value (Week 0) | **Decision 14** | Basis |
   |---|---|---|---|
   | 10 Tree cover | 1 | **1** | Preferred by dispersing tigers (Krishnamurthy et al. 2016; Dutta & Krishnamurthy 2024) |
   | 20 Shrubland | 3 | **3** | Open/degraded forest; negligible resistance in the genetics study (Thatte et al. 2018) |
   | 30 Grassland | 5 | **3** | At 1 km, mostly open dry forest and savanna inside reserves (data check below). *Judgement.* |
   | 40 Cropland | 7 | **10** | Avoided at fine scale but crossed, and crossed fast (Krishnamurthy et al. 2016; Dutta & Krishnamurthy 2024); low resistance in the genetics study (Thatte et al. 2018). Evidence mixed. *Judgement.* |
   | 50 Built-up | 50 | **100** | Dense settlement had the highest resistance in the genetics study (Thatte et al. 2018); dispersers avoided the human-dominated landscape (Dutta & Krishnamurthy 2024) |
   | 60 Bare / sparse | 10 | **10** | No tiger-specific evidence. *Judgement.* |
   | 70 Snow and ice | 100 | **100** | Unchanged; not tiger habitat |
   | 80 Permanent water | 100 | **50** (10 in the Sundarban region, point 3) | Wide water is rarely crossed but is not a barrier (Naha et al. 2016) |
   | 90 Herbaceous wetland | 15 | **3** | Open natural wet habitat, treated like grassland. It has **no** cells in any reserve polygon and covers 0.1 % of India at 1 km, so its effect is small. *Judgement.* |
   | 95 Mangroves | 10 | **1** | Preferred habitat of Sundarban tigers (Naha et al. 2016) |
   | 100 Moss and lichen | 8 | **50** | High alpine; not tiger habitat; 0.3 % of India and absent from reserves. *Judgement.* |

2. **Human-pressure multiplier (gHM):**
   `resistance = min(100, class value × (1 + 4 × gHM))` (`RESIST_GHM_K = 4`,
   `RESIST_MAX = 100`). The factor runs from ×1 (gHM 0) to ×5 (gHM 1).
   Examples: forest at gHM 0.1 → 1.4; cropland at gHM 0.2 → 18; cropland at gHM
   0.6 → 34; built-up → 100 at any gHM. **k = 4 is a judgement value.**
   *(Amended by Decision 16: water (class 80) is exempt from the multiplier.)*
3. **Sundarban water region:** inside the Sundarbans reserve polygon
   (`unit_id` 57) plus a 10 km ring (the Decision-11 `GAP_BUFFER_M`), a water
   cell (class 80) takes **10** instead of 50, before the gHM multiplier. No
   hand-drawn geometry is used.
4. **Sensitivity variant (fixed now):** the same surface with **k = 0** — set
   B without the gHM multiplier, same water region. Written beside the
   baseline and compared with it in Week 10. The comparison metric is fixed
   before the variant's paths are examined.
5. **Order of operations:** class value → Sundarban water override → gHM
   multiplier → cap at 100 → road barrier (Decision 15, task 9.6).

**Reason and sources:**
- **Why class values now, not 1 − suitability.** The national corridor work
  estimated habitat resistance as 1 − Ψ from occupancy and modelled corridors
  between reserves with circuit theory (Jhala et al. 2021; Qureshi et al.
  2014). This project's habitat model (Stage 3) does not exist yet, so Stage 2
  uses literature-informed class values. An SDM-based check follows Stage 3
  (pending item).
- **Movement evidence (central India).** Six GPS dispersal paths: tigers
  preferred forest on rugged ridges at broad scale and avoided the
  agriculture–village matrix at fine scale (Krishnamurthy et al. 2016). Five
  dispersers avoided the human-dominated landscape and moved faster through
  non-forest (Dutta & Krishnamurthy 2024). Genetics: dense settlements and
  high-traffic roads had the highest resistance; degraded forest and
  plantations almost none; the agriculture–village matrix was low (Thatte et
  al. 2018). The shared signal is **human settlement and pressure**, not
  cropland as such — hence the gHM multiplier (point 2) with a moderate
  cropland base value.
- **Why ratios matter.** A least-cost path compares costs. With forest 1 and
  cropland 10, 1 km of cropland costs as much as 10 km of forest; with the gHM
  multiplier, 1 km of busy farmland (gHM 0.6, value 34) costs as much as 34 km
  of forest. The cropland value and k are the most sensitive judgement values,
  which is why the variant (point 4) removes k.
- **Water.** Sundarban tigers crossed about five channels wider than 30 m each
  day (mean width 54 m) and rarely crossed channels wider than 400 m, but one
  male crossed an 800 m river and settled in Bangladesh (Naha et al. 2016). At
  1 km a cell is class 80 only where water is the most common cover, so class-80
  cells are wide water: rarely crossed, not a barrier. Outside the Sundarban no
  peer-reviewed tiger movement evidence on water was found, so water stays at
  50 there. The Brahmaputra valley was considered and **not** included: the
  evidence is grey literature only.
- **Scale.** 1–100 is the common convention. For long-distance movers Keeley et
  al. (2016) recommend transforms that leave much of the landscape at low
  resistance; the low values for the open natural classes follow that
  direction. The transform question returns with the SDM-based check.

**Data check (2026-09-26):** share of 1 km cells by WorldCover class inside the
55 reserve polygons vs all of India (aligned land cover, `scripts/06`):

| Class | Reserves | India |
|---|---|---|
| 10 Tree cover | 75.8 % | 26.1 % |
| 20 Shrubland | 5.6 % | 3.2 % |
| 30 Grassland | 6.8 % | 7.3 % |
| 40 Cropland | 5.8 % | 54.6 % |
| 50 Built-up | 0.0 % (7 cells) | 0.9 % |
| 60 Bare / sparse | 0.2 % | 4.8 % |
| 80 Water | 2.6 % | 1.7 % |
| 95 Mangroves | 3.2 % | 0.1 % |
| 70, 90, 100 | none | 0.7 %, 0.1 %, 0.3 % |

Reserves where a class is ≥ 10 % of cells: grassland in Madhav 35.8 %,
Mukundara Hills 34.2 %, Ratapani 34.1 %, Panna 30.2 %, Sariska 28.2 %,
Sathyamangalam 24.2 %, Ranthambore 23.5 %, Bandipur 20 % and 6 others;
cropland in Orang 31 %, Manas 27.8 %, Sanjay Dubri 23.6 %, Nameri 22.2 %,
Ramgarh Vishdhari 18.2 %, Kaziranga 17.2 % and 5 others; water in Orang 23.9 %,
Sundarbans 20.4 %, Sahyadri 14.2 %, Kaziranga 11.7 %, Bor 11.2 %; mangroves in
Sundarbans 79.2 %. **Limit:** reserve composition shows where tigers live and
where reserves were placed, not how tigers move. It supports the values; it
does not calibrate them. It also changed one basis: class 90 was first
justified by the Kaziranga/Dudhwa/Manas floodplains, but WorldCover does not map
those as class 90 at 1 km.

**Rejected:**
- *Keep the starting values* — mangroves (10) and herbaceous wetland (15) were
  too high for preferred or open habitat; built-up (50) too low; water (100)
  treats a crossable feature as a near-barrier.
- *Land cover + roads only* (the Week-0 plan) — it cannot separate a busy
  village belt from remote farmland, which is the main signal in the studies.
  Kept as the variant.
- *Water 100 everywhere* — isolates the Sundarban islands against the
  telemetry evidence.
- *A Brahmaputra water region* — grey-literature evidence only.

**Consequences:**
- `scripts/07` STEP 9.5 builds the land-cover × gHM surface and the variant;
  STEP 9.6 adds the road barrier (Decision 15); STEP 9.7 writes
  `resist_tiger_baseline_7755.tif` and `resist_tiger_noghm_7755.tif`.
- QA (`tbl_11_resistance_qa.csv`) must show every present class mapped, no
  `NA` inside the complete-case footprint, the value range, and the number of
  cells in the Sundarban water override.
- Week 10 adds a baseline-vs-variant path comparison.

### Decision 15 — Road barrier: classes, value, combine rule, and road-value variants
**Date:** 2026-09-26 (fixed **before** any resistance surface is built)
**Choice:** Roads are added to the Decision-14 surface as a barrier. Settings in
`R/00_config.R` (`ROAD_BARRIER_*`, `RESIST_VARIANTS`); `scripts/07_connectivity.R`
STEP 9.6 applies them.

1. **Barrier classes:** OSM `motorway`, `trunk`, `primary`, `secondary`, with
   each `_link` ramp taking its parent class. **Tertiary is not a barrier
   class**; its effect is left to gHM, which counts it as a minor road.
2. **One barrier value, 30,** for every barrier class
   (`ROAD_BARRIER_VALUE`). A road cell costs at least as much as 30 km of
   forest to cross. **A judgement value.**
3. **Combine rule: maximum.** On a road cell, resistance =
   max(Decision-14 surface, 30). The scale stays 1–100; a road through a town
   adds nothing (already 100).
4. **Rasterisation:** every 1 km cell a barrier road touches
   (`touches = TRUE`), so a diagonal road leaves no corner gaps for an
   8-neighbour path to slip through.
5. **Railways:** not a separate barrier; covered only through gHM (its
   transportation class includes railways). **Limitation.**
6. **Crossing structures** (for example the nine on NH-44 in Pench): not
   mapped; resistance is too high where they exist. **Limitation.**
7. **Variants (fixed now, compared in Week 10):** `road15` and `road50` — the
   baseline surface (k = 4) with a road value of 15 and 50, bracketing 30.
   `noghm` (Decision 14) keeps the road value 30. Each variant changes one
   choice only. The comparison metric is fixed before any variant's paths are
   examined.

**Reason and sources:**
- **Traffic, not the road as such.** In the genetics study, high-traffic roads
  (with dense settlement) had the highest resistance, and long-distance
  dispersers crossed low-traffic roads (Thatte et al. 2018). No tiger study
  found gives a resistance value per road class. With no national traffic data
  (no AADT for India), OSM class is the only traffic proxy. The India tagging
  guidance maps national highways to `trunk`, but Indian road classification is
  not uniform across authorities, so class ≈ road type is approximate and may
  vary by state (OpenStreetMap Wiki). A single value (point 2) does not claim a
  precision the class data do not have; the variants (point 7) test the value.
- **Why not tertiary.** Tertiary is the low-traffic class that dispersers
  cross, and it would double the barrier footprint (data check below).
- **Double counting with gHM.** gHM's transportation class includes roads and
  railways (Theobald et al. 2025). The data check shows gHM is only moderately
  higher on barrier-road cells (0.525 against 0.377 for India), so with k = 4
  the Decision-14 multiplier on a road cell is about ×3.1 against ×2.5 on
  average. gHM therefore carries only a small part of the road effect; the
  barrier value carries most of it. The maximum rule (point 3) keeps the two
  from stacking.
- **Mortality and structures (context).** An RTI record counts 26 tiger deaths
  on roads and railways between January 2010 and January 2021 (news report);
  camera traps at the NH-44 structures in Pench recorded tigers among 21 mammal
  species using them over two years (the study of Saxena and Habib that the
  news report describes: Saxena & Habib 2022, *Transportation Research Part
  D*; Habib et al. 2020 gives 18 species for March–December 2019; *the
  attribution corrected on 2026-12-03, task 21.5*).

**Data check (2026-09-26; `FLT4S` stack, `build_tag` d13f):** OSM major roads
rasterised onto the 1 km grid with `touches = TRUE`:

| Classes | Length (km) | India cells touched | Reserve cells touched | Mean gHM on those cells |
|---|---|---|---|---|
| motorway | 15,366 | 0.3 % | 25 | 0.603 |
| trunk | 181,537 | 5.1 % | 797 | 0.552 |
| primary | 164,825 | 5.9 % | 1,183 | 0.546 |
| secondary | 210,340 | 7.7 % | 806 | 0.518 |
| tertiary | 658,303 | 22.5 % | 2,852 | 0.510 |
| motorway–primary | 361,728 | 10.9 % | 1,964 | 0.545 |
| **motorway–secondary (chosen)** | **572,068** | **17.5 %** | **2,711** | **0.525** |
| all five | 1,230,370 | 34.8 % | 5,260 | 0.504 |

India mean gHM: 0.377. **Consequence of the footprint:** 17.5 % of India's
cells will be at least 30 on the baseline surface, so the road value is one of
the most influential judgement values in Stage 2 — hence two variants.
*(Outcome note, first resistance build 2026-09-26: **41.4 %** of baseline cells
are at or above 30, not only the 17.5 % that are road cells, because the gHM
multiplier raises busy cropland to about 30 (cropland mean 30.3). Only 255,500
of the 535,592 road cells were raised by the maximum rule; in busy farmland the
road adds nothing. This follows from Decision 14 (its own example: cropland at
gHM 0.6 → 34). The `noghm` variant tests it (20.3 % at or above 30). Figures
after Decision 16 are in `tbl_11_resistance_qa.csv`.)*

**Rejected:**
- *All five classes* — doubles the barrier footprint to 34.8 % of India with
  the low-traffic class that dispersers cross.
- *Graded values by class* (100 / 50 / 30 / 15) — more detail than the OSM
  classes support; the evidence is qualitative.
- *Additive or multiplicative combine* — counts the road part of gHM twice;
  values leave the 1–100 scale.
- *Render-path rasterisation* — diagonal roads leak for an 8-neighbour path.
- *A railway barrier* and *hand-coded crossing structures* — no consistent
  national data; recorded as limitations.

**Consequences:**
- `scripts/07` STEP 9.6 rasterises the barrier roads and applies the maximum
  rule to the baseline and to every variant; STEP 9.7 writes
  `resist_tiger_baseline_7755.tif`, `resist_tiger_noghm_7755.tif`,
  `resist_tiger_road15_7755.tif` and `resist_tiger_road50_7755.tif`.
- Week 10 compares the baseline with three variants.

### Decision 16 — Water exempt from the gHM multiplier
**Date:** 2026-09-26
**Status:** made **after** the first resistance build, from its QA. A
post-result decision, recorded as one.

**Facts that led to it:**
- The gHM source has no data over water. The Decision-11 fill gave eligible
  water cells gHM values from their land neighbours, only to keep them in the
  stack; the record said this would not set any resistance value.
- Decision 14 then applied the gHM multiplier to every class. In the first
  build (`tbl_11_resistance_qa_pred16.csv`), water (class value 50) had a
  **mean final resistance of 87.4**: water near busy shores took a high
  imputed gHM and reached the cap. Sundarban water (10) was multiplied too.
- The multiplier is meant to measure human pressure on land a tiger walks
  across; on water it multiplied an imputed value.

**Choice:** the gHM multiplier is **not** applied to water (class 80;
`RESIST_GHM_EXEMPT_CLASSES`). Water resistance = its land-cover value: 50, or
10 inside the Sundarban water region. The cap and the road maximum rule still
apply (a barrier road over water takes max(value, road value)). Every surface
(baseline and variants) is rebuilt with this rule.

**Rejected:**
- *Keep the multiplier on water and correct the docs* — keeps a resistance
  value built on imputed data.
- *Exempt every cell whose gHM was filled* (water and about 1,771 edge land
  cells) — filling the land cells was the purpose of Decision 11.

**Consequences:**
- `scripts/07` STEP 9.5 applies the multiplier through `ifel(exempt, 1,
  1 + k × gHM)`; `tbl_11_resistance_qa.csv` gains `n_ghm_exempt`.
- The first-build QA table is kept as `tbl_11_resistance_qa_pred16.csv`
  (evidence for this Decision); the rebuilt surfaces overwrite the first-build
  rasters.

**Outcome (2026-09-26, rebuild): all asserts PASS.** 51,587 water cells exempt.
Water mean final resistance **49.58** (was 87.37; 546 Sundarban cells at 10, the
rest at 50). The `noghm` row is identical to the first build (k = 0 makes the
multiplier 1 everywhere), which confirms nothing else changed. Cells capped at
100 for k = 4: 51,184 (was 80,424). Road cells raised: baseline 255,502 and
`road15` 164,340 (+2 each: two Sundarban water cells on barrier roads were
above 30 before and are 10 now, so the maximum rule raises them); `noghm` and
`road50` unchanged at 510,408. Means: baseline 22.46, `noghm` 12.97, `road15`
21.58, `road50` 25.45. At or above the road value: 41.40 %, 20.31 %, 65.09 %,
20.31 %. Baseline class means (value → mean final): tree 1 → 5.91, shrub 3 →
9.58, grass 3 → 9.16, crop 10 → 30.31, built-up 100 → 100, bare 10 → 14.74,
snow 100 → 100, water 50 → 49.58, wetland 3 → 5.76, mangrove 1 → 2.48, moss
50 → 51.39. Barriers score high (built-up, snow, water, road cells) and tree
cover and mangroves score low — the task-9.8 sanity check holds.

### Decision 17 — Least-cost-path set-up: pairs, path method, start and end, geometry-absent reserves, network groups, NTCA comparison
**Date:** 2026-10-01 (fixed **before** any path is built; the first record
gave 2026-09-27 by mistake)
**Amended:** 2026-10-02, before any path is built — point 6 (definition of a
contiguous pair, option C1), point 4 check (b) (how it is run), and the
evidence count of gap-0 pairs (7 → 8).
**Choice:** Settings in `R/00_config.R` (`LCP_*`, `NETWORK_GROUPS`,
`BOUNDARY_STATE_SPLITS`). The Week-10 STEPs of `scripts/07_connectivity.R`
apply points 1–6 and 8–9; `scripts/02_prepare_boundaries.R` applies point 7.

1. **Reserve pairs — Euclidean-allocation adjacency with a gap cap (fork a).**
   - Every complete-case footprint cell (Decision 10) is allocated to the
     nearest reserve polygon by straight-line distance. Two reserves are a
     **candidate pair** if their allocation zones share at least one cell edge.
   - A candidate pair is **kept** if the straight-line gap between the two
     polygons is **≤ 315 km** (`LCP_PAIR_MAX_GAP_KM`).
   - The pair set comes from geometry only, so it is **the same for all four
     surfaces**. No pair is added or removed after a path is seen. Point 2
     changes network membership only.
2. **A path that crosses a third reserve (sub-fork P3).** If the A–B path
   crosses cells of reserve C (cells shared with A or B do not count), and A–C
   and C–B are both pairs, A–B is **not** in the Week-11 network
   (`in_network = FALSE`). Otherwise A–B stays in the network and C is recorded
   (`via_unit_ids`). The rule is applied per surface, after the paths are
   built. The path tables keep every pair; the Decision-18 comparison uses
   every pair.
3. **Graph and step cost (forks b1, b2).**
   - Nodes: complete-case footprint cells. `NA` cells are not nodes.
   - **16 neighbours:** 4 orthogonal (1 km), 4 diagonal (√2 km) and 8 knight
     moves (√5 km).
   - **Step cost = step length (km) × the length-weighted mean resistance of
     the cells that the straight line between the two cell centres crosses.**
     Orthogonal and diagonal steps: the two end cells, ½ each. Knight steps:
     the four cells crossed (start, two middle cells, end), ¼ each. A knight
     step is not allowed if any of the four cells is `NA`.
   - Cost-distance unit: **resistance-km**. Path length (km) is also recorded.
4. **Implementation (fork b3) — own graph, checked against existing tools.**
   The graph is built in R from the surface (`terra`) and searched with
   Dijkstra's algorithm in `igraph`, from all cells of the source reserve at
   once: one search per source reserve, to all of its paired targets. No
   least-cost-path package is a pipeline dependency. Validation
   (`tbl_12_lcp_validation.csv`) runs before the baseline paths are used:
   - (a) **Synthetic grid.** A small grid with hand-computed costs, at 8 and 16
      neighbours, with a one-cell barrier that a knight step must not jump.
      Exact agreement is required.
   - (b) **`terra::costDist`** (8 directions). Our engine at 8 neighbours against
      the `terra` accumulated cost from the source reserve's cells, read at the
      target reserve. *(Amended 2026-10-02:)* a test on a small grid showed
      that `terra` uses the mean of the two cells × the step length, the same
      as point 3. `terra` marks its targets by value, and a target cell's own
      value enters its first step, so both runs use a copy of the surface with
      the source cells set to 0. The source is free in the engine anyway.
   - (c) **`gdistance`** (16 directions; its documented cost uses the mean of the
      two end cells). Point to point between the start and end cells of our
      path, on a window that contains the path. Our engine runs in end-cell
      mode for knight steps (`LCP_KNIGHT_RULE = "end_cells"`, validation
      only). This checks the mechanics; check (a) checks the knight rule.
   - Pairs for (b) and (c), from the baseline pair set: the shortest non-zero
     gap, the gap nearest the median, and the longest gap (ties: lowest pair
     id).
   - Pass: relative cost difference ≤ 1e-6. A failure is a hard stop. Path
     overlap (share of cells in common) is reported, not a stop, because tied
     paths can differ.
5. **No crop (fork b4).** One national graph. Fallback only if the task-10.3
   smoke test shows that the graph does not fit in memory: a window per pair =
   the pair's bounding box + max(100 km, 50 % of the gap). A path that touches
   the window edge is re-run on a wider window.
6. **Start and end — edge to edge (fork c).**
   - Reserve cells = the footprint cells that the polygon touches
     (`touches = TRUE`). Cells outside India are `NA`, so 6 reserves use their
     India part only (share outside India in the geometry check: Sundarbans
     25 %, Buxa 18 %, Dudhwa 14 %, Valmiki 13 %, Namdapha 7 %, Manas 6 %).
   - Movement inside the source and target reserves costs nothing. Movement
     inside any other reserve costs that reserve's resistance.
   - *(Amended 2026-10-02, option C1:)* a pair is **contiguous** if the two
     reserves share at least one footprint cell. Every gap-0 pair is
     contiguous. A pair less than about 1.4 km apart (the cell diagonal) can
     be too, for example Namdapha–Kamlang (gap 0.3 km). A contiguous pair
     gets cost 0 and an empty path (`contiguous = TRUE`). QA accepts an empty
     path for a contiguous pair only. The pair table keeps `gap_km`.
7. **Geometry-absent reserves (fork d).**
   - **Amrabad (D1a).** `scripts/02` splits the Nagarjunsagar-Srisailam KML
     polygon at the Andhra Pradesh–Telangana boundary
     (`boundary_states_7755.gpkg`). The Andhra Pradesh part stays `unit_id` 1;
     the Telangana part becomes Amrabad (`unit_id` 51). Maps and network then
     use the same geometry. Evidence below.
   - **Pilibhit and Dholpur-Karauli (G1).** No geometry; not in the network.
     **Limitation.**
8. **Network groups (W2, H1).** A new field, `network_group`, set from a hand
   list (`NETWORK_GROUPS`) on geography: `northeast` (9 reserves),
   `western_ghats` (13), `north` (the Terai: Rajaji, Corbett, Dudhwa, Valmiki;
   Pilibhit is listed but has no geometry) and `central` (all other reserves,
   with the Rajasthan reserves, Ranipur and the Sundarbans). The groups are
   **labels only**: they remove no pair. A pair across two groups is kept and
   marked `cross_group = TRUE`. Whether the groups are separate in the network
   comes from the path costs in Week 11 (pending Decision below).
   `landscape_complex` does not change (see the note under Reason).
9. **NTCA corridor comparison (fork e) — descriptive.** For the baseline paths
   only: (i) for each path, the share of its length inside any NTCA corridor
   polygon; (ii) for each NTCA corridor, whether at least one baseline path
   crosses it. Not a validation: the corridors come from a different method
   (Qureshi et al. 2014).

**Reason and sources:**
- **Pairs.** This follows Linkage Mapper practice: candidate pairs come from
  adjacency in Euclidean or cost-weighted space, are limited by a maximum
  Euclidean distance, and cost is measured from each polygon edge (WHCWG 2010;
  McRae & Kavanagh 2011). Euclidean adjacency is used, not cost-weighted,
  because the pair set must not change with the surface: Decision 18 compares
  the same pairs. The cap is the longest straight-line dispersal recorded in
  India, 315 km by a GPS-collared sub-adult male from Tipeshwar (Hussain et al.
  2022). That distance is from a natal area to a settled area; the gaps here
  are edge to edge between core polygons, so the comparison is approximate.
  Valmiki (nearest gap 300.3 km) and Dampa (305.2 km) are just under the cap;
  with a 300 km cap both would be isolated by the rule.
- **Path through a third reserve.** Linkage Mapper can drop corridors that
  cross a core area. P3 drops one only where no connection is lost.
- **16 neighbours and the crossed-cells rule.** The largest length error is
  about 2.7 % with 16 neighbours against 8.2 % with 8 (1/cos 13.3° and
  1/cos 22.5°). The usual 16-neighbour cost uses only the two end cells, so a
  knight step can jump a barrier one cell wide: a road line (Decision 15,
  point 4) or an `NA` cell. The crossed-cells rule in point 3 stops this.
- **Own graph.** An edge-to-edge path needs a search from all source cells at
  once. `leastcostpath::create_lcp` uses only the first origin row, and
  `gdistance::shortestPath` only the first origin cell. The
  `leastcostpath::create_cs` documentation does not state how it reads the
  cell values or how it combines two cells. With our own graph the step cost
  is explicit in the code; `igraph` and `terra` are already in the stack.
  Existing tools check the result (point 4).
- **Edge to edge.** A centroid start adds cost inside the reserve and favours
  large reserves.
- **Amrabad.** The KML polygon's extent (78.34–79.47° E, 15.87–16.68° N) agrees
  with the published extent of the undivided reserve (78°30′–79°28′ E,
  15°53′–16°43′ N; Wikipedia, citing archived Project Tiger pages). 2,701.2 km²
  of its 5,073.9 km² lies in Telangana (`boundary_states_7755.gpkg`); Amrabad's
  census area is 2,611.4 km². The crosswalk notes that Amrabad sits within the
  Nagarjunasagar-Srisailam parcel historically. Polygon/census ratios after the
  split: Nagarjunsagar-Srisailam 0.72, Amrabad 1.03. The Telangana part has
  2 parts (2,698.9 and 2.3 km²). The Week-3 limitation says Amrabad's centre
  falls outside the polygon. A published Amrabad point (16.383° N, 78.833° E)
  does lie 2.2 km outside it, but that point is the Amrabad village, a
  settlement, not the reserve centre. The Week-3 cause for the 1.54 ratio
  ("coarse envelope of a fragmented hill sanctuary") is therefore replaced:
  the polygon holds both reserves. The limitation text changes with the
  `scripts/02` change.
- **Landscape complex (note).** `landscape_complex` places Ranthambore,
  Sariska, Mukundara Hills, Ramgarh Vishdhari and Dholpur-Karauli in
  `shivalik_gangetic`. The AITE reports place Rajasthan in the Central Indian
  and Eastern Ghats landscape, and add Ranipur to the Shivalik landscape for
  convenience (Jhala et al. 2023). The field stays as it is (author decision,
  2026-10-01). `network_group` is separate, so the network does not depend on
  it.

**Evidence (geometry check, 2026-10-01).** Made outside the pipeline with the
55 polygons and the Natural Earth 1:10 m India outline, with no resistance
values and no paths. The counts are approximate; the definitive pair set is
`tbl_12_reserve_pairs.csv`.

| Rule (55 reserves, before the split) | Pairs | Connected sets | Isolated | Longest gap (km) |
|---|---|---|---|---|
| Voronoi adjacency in India, no cap | 129 | 1 | 0 | 791 |
| **Voronoi adjacency + gap ≤ 315 km (chosen)** | **104** | **3** | **0** | **311** |
| Voronoi adjacency + gap ≤ 300 km | 101 | 5 | 2 | 300 |
| Voronoi adjacency + gap ≤ 200 km | 83 | 11 | 5 | 199 |
| Gap ≤ 200 km only | 118 | 11 | 5 | 199 |
| 3 nearest neighbours | 109 | 2 | 0 | 481 |

With the Amrabad split (56 reserves), the chosen rule gives about **106 pairs**
in **3 connected sets** (9, 13 and 34 reserves). **8 pairs** have gap 0:
Nagarjunsagar-Srisailam–Amrabad (the split line), Pakke–Nameri, Manas–Buxa,
Bandipur–Nagarhole, Bandipur–Mudumalai, Bandipur–Sathyamangalam, Periyar–
Srivilliputhur-Megamalai and Parambikulam–Anamalai. *(Corrected 2026-10-02:
the first record said 7 and left out the split pair.)* Namdapha–Kamlang
(0.3 km) can also be contiguous under point 6.
**2 pairs** cross network groups: Sariska–Corbett (292.7 km) and Sariska–
Rajaji (290.8 km). In 8 pairs the straight line between the nearest edges
crosses a third reserve (all in the Western Ghats and the Northeast).

**Rejected:**
- *Gap threshold only*, *k nearest neighbours*, *Voronoi adjacency with no
  cap* — redundant long pairs, forced links up to 481 km, or links of
  400–791 km.
- *Cost-weighted adjacency* — the pair set would change with the surface.
- *A 300 km cap* — isolates Valmiki and Dampa by the rule, not by cost.
- *Keep every path through a third reserve* (P1); *drop every such path* (P2).
- *8 neighbours* (K2) — up to 8.2 % length error. *16 neighbours with the
  end-cell cost* — jumps one-cell barriers.
- *`leastcostpath` or `gdistance` as the engine*, *point to point between the
  nearest edge points* — see Reason.
- *A crop by default* — a crop can cut off the true path.
- *A centroid start.*
- *Contiguous by polygon gap only* — with `touches = TRUE`, a pair 0.3 km
  apart can share a cell, so its path is empty although its gap is above 0.
  *Cell-centre membership* (`touches = FALSE`, option C2) — small polygons
  lose their edge cells. (Both rejected 2026-10-02.)
- *Amrabad split in `scripts/07` only* (D1b), *a joint node* (D2), *no change*
  (D3) — maps and network would disagree, or Nagarjunsagar-Srisailam would
  keep paths that start from Amrabad's area.
- *Geometry for Pilibhit and Dholpur-Karauli from OSM* (G2) — a new boundary
  source with a hand check; not now.
- *Pairs only inside a network group* (W1) — would assume, not measure, that
  the Terai is separate. *Groups from `landscape_complex`* (H2).
- *No NTCA comparison in Week 10* (E2).

**Consequences:**
- `scripts/02`: the state split (task 10.3b). `boundary_reserves_all_7755.gpkg`
  then has 56 reserves with geometry. Every Stage-1 output that uses the
  geometry is rebuilt, and the Stage-1 maps are re-rendered. The resistance
  surfaces do not use these polygons (the Sundarban water region uses
  `unit_id` 57 only), so they do not change.
- `scripts/07`: STEP 10.1 builds the pairs → `tbl_12_reserve_pairs.csv` (with
  `gap_km`, `contiguous` (shared footprint cell), `network_group` of each
  reserve, `cross_group`);
  STEP 10.2 builds the baseline paths → `lcp_reserve_network_7755.gpkg`;
  STEP 10.2b validates → `tbl_12_lcp_validation.csv`; STEP 10.3 QA; STEP 10.4
  builds the variant paths; STEP 10.5 writes the NTCA overlap →
  `tbl_12_lcp_ntca_overlap.csv`.
- `scripts/00a` (task 10.3): add `gdistance` (with `raster`) for validation;
  remove `leastcostpath`.
- Week 11 decides the functional-link rule (pending Decision below).

### Decision 18 — Variant comparison metric for the least-cost paths
**Date:** 2026-10-01 (fixed **before** any variant path is run; the first
record gave 2026-09-27 by mistake)
**Amended:** 2026-10-02 — point 1 uses the Decision-17 definition of a
contiguous pair (amended the same day).
**Choice:** Settings in `R/00_config.R` (`LCP_COMPARE_*`). `scripts/07` STEP
10.4 applies them. Each variant (`noghm`, `road15`, `road50`) is compared with
the baseline only, for the same pairs.

1. **Pairs compared:** every pair that is not contiguous (Decision 17 point 6).
   Contiguous pairs have no path and cost 0 on every surface; they are
   excluded and their count is reported.
2. **Route measure — symmetric buffer overlap.** For each pair:
   - share A = the length of the baseline path within *d* of the variant path
     ÷ the length of the baseline path;
   - share B = the length of the variant path within *d* of the baseline path
     ÷ the length of the variant path;
   - **route overlap = min(share A, share B).**
   - *d* = **5 km** (`LCP_COMPARE_ROUTE_D_KM`). Paths are the lines through the
     cell centres, in EPSG:7755.
3. **Material route change:** route overlap **< 0.5**
   (`LCP_COMPARE_ROUTE_MATERIAL`): most of the route is somewhere else.
4. **Cost measure — rank, not value.**
   - Per pair: the percentile rank of the cost-distance among the compared
     pairs, (rank − 1) / (n − 1), with tied costs given their average rank
     (0 = lowest cost, 1 = highest). Rank change = variant − baseline.
   - **Material rank change:** |rank change| **≥ 0.25**
     (`LCP_COMPARE_RANK_MATERIAL`), one quartile.
   - For the set: the **Spearman rank correlation** (ρ) between the baseline
     and variant cost-distances of the compared pairs.
5. **Material pair:** a material route change **or** a material rank change.
6. **Label for each variant (fixed now):** **robust** if the share of material
   pairs is **≤ 20 %** (`LCP_COMPARE_ROBUST_MAX_SHARE`) **and** ρ **≥ 0.9**
   (`LCP_COMPARE_ROBUST_MIN_RHO`); otherwise **sensitive**. `noghm` gives the
   label for the gHM multiplier (Decision 14). The road value (Decision 15) is
   called robust only if **both** `road15` and `road50` are robust.
   **The 20 % and 0.9 limits are judgement values.**
7. **Descriptive columns (no limits):** route overlap at 1, 2, 5 and 10 km;
   the path-length ratio (variant / baseline); whether the pair's
   `in_network` status changes (Decision 17 point 2); whether the third
   reserves that the path crosses change.

**Reason and sources:**
- **Route and cost separately.** In a sensitivity study across France, path
  overlap changed more with the cost scenario than cost distance did, and very
  different cost scenarios could still give highly correlated cost-distance
  matrices (Savary et al. 2022). A high ρ alone therefore does not show that
  the routes stay the same; point 5 counts a pair as material on either.
- **Per pair, not only one national figure.** How sensitive the route
  position is grows with habitat fragmentation and falls as the matrix becomes
  easier to cross (Rayfield et al. 2010), so the result varies by place.
- **Buffer overlap.** The buffer method is a standard measure of how close
  two lines are (Goodchild & Hunter 1997). The symmetric form (point 2) does
  not depend on where the paths end, which matters because edge-to-edge paths
  (Decision 17 point 6) can start and end at different edge cells.
- **5 km.** About one resident female home-range radius: 4.2 km from 56.4 km²
  (Naha et al. 2016) and 4.8 km from 73.6 km² (Sarkar et al. 2016). Within
  this distance, a tiger that uses one route meets the other.
- **Ranks, not values.** The variants change the cost scale by design (mean
  resistance 12.97 for `noghm` against 22.46 for the baseline). A raw cost
  ratio would mostly show that scale change.

**Rejected:**
- *Normalised Path Deviation Index* (Jan et al. 2000; *the year corrected
  from 1999 on 2026-12-01, task 21.5*) — needs common path
  ends; `leastcostpath` moves the ends of one path to those of the other when
  they differ (Lewis 2025).
- *Hausdorff distance* — one local detour sets the value.
- *Share of path cells in common* — a one-cell shift at 1 km counts as a
  change.
- *d = 1.5 km* (the minimal corridor buffer of Yumnam et al. 2014; also
  rejected in Decision 11) and *d = 10 km* (the Decision-11 approach zone).
- *A material limit of 0.8* — stricter than "most of the route".
- *A raw cost ratio* — see Reason.
- *No label, interpretation in the write-up* — the reading would be chosen
  after the results.

**Consequences:**
- `scripts/07` STEP 10.4 writes `tbl_12_lcp_variant_comparison.csv` (one row
  per pair and variant) and `tbl_12_lcp_variant_summary.csv` (one row per
  variant: pairs compared, contiguous pairs excluded, shares of material route,
  rank and pair changes, ρ, label).
- The Week-10 write-up reports the labels as fixed here.
- Week 11 decides whether the network metrics are repeated on the variants
  (added to the Week-11 pending item).

### Decision 19 — Reserve network: links, nodes, edge weight, metrics, linchpin and isolated rules, variant comparison
**Date:** 2026-10-03 (fixed **before** any network metric is computed — see
"What was seen before this Decision")
**Choice:** Settings in `R/00_config.R` (`NET_*`). The Week-11 STEPs of
`scripts/07_connectivity.R` apply them. Fork codes as raised on 2026-10-03:
a1 + a4, b1, c1 + k3, d2, e2, f2.

1. **Links — all in-network pairs, no cost threshold (a1).** On each surface,
   every pair with `in_network == TRUE` (Decision 17 point 2) is a link. No
   pair is removed because of its cost. The cost-distance (`cost_rkm`,
   resistance-km) is the edge weight. In `igraph` a weight is a distance: a
   higher weight is a longer path.
2. **Nodes — contiguous reserves merge into one node (b1).** The contiguous
   pairs (Decision 17 point 6; cost 0) join their reserves into one **block**.
   A block is a connected set of reserves in the graph of the contiguous
   pairs. Each block is one node; each other reserve is its own node.
   - From `tbl_12_reserve_pairs.csv` (geometry only): **56 reserves → 47
     nodes.** Seven blocks have more than one reserve: Bandipur + Nagarhole +
     Mudumalai + Sathyamangalam; Nagarjunsagar-Srisailam + Amrabad; Namdapha +
     Kamlang; Pakke + Nameri; Manas + Buxa; Periyar + Srivilliputhur-Megamalai;
     Parambikulam + Anamalai.
   - The blocks come from geometry, so they are the same on all four
     surfaces.
   - `node_id` = the lowest `unit_id` in the node. `node_name` = the reserve
     names in `unit_id` order, joined with " + ".
3. **Edges — one per node pair, the lowest cost.** Between two nodes, the edge
   is the in-network pair with the lowest `cost_rkm` on that surface (a tie:
   the lowest `pair_id`). Each edge therefore traces to one `pair_id`. The
   graph is undirected and simple (no loop, no duplicate edge). Each
   in-network pair gets a `link_role`:
   - `block` — a contiguous pair (it makes a block; it is not an edge);
   - `within_block` — a pair that is not contiguous, with both reserves in one
     block (not an edge);
   - `edge` — the lowest-cost pair between two nodes;
   - `parallel` — another pair between the same two nodes (not an edge).
4. **Sets.** A set is a connected component of the graph. `set_size` counts
   nodes; the reserve count is given also.
5. **Metrics for each node (c1).** The reserves of one block share the values
   of their node.
   - `degree` — the number of edges.
   - `betweenness_raw` — weighted shortest-path betweenness (Freeman 1977;
     Brandes 2001): `igraph::betweenness()`, undirected, weights = `cost_rkm`,
     end points not counted, no cutoff. Equal-cost shortest paths share the
     count, as `igraph` does.
   - `betweenness_norm` — the raw value ÷ ((n − 1)(n − 2) / 2), where n is the
     number of nodes **in the node's own set**. This is the share of the node
     pairs of the set whose shortest path goes through the node (0 to 1).
     `NA` if n < 3 (`NET_NORM_MIN_SET_NODES`).
   - `betweenness_rank` — rank of `betweenness_norm` in the set (1 = highest;
     tied values take the lowest rank number).
   - `cut_node` — the node is an articulation point: without it, its set
     divides (`igraph::articulation_points()`).
   - `cheapest_link_rkm` — the lowest edge weight of the node (`NA` at degree
     0), and `cheapest_link_rank` over all nodes (1 = the highest value, the
     node that is hardest to reach from its nearest neighbour).
   For each edge: `is_bridge` — without the edge, its set divides
   (`igraph::bridges()`).
6. **Linchpin (k3).** Two columns, both fixed now:
   - `linchpin` = `betweenness_rank` ≤ **3** (`NET_LINCHPIN_TOP_N`) **and**
     `betweenness_norm` > 0. Nodes tied at rank 3 are all linchpins. A set
     with fewer than 3 nodes has no linchpin.
   - `cut_node` (point 5) is reported next to it. It is not a condition for
     the linchpin label.
   - **The number 3 is a judgement value.** In a small set, three nodes are a
     large share of the set (the smallest set has 6 nodes if all pairs are
     links); read the label with `set_size`.
7. **Isolated (d2).**
   - `isolated` = `degree` 0 (a set of one node).
   - `pendant` = `degree` 1 (one edge only).
   - `cheapest_link_rkm` and its rank (point 5) are the graded measure. No
     cost limit makes a reserve "isolated".
   - If no node has degree 0, the result is "no reserve is isolated by this
     rule", and the write-up names the pendant nodes and the highest
     `cheapest_link_rkm` values.
8. **Threshold scan (a4) — descriptive, baseline only.** The edges are put in
   cost order. For each edge: the number of sets and the size of the largest
   set (nodes) when only the edges up to that cost are in the graph, and
   `joins_sets` — the edge joins two sets at that step, which makes it an edge
   of the minimum spanning forest (`in_mst`). **No threshold is chosen and no
   link is removed.** The scan shows at what cost each part of the network
   joins.
9. **Network groups and the cross-group links (f2).** `network_group`
   (Decision 17 point 8) stays a label: cross-group pairs stay links in the
   main graph, and each set lists the groups in it. In addition, **one second
   run on the baseline only**: the same graph without the pairs that have
   `cross_group == TRUE`, with the same metrics (columns with the suffix
   `_nocross`). `cross_group_dependent` = the node is a linchpin in the main
   graph and is **not** a linchpin in the second run.
10. **Variant repeat and comparison (e2).** The graph and the metrics of
    points 1–7 are built on `noghm`, `road15` and `road50` by the same rules.
    Each variant is compared with the baseline only:
    - `sets_same` — the nodes divide into the same sets.
    - `rho` — the Spearman rank correlation of `betweenness_norm` between the
      baseline and the variant, over the nodes with a value on both surfaces
      (tied values take their average rank).
    - `linchpin_retention` — the number of baseline linchpins that are
      linchpins on the variant ÷ the number of baseline linchpins.
    - **Label (fixed now): robust** if `sets_same` is true **and** `rho`
      **≥ 0.9** (`NET_COMPARE_ROBUST_MIN_RHO`) **and** `linchpin_retention`
      **≥ 2/3** (`NET_COMPARE_ROBUST_MIN_RETENTION`); otherwise **sensitive**.
      `noghm` gives the label for the gHM multiplier (Decision 14). The road
      value (Decision 15) is robust only if **both** `road15` and `road50`
      are robust. **The 0.9 and 2/3 limits are judgement values.**
    - Descriptive columns (no limits): the number of edges; the number of
      edges that trace to a different `pair_id` or are absent; whether the
      `cut_node` set is the same; the linchpins lost and gained, by name.
    - `stable_linchpin` (per node) = a linchpin on all four surfaces.
11. **Validation and QA, before the metrics are used.** The betweenness call
    is first run on a small graph with hand-computed values (a 5-node path:
    0, 3, 4, 3, 0; with a second set, to test the per-set normalisation). The
    script stops if: a reserve is in no node or in two nodes; the node count
    is not 47 or the reserve count is not 56; an edge weight is `NA`, zero or
    negative; the graph has a loop or a duplicate edge; an edge does not
    trace to one `pair_id`; the set sizes do not add up to the node count.
    It reports (no stop) whether the sets of the in-network graph are the
    sets that all 106 pairs give (33, 8 and 6 nodes).

**What was seen before this Decision (pre-registration, stated plainly):**
- **The path costs were seen.** The Week-10 tables hold the cost of every
  pair on every surface, and the Week-10 record names the median (577.3), the
  maximum (5,814.2) and the three highest pairs. The chat that drafted this
  Decision read those summary figures only; it did not open
  `tbl_12_lcp_qa.csv` or the paths layer (field names only).
- For that reason **no rule here uses a cost value**: no cost threshold
  (point 1), no cost limit for "isolated" (point 7), and the scan chooses
  nothing (point 8).
- **Known from geometry before any metric:** the 47 nodes; the sets that all
  106 pairs give (33, 8, 6 nodes); and that `north` (4 reserves) joins
  `central` only through Sariska. On the baseline, Sariska–Rajaji is in the
  network and Sariska–Corbett is not (P3), so Sariska–Rajaji is the only
  north–central link and Sariska has `betweenness_norm` of **at least 0.22**
  (4 × 28 = 112 of 496 node pairs) from the layout of the pairs alone. Point 9
  exists because of this.
- No network metric was computed before this Decision.

**Reason and sources:**
- **No threshold.** In a genetic study of six central-Indian protected areas,
  connectivity was affected by human settlements, road density and
  host-population tiger density, but not by the distance between populations;
  assignment tests indicated dispersal on the order of 650 km (Joshi et al.
  2013). Outside evidence gives no cost value above which movement stops, and
  a value chosen now is chosen after the costs were seen.
- **Merge, not a small weight.** Cost 0 means the two reserves are one
  habitat block. A weight must be positive in `igraph::betweenness()`, and
  zero weights can give an unlimited number of equal-length paths. A small
  fixed weight is arbitrary, and it gives betweenness to the reserve in the
  middle of a block from the polygon layout only.
- **Shortest-path betweenness.** It goes with least-cost paths: it identifies
  a minimal network like the one that least-cost-path mapping gives, while
  current-flow betweenness identifies a diffuse network with alternative
  linkages (Carroll et al. 2012).
- **Normalise by the set.** `igraph`'s `normalized = TRUE` divides by the
  pairs of the whole graph, so nodes in a small set get low values for the
  set size alone. The set-level divisor is the maximum that a node can have
  in its set (the centre of a star).
- **Threshold scan and spanning tree.** As the link threshold goes up, more
  nodes connect and the components become fewer, until the graph is connected
  (Brooks 2003, as used in the `grainscape` package). The minimum spanning
  tree is a guide to the relative importance of patches for connectivity
  (Urban & Keitt 2001).
- **Second run without cross-group links.** The mtDNA studies show the
  northern populations as distinct (Sharma et al. 2009, 2011), and the one
  north–central link comes from the 315 km gap cap (Decision 17 point 1). The
  `cross_group` flag was fixed in Decision 17, before the paths.
- **Repeat on the variants.** `in_network` changed for 4, 1 and 4 pairs on
  `noghm`, `road15` and `road50` (Week-10 record), and one changed link can
  move many shortest paths. The path-level label of Decision 18 does not show
  that the node ranks stay the same.

**Rejected:**
- *a2 — a threshold of 315 km × a reference resistance.* The reference
  resistance is a free value; at 1 the threshold (315 resistance-km) is below
  the median cost.
- *a3 — a threshold from pairs with documented movement.* Documented movement
  gives a lower limit only; few pairs; post-result.
- *b2 — 56 nodes with a small fixed weight; b3 — betweenness without
  weights.* See Reason; b3 ignores the cost.
- *c2 — `igraph` `normalized = TRUE`; c3 — raw value and rank only.*
- *k1 or k2 alone.* Top-3 alone hides whether the set divides without the
  node; articulation points alone give no order.
- *d1 alone* — probably names no reserve and gives no grade. *d3 — a cost
  limit for "isolated"* — the same problem as a2.
- *e1 — no repeat on the variants.*
- *f1 — labels only, with a caveat; f3 — a cross-group link is functional
  only if its cost is not above the highest within-group link cost.* The
  outcome of f3 was known (5,637 against 4,186 resistance-km).
- *Current-flow centrality* (Carroll et al. 2012; used for central India by
  Dutta et al. 2016) — not built (scope). **Limitation.**

**Limitations:**
- Shortest-path betweenness uses one route for each node pair; a small cost
  change can move it. Point 10 measures this for the three variants only.
- All node pairs of a set count the same, at any distance. Two reserves at
  opposite ends of a set add to the betweenness of the nodes between them,
  although a tiger is not likely to make that journey.
- The through-reserve rule (P3) gives betweenness to a reserve that lies
  between two others.
- Pilibhit and Dholpur-Karauli are not nodes (G1). Links through Nepal,
  Bhutan and Bangladesh are absent, so a border reserve can look more weakly
  connected than it is.
- Block members share one value: the metrics do not show which reserve of a
  block carries a link (`tbl_13_network_links.csv` does).
- The numbers 3, 0.9 and 2/3 are judgement values.

**Consequences:**
- `scripts/07`: STEP 11.1 builds the nodes, the link table and the graph →
  `tbl_13_network_links.csv` (every baseline in-network pair, with
  `link_role`, the two `node_id`s, `is_bridge`, `in_mst`); STEP 11.2 computes
  the metrics, the second run of point 9 and the scan of point 8 →
  `tbl_13_network_metrics.csv` (one row per reserve, 56) and
  `tbl_13_network_threshold_scan.csv` (one row per baseline edge); STEP 11.3
  repeats on the variants → `tbl_13_network_variant_comparison.csv` (one row
  per variant); STEP 11.4 is the QA of point 11.
- `R/00_config.R`: new `NET_*` settings.
- The plan's "56 nodes" becomes "47 nodes from 56 reserves"
  (`docs/project-plan.md`, Week 11).
- The Week-11 write-up reports the labels as fixed here, and compares the
  linchpins with Dutta et al. (2016) as description only (task 11.6).

This closes the **[Week 11] Functional-link rule** pending item (both parts:
the link rule and the variant repeat).

### Decision 20 — Road pinch points: roads, paths, crossing, site, pinch-point rule, variant comparison, publication
**Date:** 2026-10-10 (fixed **before** any road crossing is computed — see
"What was seen before this Decision")
**Choice:** Settings in `R/00_config.R` (`PINCH_*`). The Week-12 STEPs of
`scripts/07_connectivity.R` apply them. Fork codes as raised on 2026-10-10:
a1 + n1, b1 + k1, c1 + r1 + m1, d1 + t1, e2, p1 + q1 + g1, `fig_03`, a new
policy rule.

1. **Roads — the barrier-road cells of Decision 15 (a1, n1).**
   - The roads are the four barrier classes of Decision 15 (`motorway`,
     `trunk`, `primary`, `secondary`), with each `_link` ramp in its parent
     class. They are rasterised onto the surface grid with `touches = TRUE`
     and masked to the footprint. This is the rule of STEP 9.6, so the cells
     are the cells that the path engine saw.
   - Guard: the number of barrier-road cells must be the `n_road_cells` value
     in `tbl_11_resistance_qa.csv`. A difference stops the script.
   - Each barrier-road cell records `road_class_top`: the highest class that
     touches the cell, in the order motorway, trunk, primary, secondary. The
     class is a description. It is not a traffic volume and it is not in any
     rule (point 5).
   - The barrier-road cells come from geometry, so they are the same on all
     four surfaces.
   - No road name or reference (n1): the road layer holds `osm_id` and
     `highway` only. A name for a published pinch point comes from a hand
     check (task 12.9).
2. **Paths — every in-network path gets its crossings; the rule uses the
   edges (b1, k1).**
   - On each surface, crossings are computed for every in-network pair that
     has a path: `link_role` `edge` and `parallel` (Decision 19 point 3). On
     the baseline this is 76 paths (73 `edge` + 3 `parallel`). Each crossing
     carries its `pair_id`, `link_role` and `is_bridge`.
   - The pinch-point rule (point 5) counts `edge` links only.
   - A pair that is not in the network (Decision 17 point 2; 21 on the
     baseline) gets no crossing. A contiguous pair has no path and no
     crossing.
   - `lit_flag` (k1): a link in `PINCH_LIT_FLAG_PAIRS` is marked in every
     table. The list is the four links that the Limitations name as without
     literature support, or with a described barrier: Orang–Dampa,
     Anamalai–Srivilliputhur-Megamalai, Periyar–Kalakad-Mundanthurai and
     Sariska–Rajaji. No link is dropped. The list was fixed on 2026-10-04
     (Week-11 Limitations), before this Decision.
3. **One crossing — a run of barrier-road cells on the path (c1, r1).**
   - **The cell list of a path:** the path cells in order (the line
     vertices), and, for each knight step, the two middle cells that the step
     crosses, put between its two end cells in the order in which the
     straight line meets them. This is the crossed-cells rule of the engine
     (Decision 17 point 3). Orthogonal and diagonal steps add no cell.
   - **A crossing** is one unbroken run of barrier-road cells in that list.
     A run ends at the first cell that is not a barrier-road cell.
   - Each crossing records: `n_cells` (the length of the run), its
     `road_class_top` (the highest class in the run) and its cells. A path
     that goes along a road gives one long run; `n_cells` shows it.
   - **Reserve cells (r1):** every barrier-road cell on the path counts,
     also a cell in the footprint of the source reserve, the target reserve
     or a third reserve. `in_reserve_unit_ids` lists the reserves whose
     footprint cells the run holds (empty if none). No cell is excluded.
4. **Site — crossings at most 5 km apart are one place (m1).**
   - Two crossings are joined if the shortest distance between a cell centre
     of one and a cell centre of the other is **≤ 5 km**
     (`PINCH_SITE_MERGE_KM`). The crossings can be on one link or on
     different links. A **site** is a connected set of joined crossings.
   - The sites of a surface are made from all crossings of that surface
     (`edge` and `parallel` links).
   - Each site records: the number of crossings, `n_links` (different
     `pair_id`s), `n_edges` (different `pair_id`s with `link_role` `edge`),
     `n_bridges` (of those, with `is_bridge` true), its distinct road cells,
     `road_class_top`, `span_km` (the longest distance between two of its
     cell centres), `in_reserve_unit_ids` and `lit_flag` (true if every edge
     of the site has the flag; `lit_flag_any` if one or more has it).
   - The site position is the mean of its distinct cell centres. It is
     published only at the precision of point 7.
5. **Pinch point and order (d1, t1).** Three columns on each site, all fixed
   now:
   - `on_bridge` = `n_bridges` ≥ 1: a bridge edge (Decision 19 point 5)
     uses the site. Without that edge, its set divides.
   - `shared` = `n_edges` ≥ **2** (`PINCH_SHARED_MIN_EDGES`): two or more
     edges use the site.
   - `pinch_point` = `on_bridge` **or** `shared`.
   - `pinch_tier`: 1 = both flags; 2 = `on_bridge` only; 3 = `shared` only;
     `NA` if the site is not a pinch point. Sites in one tier have no order
     between them. Tables sort by tier, then by `site_id`.
   - The road class, the cost and the number of crossings are columns. They
     are not in the rule and they give no order.
   - No upper limit on the number of pinch points. The count is a result.
   - **Term (t1):** the label stays "pinch point". Here it means a place
     where a barrier road meets a modelled least-cost path that the network
     depends on or that edges share. It is **not** the pinch point of
     circuit-theory mapping, which is a narrow part of a corridor with high
     current flow. A least-cost path has no width. Each table header, the
     figure caption and the write-up say this.
6. **Variant repeat and comparison (e2).** Points 1–5 are applied to
   `noghm`, `road15` and `road50`, each with its own paths and its own edges
   and bridges (the Decision-19 graph of that surface). Each variant is
   compared with the baseline only:
   - Two sites are **near** if the shortest distance between a cell centre
     of one and a cell centre of the other is ≤ 5 km (`PINCH_COMPARE_D_KM`).
   - `share_base` = baseline pinch points with a variant pinch point near
     them ÷ baseline pinch points. `share_variant` = variant pinch points
     with a baseline pinch point near them ÷ variant pinch points.
   - **`site_overlap` = min(`share_base`, `share_variant`).**
   - **Label (fixed now): robust** if `site_overlap` **≥ 2/3**
     (`PINCH_COMPARE_ROBUST_MIN_OVERLAP`); otherwise **sensitive**. A
     surface with no pinch point gives no overlap value and the label
     "sensitive". `noghm` gives the label for the gHM multiplier (Decision
     14). The road value (Decision 15) is robust only if **both** `road15`
     and `road50` are robust.
   - Descriptive columns (no limits): the numbers of crossings, sites and
     pinch points, and the pinch points by tier, on each surface; the same
     overlap at 10 km; the same overlap for all sites; the baseline
     tier-1 and tier-2 pinch points with no variant pinch point near them,
     by link.
7. **Publication (p1, q1, g1, `fig_03`, policy).**
   - **Position (p1):** a committed table, a figure, a caption and a popup
     give a crossing or a site as a **10 km grid cell** with its state and
     district. The 10 km grid is the analysis grid aggregated by 10
     (`PINCH_PUBLISH_GRID_M`), from the top-left corner of that grid. The
     state is from `boundary_states_7755.gpkg`; the district is from the
     DataMeet Census-2011 layer (641 districts, from before later district
     changes). The 1 km cells go only into a gitignored layer under
     `data/processed/`. This applies to `tbl_14_*` too: `outputs/tables/` is
     committed.
   - **Tables (q1):** `tbl_03_<slug>.csv`, one row per network reserve (56):
     the network results from `tbl_13_network_metrics.csv` (node, set,
     linchpin with `cross_group_dependent` and `stable_linchpin`, cut node,
     pendant, cheapest link) and the pinch-point counts on the edges of the
     node, by tier. `tbl_03b_<slug>.csv`, one row per baseline pinch point:
     tier, the two flags, `n_edges`, `n_bridges`, the links by name,
     `road_class_top`, `in_reserve_unit_ids`, `lit_flag`, state, district,
     10 km cell, and the variant result of the site.
   - **Figure (g1):** `fig_03_<slug>.png`, a map: the nodes by flag
     (linchpin with its two flags, cut node, pendant); the 73 baseline edge
     paths as modelled lines, with the bridges marked; the baseline pinch
     points at their 10 km cell, by tier. The caption says that the paths
     are modelled and not observed movement, that the surface is India-only,
     what a pinch point is here (point 5), and the limits of the linchpin
     labels.
   - **Figure number:** `fig_03` (author choice; the plan named `fig_04`
     while `fig_03` was not in use).
   - **Path lines:** the lines are drawn in the static figure only, at
     national scale. A published path layer that a reader can zoom or
     download (the Stage-4 Leaflet maps) needs its own rule first (pending
     item below).
     *(2026-11-26: the rule is Decision 29 point 3 (P4a): the Stage-2
     paths are also in the interactive maps, as built, with a maximum
     zoom.)*
   - **Policy:** `docs/sensitive-data-policy.md` §3 gets one rule for
     modelled paths and crossings. `assert_no_raw_points()` stops all point
     geometry, so a published site is a table row or a grid cell, never a
     point layer. The publish check for the 10 km rule is written with the
     publishable table (task 12.7).

**What was seen before this Decision (pre-registration, stated plainly):**
- **The network results were seen** (Week 11): the linchpin, cut and pendant
  nodes, the number of bridges and the bridge list on the console, the path
  costs, the length/gap ratios, the reserves that paths cross, and the NTCA
  overlap. The author knows which links are bridges.
- **Road figures seen:** the Decision-15 data check (barrier-road cells are
  17.5 % of India's cells; cells by class; 2,711 reserve cells touched) and
  the Week-9 QA (535,592 barrier-road cells in the footprint). The field
  names of the road layer (`osm_id`, `highway`).
- **The Decision-18 result was seen:** the routes are robust on all three
  variants. A robust label in point 6 is therefore the more likely result.
  The 2/3 limit is the Decision-19 value; it was not set from a crossing.
- **Not seen by anyone:** a road crossing. No crossing is computed, and the
  paths layer and the `tbl_12_*` and `tbl_13_*` tables hold no road field.
- **Not seen by the chat that drafted this Decision:** the path geometry and
  the `tbl_12_*` and `tbl_13_*` files (the documents only).
- **The author did not look at the paths on a map that shows roads** (stated
  2026-10-10).
- Result: `on_bridge` is post-result for **which links** it marks and
  pre-result for **where** the sites are. `shared`, the site positions, the
  counts and the variant label are pre-result. No rule uses a crossing
  count, a cost or a road class.

**Reason and sources:**
- **What the term means in the literature.** A pinch point is a bottleneck
  where movement is funnelled inside a linkage, and a small loss of area
  there can cut the linkage. The mapping method uses current flow from
  circuit theory inside least-cost corridors (WHCWG 2013; McRae 2012). For
  16 protected areas in central India, pinch points are parts of the
  linkages where movement is restricted by poor habitat, transport networks,
  human habitation, or a mix (Dutta et al. 2016). This project has paths,
  not corridors, and no circuit run, so point 5 defines the term for this
  project and states the difference. A circuit-theory check stays a pending
  item (after Stage 3).
- **Path × highway is an established step.** Factorial least-cost paths were
  intersected with highways and the crossings ranked by intensity, with
  movement data as a check (Cushman et al. 2013). In India, a count of the
  linear projects that pass through tiger corridors (399 proposed projects in
  the Central Indian and Eastern Ghats area) is the unit that planning uses
  (Pariwakam et al. 2018, from news reports). This project has no movement
  data, so the crossings are not validated.
- **Roads are almost everywhere.** 57 % of the area of the tiger
  conservation landscapes is in the road-effect zone (Carter et al. 2020),
  and 17.5 % of India's 1 km cells are barrier-road cells (Decision 15). "A
  link crosses a road" is therefore true for almost every link. The result
  is where, how many, and which crossings the network depends on — hence the
  two flags.
- **Cells, not line intersection.** The engine saw the roads as cells
  (`touches = TRUE`), and a path is a line through 1 km cell centres. A
  line-on-line intersection with an OSM road has an error of about 1 km, and
  a path beside a road can cross the line many times. A run of cells is the
  crossing in the terms of the surface.
- **`on_bridge`.** A bridge is the only connection between two parts of a
  set (Decision 19 point 5). A barrier road on that path is a place where
  the modelled network has no second route. This ties the pinch point to
  the meaning in the literature (a small loss cuts the connection) without a
  corridor width.
- **`shared`.** Two or more edges through one place is the path-based
  analogue of a high corridor intensity in Cushman et al. (2013).
- **No order by class.** Decision 15 gave one barrier value to the four
  classes, because the OSM class is only an approximate traffic proxy in
  India. An order by class would claim more than Decision 15 did.
- **5 km.** The Decision-18 route distance (about one resident female
  home-range radius). Two crossings inside that distance are one place for a
  tiger and for a mitigation structure.
- **Repeat on the variants.** `road15` and `road50` change the cost of each
  road cell. Decision 18 found the routes robust at 5 km, but it did not
  test the road crossings, and the bridges can differ by surface (the cut
  nodes differ on `noghm` and `road50`).
- **10 km.** A crossing is a modelled place on a public road, not a tiger
  location. The reason for the coarse position is false precision: the path
  position depends on judgement values (Decisions 14–16), and a 1 km "tiger
  crossing" on a public map can be read as an observed place. 10 km is the
  Decision-11 approach-zone width and two times the merge distance.

**Judgement values:** 5 km (site merge and variant distance), 2 edges
(`shared`), 2/3 (robust limit), 10 km (published position).

**Rejected:**
- *a2 — motorway and trunk only; a3 — all four classes for the crossings,
  motorway and trunk only for pinch points.* The engine did not separate the
  classes (Decision 15).
- *n2 — a new pull of `ref` and `name`.* A second road read with a
  different field set; names come from the hand check.
- *b2 — the 73 edges only; b3 — the 13 bridges only; b4 — all 97 paths.* b3
  cannot give `shared`; b4 counts paths that are not links.
- *k2 — no flag.*
- *c2 — line-on-line intersection.* See Reason.
- *r2 — no exit and entry cells; r3 — no reserve cell.* A road at a reserve
  edge is a real crossing for an animal that leaves the reserve; the flag
  keeps the information.
- *m2 — no merge; m3 — 10 km.* m2 makes one road section into many sites;
  10 km has no basis in the earlier Decisions as a "same place" distance.
- *d2 — `on_bridge` only; d3 — `shared` only; d4 — order by road class; d5 —
  order by edge betweenness.* d5 needs a new network metric after the
  network results were seen.
- *t2 — the term "priority crossing".*
- *e1 — baseline only; e3 — the two road variants only.*
- *p2 — state and district only; p3 — the 1 km cell.*
- *q2 — one table; g2 — a schematic graph with no map.*

**Limitations:**
- A crossing is a modelled place. No tiger movement data checks it.
- The path is one route of minimum cost. A tiger can cross the same road at
  a different place; a path a few cells away gives a different site.
- `on_bridge` comes from the geometry rules of Decisions 17 and 19 (no cost
  threshold). A bridge can be a link with no literature support; `lit_flag`
  marks the four known cases.
- Joined crossings can make a chain: a path beside a road gives a long
  site. `span_km` shows it; no upper limit is set.
- Roads inside a block of contiguous reserves get no crossing (a contiguous
  pair has no path). Roads inside one reserve are counted only on the exit,
  entry or through cells of a path.
- Crossing structures are not mapped (Decision 15 point 6): a pinch point
  can be at a place that has an underpass.
- Railways, canals and power lines are not in the road layer.
- The OSM class is not a traffic volume, and no road name is in the data.
- The district layer is from the 2011 Census.
- The numbers 5 km, 2, 2/3 and 10 km are judgement values.

**Consequences:**
- `scripts/07`: STEP 12.1 builds the barrier-road cells with their class
  (the guard of point 1); STEP 12.2 computes the baseline crossings →
  `tbl_14_road_crossings.csv`; STEP 12.3 builds the sites and applies point
  5 → `tbl_14_pinch_points.csv`; STEP 12.4 repeats on the variants →
  `tbl_14_pinch_variant_comparison.csv` (now required); STEP 12.5 is the QA
  → `tbl_14_pinch_qa.csv`; STEP 12.6 writes `tbl_03` and `tbl_03b`; STEP
  12.7 draws `fig_03`.
- QA (STEP 12.5) checks, with a stop on any failure: the functions on a
  hand-made case (a known path, a known road, a known count, one knight
  step over a road cell); each crossing cell is in the cell list of its
  path and is a barrier-road cell; each barrier-road cell in a cell list is
  in one crossing only; no crossing for a contiguous pair or a pair that is
  not in the network; each crossing is in one site only; two sites are more
  than 5 km apart; the counts per link and per site add up to the table
  totals; no committed table holds a 1 km position.
- `R/00_config.R`: new `PINCH_*` settings.
- `docs/sensitive-data-policy.md`: one new rule in §3.
- `docs/project-plan.md`: task 12.5 is required; `fig_04` becomes `fig_03`
  in the Week-12 text.
- The Week-12 write-up reports the labels as fixed here.

This closes the **[Week 12] Pinch-point rule** pending item.

### Decision 21 — Occurrence cleaning: record source, rule steps, uncertainty sets, obscured set, presence cells, background, minimum sample
**Date:** 2026-10-11 (fixed **before** any record is cleaned and before any
cleaned count is made — see "What was seen before this Decision")
**Choice:** Settings in `R/00_config.R` (`OCC_*`). The Stage-3 script
(`scripts/08_<verb_object>.R`, named in task 13.2) applies them. Fork codes
as raised on 2026-10-11: a3, n1, b1, c2, z2, o2, e1, g3, h2, k2. *(c2
replaces c1 by the amendment of 2026-10-11, made after the names stage of
STEP 13.1 and before any count — see "Amendment 1".)*

1. **Record source — the two GBIF files are read again.**
   - The rule needs `occurrenceStatus` and `issue` for the tiger records.
     The interim tiger layer (`occ_tiger_gbif_raw_7755.gpkg`) holds eight
     fields and not these two. The interim background layer
     (`effort_background_tgs_7755.gpkg`) holds `yr` only. Stage 3 therefore
     reads the two SIMPLE_CSV files of the Week-2 downloads again
     (`data/raw/gbif/`, `data/raw/gbif_background/`). There is no new
     download, and the two DOIs do not change.
   - **Entry state (step 0).** The `scripts/01` filter is repeated: a record
     with two coordinates, inside the India polygon
     (`boundary_india_national_7755.gpkg`). For the background also: year
     2006 to 2022, and not the tiger (`speciesKey`).
   - **Guard.** Tiger: the set of `gbifID` values of the entry state must be
     the set in the interim layer. Background: the number of records must be
     the number in the interim layer (that layer has no identifier). A
     difference stops the script.
   - **Fields that the rule uses:** `gbifID`, `datasetKey`,
     `occurrenceStatus`, `basisOfRecord`, `year`, `decimalLatitude`,
     `decimalLongitude`, `coordinateUncertaintyInMeters` and `issue`; for
     the background also `speciesKey`, `order` and `family` (task 13.4). The
     GBIF documentation lists each of them in the simple format. Task 13.2
     reads the header line of each file. If a field is not there, this
     Decision gets a dated amendment before any record is removed.
2. **Rule steps, in one fixed order (`OCC_STEP_ORDER`).** The two sets get
   the same steps, the same values and the same order (point 7). Each
   record is counted at the first step that removes it.

   | Step | Name | A record stays if | Fork |
   |---|---|---|---|
   | 1 | `status` | `occurrenceStatus` is `PRESENT` | c |
   | 2 | `basis` | `basisOfRecord` is `HUMAN_OBSERVATION`, `MACHINE_OBSERVATION`, `OBSERVATION`, `OCCURRENCE` or `MATERIAL_SAMPLE` | c2 (amended) |
   | 3 | `year` | `year` is 2006 to 2022 | b1 |
   | 4 | `coord_flags` | `issue` holds no flag of `OCC_ISSUE_REMOVE`; the two coordinates are not both zero and not equal | z2 |
   | 5 | `uncert_na` | `coordinateUncertaintyInMeters` has a value above zero | n1 |
   | 6 | `uncert` | the value is ≤ 5,000 m (point 3) | a3 |
   | 7 | `centroid` | the record is more than 1 km from the centroid of India, of each state and of each district | z2 |
   | 8 | `zoo` | the record is more than 1 km from each OpenStreetMap zoo | z2 |
   | 9 | `footprint` | the 1 km cell of the record is a complete-case cell of the covariate stack | fixed |

   - **Step 1.** `ABSENT` is removed. A record with no value is removed too:
     a missing value does not show a presence. The table counts the two
     cases in two columns.
   - **Step 2 (c2; amended 2026-10-11, was c1).** The kept types are
     `OCC_BASIS_KEEP`. All other record types are removed: preserved, fossil
     and living specimens, material citations, and a missing value. Before
     the amendment, material samples, `OBSERVATION` and `OCCURRENCE` were
     removed too. The two files hold no `OBSERVATION` and no `OCCURRENCE`
     record (names stage), so the amendment changes the result for material
     samples only.
   - **Step 3 (b1).** The limits are `BASELINE_YEAR` and `CURRENT_YEAR`,
     the bounds of the background download. A record with no year is
     removed. For the background this step must remove no record (the
     download and step 0 gave the window); the count is a check.
   - **Step 4.** `OCC_ISSUE_REMOVE` is the list of GBIF flags that say that
     a coordinate is wrong, or that GBIF changed it on an assumption:
     `ZERO_COORDINATE`, `COORDINATE_OUT_OF_RANGE`, `COORDINATE_INVALID`,
     `COUNTRY_COORDINATE_MISMATCH`, `PRESUMED_SWAPPED_COORDINATE`,
     `PRESUMED_NEGATED_LATITUDE`, `PRESUMED_NEGATED_LONGITUDE`,
     `COORDINATE_REPROJECTION_FAILED`, `COORDINATE_REPROJECTION_SUSPICIOUS`
     and `COORDINATE_UNCERTAINTY_METERS_INVALID`. The flags of
     `OCC_ISSUE_REPORT` are counted and remove no record:
     `GEODETIC_DATUM_ASSUMED_WGS84`, `GEODETIC_DATUM_INVALID`,
     `COORDINATE_ROUNDED`, `COORDINATE_REPROJECTED` and
     `COORDINATE_PRECISION_INVALID`. Task 13.2 lists the flag names that are
     in the two files (names and counts); a different spelling gets a dated
     note here before any record is removed.
   - **Step 4, the two coordinate tests.** A record at 0°, 0°, and a record
     with latitude equal to longitude, cannot be inside India (latitude is
     below 38° and longitude is above 68°). Step 0 has removed them. The two
     tests stay as checks and must count zero.
   - **Step 5 (n1).** A record with no uncertainty value, or with a value
     of zero or below, is removed. The number of decimal places of a
     coordinate is not used.
   - **Step 7.** The centroid is the geometric centroid of the polygon in
     EPSG:7755 (`sf::st_centroid()`), for three layers
     (`OCC_CENTROID_LEVELS`): India (1), the states
     (`boundary_states_7755.gpkg`, 36) and the DataMeet Census-2011
     districts (641). The distance is `OCC_CENTROID_DIST_M` = `GRID_CELL_M`.
   - **Step 8.** A zoo is an OpenStreetMap feature with `tourism` = `zoo`,
     a point or an area, in the cached Geofabrik India file of Week 2
     (`data/raw/osm/geofabrik_cache/`; no new download). The distance is
     from the record to the feature (zero inside an area), and the limit is
     `OCC_ZOO_DIST_M` = `GRID_CELL_M`. If the read gives no zoo feature, the
     script stops: a read that failed is not "no zoo".
   - **Step 9.** The cell is the cell of `cov_stack_1km_7755.tif` that
     holds the record. The record stays if that cell has a value in each
     band (the Decision-10 common mask). This step also removes a record
     that is inside the India polygon on a cell with its centre outside.
3. **Two uncertainty sets (a3).** Each record that passes all nine steps
   gets `uncert_set`:
   - `1km`: the value is ≤ 1,000 m (`OCC_UNCERT_MAIN_M` = `GRID_CELL_M`).
   - `5km`: the value is above 1,000 m and ≤ 5,000 m (`OCC_UNCERT_WIDE_M`,
     the Decision-18 distance).
   - **The 1 km set** is the records with `1km`. It is the main set.
   - **The 5 km set** is the records with `1km` or `5km`. It is for one
     sensitivity run (point 9). It does not replace the main set
     (point 8).
4. **Obscured set (o2).** No step removes a record because it is obscured;
   step 6 removes it because its uncertainty is above the limit. One
   labelled set is kept from the records that step 6 removes:
   - A record is in the obscured set if it passed steps 1 to 5, its
     `datasetKey` is the iNaturalist dataset (`OCC_INAT_DATASET_KEY`,
     "iNaturalist Research-grade Observations"), and its uncertainty is
     ≥ 25,000 m (`OCC_OBSCURED_MIN_UNCERT_M`).
   - Each record gets the 0.2° cell of its public coordinates
     (`OCC_OBSCURED_CELL_DEG`): the cell with its south-west corner at the
     coordinates rounded down to a multiple of 0.2°. iNaturalist puts the
     public point in the cell that holds the true position.
   - Steps 7 to 9 are not applied: the public point is a random point in
     the cell, so a distance of 1 km from it has no meaning.
   - **The obscured set is never a 1 km presence.** Its uses are an input
     to Decision 22 (effort) and to the Decision of point 8.
   - The script counts the iNaturalist records that step 6 removes with an
     uncertainty below 25,000 m. They are in no set.
   - The same rule is applied to the background, for the count only.
5. **Presence cells (e1).** The unit of the model is the 1 km cell, not the
   record.
   - A presence cell of a set is a complete-case cell with one or more
     records of that set. `n_cells_1km` and `n_cells_5km` are the two
     counts.
   - The number of records in a cell is kept as a count. It is not a
     weight.
   - There is no thinning by distance (`OCC_THIN_RULE` = `one_per_cell`).
   - The clean layer keeps each record that passed the nine steps, with its
     cell number, so that the count per cell and per year stays available.
6. **Tool (z2, not z3).** Base `sf`, `terra` and `dplyr` rules. The
   `CoordinateCleaner` package is not used. The zoo layer needs one more
   read of the cached OpenStreetMap file with `osmextract`. No new package.
7. **Background (g3).** The Mammalia background goes through steps 0 to 9,
   points 3 and 5, with the same values and the same order.
   - **1 km background:** the complete-case cells with one or more
     background records with `uncert_set` = `1km`, from all datasets.
   - **5 km background:** the same with `1km` or `5km`.
   - **Matched 1 km background:** the 1 km background, with only the
     records of a dataset that holds one or more records of the tiger 1 km
     set (`OCC_BG_MATCH_MIN_TIGER` = 1; the match is on `datasetKey`). Each
     background record gets `ds_match` (true or false).
   - No matched 5 km background is built.
   - The attrition table gives each step for the two sets, for all records
     and by dataset.
   - The pending item "target-group scope" (which mammals) does not change.
     Task 13.4 gives its evidence.
8. **Minimum number of presence cells (h2) and what changes (k2).** The
   test value is `n_cells_1km` of the tiger records. Fixed now:

   | `n_cells_1km` | Outcome for Week 14 |
   |---|---|
   | below 25 (`OCC_MIN_CELLS_MODEL`) | **No 1 km suitability model.** Week 14 starts with a numbered Decision between (i) no suitability model — Stage 3 gives the effort result — and (ii) a model at a coarser grain. The inputs that (ii) can use are the 5 km set and the obscured set. A 1 km model on the 5 km set is not an option |
   | 25 to 79 | **A reduced model.** The feature classes are linear and quadratic at most (`OCC_REDUCED_MAX_CLASSES` = `lq`). Each output of the model says that the sample is small. The other settings are a Week-14 Decision; it can be more strict, not less |
   | 80 or more (`OCC_MIN_CELLS_FULL`) | **The planned model** (`maxnet`; the settings are a Week-14 Decision) |

   - Task 13.3 compares the count with the two limits and states the
     outcome. The outcome does not change after that.
   - No minimum is fixed here for a background set. The Week-14 Decision
     fixes one, and it must say that the background counts were seen.
9. **The model sets for Week 14 (`OCC_MODEL_SETS`).** One main set and two
   sensitivity sets. Each sensitivity set changes one choice:

   | Set | Tiger cells | Background | Tests |
   |---|---|---|---|
   | `main` | 1 km set | 1 km background, all datasets | — |
   | `uncert5km` | 5 km set | 5 km background, all datasets | the uncertainty limit (a3) |
   | `matched` | 1 km set | matched 1 km background | the observer group (g3) |

   - The two sensitivity sets are run only if the main model is run
     (point 8).
   - The comparison rule and its labels are a Week-14 Decision, fixed
     before a model is fitted.
10. **Sensitivity and publication.**
    - The clean tiger layer holds precise positions (policy tier T2). The
      obscured set is tier T1. The layers stay under `data/` (gitignored).
    - A `tbl_15_*` table holds counts. It holds no coordinate, no cell
      number and no 0.2° cell.
    - The console text that goes to a chat holds counts and field names
      only.
    - A published form of a tiger-record surface is Decision 22, point (g).

**What was seen before this Decision (pre-registration, stated plainly):**
- **In the documents:** 4,606 tiger records inside India (93 % of the pull);
  a median coordinate uncertainty of about 30 km; years 1840 to 2026;
  39,057 background records inside India (75 % of the pull), 2006 to 2022;
  the Phase-1 result (about 116 clean baseline points for 7 reserves, with
  a different rule).
- **By the author, on the Week-2 console (`scripts/01`, Blocks 2 and 3):**
  the record-type mix of the tiger records, the number with no uncertainty
  value, the 90th percentile of the uncertainty, and the background records
  per year. The author stated on 2026-10-11 that these values are not
  remembered, and that the raw layers were not opened and the records were
  not looked at on a map after Week 2. Forks a, n and c are
  therefore post-seen in principle for the author.
- **By the chat that drafted this Decision:** the documents and the scripts
  only. No data file, no field value, and none of the three Week-2 values
  above.
- **Research that tells the direction of a result (2026-10-11):**
  iNaturalist obscures the tiger, and an obscured record has an uncertainty
  of about 28 to 31 km in India. Step 6 will therefore remove most or all
  iNaturalist tiger records. This agrees with the 30 km median. It is an
  inference; no record was checked.
- **The Phase-1 count is above the two limits of point 8.** The limits are
  from the literature and from the `maxnet` default (see Reason). They were
  not set from a count of this project.
- **The choices.** The chat gave one recommended option for each fork. The
  author took it for each fork but one: the chat recommended a1 (one limit
  of 1,000 m), and the author chose a3. a3 adds the 5 km set and takes no
  record out of the main set. *(This was the state when the Decision was
  recorded. For fork c, see "Amendment 1".)*
- **Not seen by anyone:** a cleaned count, the datasets of the tiger
  records, the GBIF flags in the two files, the number of obscured records,
  and a zoo layer.

**Amendment 1 — 2026-10-11, after the names stage of STEP 13.1, before any
count:**
- **What was run.** `scripts/08_prepare_occurrences.R` with `RAW_STAGE` =
  `names`, on the project machine. It read the two GBIF files and printed
  field names and distinct values. It printed no count of records, wrote no
  file and removed no record.
- **What the names showed.**
  - Each file has the 50 fields of the GBIF simple format. Each field of
    point 1 is there.
  - `occurrenceStatus` holds only `PRESENT` in the two files. Step 1 will
    remove no record.
  - No flag of `OCC_ISSUE_REMOVE` is in the two files. The flag part of
    step 4 will remove no record.
  - `basisOfRecord` holds five types in each file: `HUMAN_OBSERVATION`,
    `MACHINE_OBSERVATION`, `MATERIAL_CITATION`, `MATERIAL_SAMPLE` and
    `PRESERVED_SPECIMEN`.
  - The iNaturalist dataset key is in the two files. The tiger file has one
    `speciesKey`.
- **Flags with no rule that the stage marked for review — no amendment.**
  `COUNTRY_DERIVED_FROM_COORDINATES`, `CONTINENT_DERIVED_FROM_COORDINATES`
  and `COUNTRY_INVALID` (background only) are about the country and the
  continent text. They do not say that a coordinate is wrong, and step 0
  uses the India polygon.
- **Date flags — no amendment (y1).** `RECORDED_DATE_MISMATCH` and
  `RECORDED_DATE_INVALID` are in the two files, and step 3 uses `year`.
  Step 3 stays as it is: the `year` field of GBIF, for the two sets, which
  is the field of the 2006–2022 window of the background download. For a
  mismatch, GBIF keeps the part of the date on which the fields agree; the
  examples of its page keep the year. A conflict in the year is not in
  those examples (not verified). The rejected option was y2: also remove a
  record with one of the two flags.
- **Record types — c2 replaces c1 (the author's choice).** Step 2 now
  keeps `OBSERVATION`, `OCCURRENCE` and `MATERIAL_SAMPLE` too.
  - What was seen when the choice was made: the five type names above, and
    a flag for nucleotide sequences in the tiger file. The chat pointed to
    the two facts and proposed no change.
  - Not seen: a count. The number of material samples is not known.
  - Direction, stated plainly: c2 keeps more records than c1 and never
    fewer, so `n_cells_1km` with c2 is equal to or above its value with c1.
    The limits of point 8 do not change. The research of this Decision had
    shown that the clean set is probably small.
  - The rule is the same for the background.

**Amendment 2 — 2026-10-11, after the raw counts of STEP 13.1 (task 13.2),
before any clean count:**
- **What was seen.** The raw counts of `tbl_15_occ_raw_counts.csv` (the
  change log of 2026-10-11 gives them). By the chat: the GBIF registry
  entries of three tiger datasets, and the GBIF API counts of one of them.
- **The fact.** The dataset "Camera trap database of Tiger from Rajaji
  National Park" (305 records, all machine observations) says that its
  positions were degraded for security. None of its records has an
  uncertainty value, so step 5 removes all of them. A dataset can also
  degrade its positions and give a small uncertainty value. No rule step
  finds that.
- **Addition (v1; a QA check, not a rule step).** For each dataset that
  gives one or more records to the 1 km set or to the 5 km set, the script
  reads the GBIF description of the dataset and looks for words about
  degraded, generalised or obscured positions. A hit stops the script
  before the clean layers are written, and the author decides: keep the
  dataset, or a further amendment. The word list and the way to record a
  decision are process choices of task 13.3.
- **Direction.** The check removes no record. It can only stop the script.
  A later removal of a dataset is a post-result amendment, and the record
  must say so.
- **Rejected:** v2 — no check.

**Outcome of the dataset check (Amendment 2) — 2026-10-17:**
- **First run of STEP 13.2:** the check stopped on one dataset, so nothing
  of STEP 13.2 was written. The dataset is "Mammal occurrence in rainforest
  fragments of the Valparai Plateau and Anamalai Tiger Reserve, Western
  Ghats, India (2005-06)" (`3732112e-848c-4fcc-b62d-e5acb9d12099`). It gives
  5 records to the 1 km set and none to the 5 km set only.
- **The word:** "approximat", in this method sentence of the GBIF entry:
  "Geographic location was chosen as the approximate midpoint of line
  transects or, in the case of opportunistic surveys, approximately based
  on name of locality or place with a coordinate uncertainty in metres
  assigned to it."
- **The author's choice: k1 — keep the dataset** (in `OCC_DATASET_CLEARED`).
  Each record has a coordinate uncertainty, and step 6 uses that value; the
  word describes the method and does not say that a position was degraded.
- **What was seen when the choice was made:** the attrition, the three sets
  and the outcome of point 8 (the console of the first run prints them
  before the check).
- **The choice does not change the outcome of point 8.** With k2 (remove
  the dataset; rejected), `n_cells_1km` would be 12 to 17, which is below
  25 as is 17.
- **The other five datasets with a kept record** had no word of the list.

**Outcome of point 8 (task 13.3, `scripts/08` STEP 13.2, 2026-10-17):**
- `n_cells_1km` = **17** (45 records), which is below `OCC_MIN_CELLS_MODEL`
  (25). The outcome is **`no_1km_model`**: no suitability model at 1 km.
- By point 8, Week 14 starts with a numbered Decision between (i) no
  suitability model — Stage 3 gives the effort result — and (ii) a model at
  a coarser grain, with the 5 km set and the obscured set as the inputs
  that it can use. A 1 km model on the 5 km set is not an option.
- By point 9, the sensitivity sets `uncert5km` and `matched` are run only
  with a main model, so they are not run.
- The outcome does not change after this run (point 8). It is locked in
  `R/00_config.R` (`OCC_POINT8_OUTCOME`, process choice r1, 2026-10-17):
  `scripts/08` stops if a later run gives another outcome.

**Outcome of the dataset check on the background (task 13.4, `scripts/08`
STEP 13.3) — 2026-10-17:**
- **First run of STEP 13.3:** the check (process choice d1: the same check,
  word list and cleared list as for the tiger) stopped on five background
  datasets, so nothing of STEP 13.3 was written. In each, the word is not
  about a degraded position:

  | Dataset (key) | Background 1 km / above 1 km | The word, in context |
  |---|---|---|
  | Bird surveys and leopard study, Anamalai Hills (1999–2020) (`b045f965-…`) | 3,201 / 0 | "degraded forest fragments" (the habitat); "approximately 2,223 point-count surveys"; positions from a place name "with a coordinate uncertainty in metres assigned to it"; the position is "the start point of line transects" |
  | Hornbill-survey line transects, Western Ghats (2005–06) (`7528e073-…`) | 146 / 10 | "the approximate starting point or midpoint of each line transect based on GPS records"; the uncertainty is "based on transect length and positional error" |
  | Fruiting trees and their visitors, Anamalai Hills (`cf973c89-…`) | 111 / 0 | "approximately 3000 mm annual rainfall"; no sentence about the positions |
  | India Roadkill Monitoring Project (`f334ae5e-…`) | 97 / 0 | "ecologically sensitive landscapes"; also "Coordinate uncertainty values recorded as 0 m were adjusted to either 30 m or 100 m" |
  | Bird-survey transects, Dampa Tiger Reserve landscape (2014) (`f896ef0c-…`) | 26 / 0 | "the approximate midpoint of line transects … with a coordinate uncertainty in metres assigned to it" (the sentence of the k1 dataset) |

- **The author's choice: e1 — keep all five** (in `OCC_DATASET_CLEARED`,
  each with the date and its reason).
- **The roadkill note:** in GBIF an uncertainty of 0 often means "not
  known", and step 5 removes it. This publisher replaced 0 with 30 m or
  100 m, so such a record passes steps 5 and 6 with a value that the
  publisher assigned.
- **What was seen when the choice was made:** the background attrition, the
  four background sets and the taxa (the console of the first run prints
  them before the check).
- **Effect:** the five datasets give 3,581 of the 20,905 records of the
  1 km background (17 %). None of them is a matched dataset. The tiger
  outcome does not change.
- **Rejected:** e2 — clear some and remove the others (a post-result
  amendment).
- **Second run:** six hits (the k1 dataset is in the background too), all
  cleared; the outputs were written.

**Reason and sources:**
- **1,000 m.** The covariates are on a 1 km grid. With an uncertainty of
  1 km or less, the true position is in the cell of the record or in a
  cell next to it. In a simulation study, model performance fell with
  more position error and with a coarser grain, and a coarser grain did
  not make up for the error (Gábor et al. 2022). The limit is the grid
  size, not a value from the data.
- **5,000 m as a second set.** It is the Decision-18 distance (about one
  home-range radius of a resident female). A record can then be five cells
  from its covariates, so the set is for a sensitivity run only.
- **No value = removed.** A missing uncertainty does not show a precise
  position, and the decimal places of a coordinate show the format, not
  the accuracy.
- **2006 to 2022.** The background has no record outside this window, so a
  different window for the tiger gives the two sets a different time
  bias. The covariates are from 2021 and 2022; a record from 1840 is from a
  different land cover.
- **Record types.** A specimen has the position of a collection place or a
  museum, and often an old date. A material citation is a record from a
  publication. A material sample can be scat or hair with a true field
  position. By Amendment 1 it stays, and it goes through the same steps for
  uncertainty, centroid and zoo as each other record. `OBSERVATION` and
  `OCCURRENCE` give no method; they stay by c2 and are not in the files.
  *(Before Amendment 1: these three types were removed, because the type
  alone does not show the method.)*
- **Flags.** The Week-2 downloads used `hasGeospatialIssue = FALSE`, so
  some flags of the list are expected to count zero (not verified which).
  The flags for an assumed datum are not removed: they are on a large part
  of all GBIF records (as far as known), and the shift is probably small
  against 1 km (not measured for India).
- **Centroid and zoo.** Records are often given the centre of a country or
  a province, or the place of an institution, and automated tests for
  these are standard (Zizka et al. 2019). This Decision uses the same
  ideas with layers that are on disk. A zoo record is a true record of a
  tiger and a false record of habitat. A captive record on iNaturalist is
  not research grade, so the iNaturalist dataset on GBIF does not have it
  (as far as known; not verified).
- **Obscured records.** iNaturalist gives an obscured record a random
  point in a cell of a 0.2° grid and sets the public accuracy to the
  diagonal of the cell; one GBIF example has 29,458 m. The diagonal is
  about 28.4 km at 37° N and about 31.3 km at 7° N (computed for this
  Decision). 25,000 m is below the smallest value in India and above the
  5 km limit. The GBIF simple format has no field that says "obscured", so
  the set is found from the dataset and the uncertainty.
- **One presence per cell, no thinning.** Two records in one cell give the
  model the same covariates. The background, not a thinning distance,
  corrects the effort bias (Decision 5). A thinning distance on top of it
  would correct the bias two times and make a small set smaller.
- **Background by the same rule, with a matched set.** The target-group
  method needs a background with the bias of the presence records, from
  species "observed by similar methods" (Phillips et al. 2009). The same
  rule can give two different observer groups: most mammals are not
  obscured on iNaturalist and pass step 6, and the tiger does not. The
  matched set keeps only the datasets that also gave a clean tiger record.
  It is the nearer set to "similar methods", and it can be small, so it is
  the sensitivity set and not the main set.
- **25 and 80.** For simulated species in a real study area, the minimum
  number of records for an accurate model was 14 for a narrow-ranged and
  25 for a widespread species (van Proosdij et al. 2016); 25 is the higher
  value. `maxnet` chooses its default feature classes from the number of
  presences: linear below 10, plus quadratic below 15, plus hinge below
  80, plus product from 80 (`maxnet.formula()`, read 2026-10-11). 80 is
  therefore the count at which the default model is the full one.
- **Below the minimum, a Decision and not an automatic drop.** The risk
  table of the plan has "drop it" for a model that adds little. k2 keeps
  proposal question 3 open for one more Decision, with the caution of
  Gábor et al. (2022) about a coarser grain.

**Judgement values:** 5,000 m (second set), 25,000 m (obscured), 1 km
(centroid and zoo distance), 1 tiger record (dataset match), 25 and 80
(presence cells), `lq` (reduced model). The flag list of step 4 is a
judgement list.

**Rejected:**
- *a1 — one limit of 1,000 m; a2 — one limit of 5,000 m.* a3 holds a1 as
  its main set.
- *n2 — keep a record with four or more decimal places; n3 — keep.*
- *b2 — 2014 to 2022; b3 — all years.*
- *c1 — only `HUMAN_OBSERVATION` and `MACHINE_OBSERVATION`.* The first
  choice; replaced by c2 in Amendment 1.
- *y2 — remove a record with a date flag* (Amendment 1).
- *z1 — no zoo rule; z3 — `CoordinateCleaner`.* z3 is a published method,
  but it is a new dependency, and the coverage of its reference tables for
  India is not known.
- *A rule by land-cover class (for example, no record on built-up land).*
  Not raised as an option: it removes presences with a covariate of the
  model.
- *o1 — no obscured set.*
- *e2 — thinning at 5 km; e3 — no rule for duplicates.*
- *g1 — the same rule only; g2 — the matched datasets as the main
  background.*
- *h1 — one limit of 25.*
- *k1 — no model below the limit, with no further Decision.*

**Limitations:**
- The uncertainty value comes from the observer or the publisher. A small
  value can be wrong, and a record with no value can be precise. A dataset
  that gives no value loses all its records at step 5; the table by dataset
  shows it.
- An obscured record is found by inference. An iNaturalist record with a
  large uncertainty for a different reason gets a 0.2° cell that is not
  sure to hold the true position.
- The two sets can come from different observer groups (see Reason). The
  matched set tests this; it does not remove it.
- The centroid is the centre of a polygon of this project. A record at the
  centre point of a gazetteer can be more than 1 km from it.
- The OpenStreetMap zoo layer is not complete, and the coverage for India
  is not known. A captive animal at a place with no zoo tag stays.
- A material sample (step 2, c2) can be tissue from a captive or a dead
  animal, or it can have the position of a laboratory. The zoo rule finds
  only a zoo that is on the map. The record type does not say how the
  sample was found.
- The year of a record with a date flag is the year that GBIF gives
  (Amendment 1).
- The species identification is not checked.
- The datum of a record with an assumed datum is not checked.
- The window is 17 years; the covariates are from 2021 and 2022.
- A presence cell is not a count of tigers, and one cell per record set
  drops the number of visits.
- The limits 25 and 80 are for the number of cells, not for their spread.
  Clean records are probably grouped in a small number of reserves (not
  verified). The study behind 25 used simulated species with no sampling
  bias.
- The numbers in "Judgement values" are judgement values.

**Consequences:**
- `R/00_config.R`: new `OCC_*` settings. By Amendment 1, `OCC_BASIS_KEEP`
  has five values.
- `scripts/08` (task 13.2 onward): reads the two GBIF files, not the
  interim layers (the interim layers are the guard of point 1). Outputs:
  the clean tiger layer `occ_tiger_gbif_clean_7755.gpkg` (records, with
  `uncert_set` and the cell number), the obscured set, the clean
  background `effort_background_tgs_clean_7755.gpkg` (with `uncert_set`
  and `ds_match`), and the attrition table. The file name of the obscured
  set and the `tbl_15_*` slugs are process choices of task 13.2.
- QA (task 13.7), with a stop on any failure: the rule functions on a
  hand-made case first; the attrition adds up to the entry count for each
  set; no clean record fails a step; the two coordinate tests of step 4
  count zero; step 3 removes no background record; each obscured record
  has the iNaturalist key and an uncertainty of 25,000 m or more; no
  `tbl_15_*` table holds a position. By Amendment 2, also the check of the
  dataset descriptions (it stops the script before the clean layers are
  written).
- `docs/data-dictionary.md` (task 13.9): the placeholder entry of the clean
  layer has an `obscured` field. The clean layer has no such field; the
  obscured records are a separate set.
- `docs/project-plan.md`: task 13.1 done; a dated note on tasks 13.2 to
  13.4 and 13.7 (the new read of the two files, the zoo read, the obscured
  set, the three background sets).
- Week 14 starts with the outcome of point 8, then the Decisions that
  points 8 and 9 name.

This closes the **[Week 13] Occurrence-cleaning rule** pending item.

### Decision 22 — Effort surfaces: surfaces and uses, records, unit, settlement classes, kernel and radius, time windows, edge rule, Gi*, publication
**Date:** 2026-10-17 (fixed **before** any density surface is built and
before any count by time window is made — see "What was seen before this
Decision")
**Choice:** Settings in `R/00_config.R` (`KDE_*`).
`scripts/08_prepare_occurrences.R` STEP 13.4 (task 13.6) applies them. Fork
codes as raised on 2026-10-17: a2, p1, u2, b2, c2, d3, e2, f2, g1. *(Decision
21 uses some of the same codes. Write the Decision with the code, for
example "Decision 22 c2".)*

1. **Surfaces and their uses (a2).** Week 13 builds three surfaces for all
   years (2006–2022). Each surface uses the rules of points 2 to 7.

   | Surface | Input | Use |
   |---|---|---|
   | `effort` | the clean Mammalia background (point 2) | Shows where mammals are recorded (proposal question 4). A candidate bias input if Week 14 chooses a model at a coarser grain; Week 14 decides |
   | `tiger` | the clean tiger records (point 2) | Shows where tigers are recorded, for a comparison with the effort surface. Not a suitability surface. Not published (point 9) |
   | `settlement` | OpenStreetMap city and town points (point 4) | An access layer for the effort result. A candidate observer-bias covariate if Week 14 fits a model (Warton et al. 2013); Week 14 decides |

   - **No ratio surface** (tiger ÷ effort) in Week 13. A ratio is near to a
     simple bias-corrected model, so it is a part of the Week-14 model
     Decision.
   - **The obscured set is in no surface.** There is no matching background
     set: Decision 21 point 4 counts the obscured background and does not
     keep it. The position error of an obscured record is about 10 km on
     average (two random points in one 0.2° cell; computed for this
     Decision). The set stays an input to the Week-14 Decision.
   - **Target group:** all Mammalia (Decision 5). If Week 14 makes the
     target group smaller, the effort surface is built again with the same
     settings.
   - **No road surface.** The stack has `dist_road_m`.
2. **Records (p1).** The 5 km sets (`KDE_UNCERT_SETS`): the tiger records
   and the background records with `uncert_set` `1km` or `5km` (tiger: 300
   records in 44 cells; background: 23,901 records), from all datasets
   (`ds_match` is not used). The model sets of Decision 21 point 9 do not
   change.
3. **Unit (u2).** A complete-case 1 km cell with one or more records of the
   set counts 1 (`KDE_UNIT` = `cell`; the field `cell_1km`; Decision 21
   point 5). The number of records in a cell is not a weight. The same unit
   applies to the settlement points: a complete-case cell with one or more
   city or town points counts 1. A settlement point on a cell that is not a
   complete-case cell is not used; the script counts these points.
4. **Settlement classes (b2).** The points of
   `data/raw/osm/osm_settlements_7755.gpkg` with `place` = `city` or `town`
   (`KDE_SETTLEMENT_CLASSES`; 4,597 points: city 495, town 4,102). Villages
   (195,203 points) are not used.
5. **Kernel and radius (c2).**
   - **Kernel:** quartic (`KDE_KERNEL`), K(d) = (1 − (d / R)²)² for
     d < R and 0 from R. This is the kernel of the ArcGIS Kernel Density
     tool of Phase 1 (Silverman 1986, as the Esri documentation gives it).
   - **Radius:** R = `KDE_RADIUS_M` = 20,000 m. R is the support radius:
     the kernel is 0 from R. The standard deviation on each axis is
     R / √8 = 7,071 m (`KDE_SIGMA_M`). A tool that takes a standard
     deviation (the `sigma` of `spatstat`) gets 7,071 m, not 20,000 m.
     *(Checked for this Decision in `spatstat.explore` 3.2.5:
     `kernel = "quartic"` with `sigma` = 1 has a support radius of 2.83,
     which is √8.)*
   - **On the grid:** the weight of a cell is K at the distance between
     the two cell centres. The weights are scaled to a sum of 1 over the
     full disc.
   - **Value:** units per km² (a cell is 1 km²), after the edge rule
     (point 7). `NA` outside the complete-case cells. 32-bit float, on the
     grid of `cov_stack_1km_7755.tif`.
   - **One radius for all surfaces.** 20 km is the Phase-1 radius. Phase 1
     tested 10, 20 and 30 km and kept 20 km.
   - **QA radii (c2).** The three surfaces of point 1 are also built at
     10 km and 30 km (`KDE_RADII_QA_M`). They are for a QA comparison only
     and are not an input to any later step. For each surface and each QA
     radius the QA gives: (a) the Spearman rank correlation with the 20 km
     surface, on the cells where one or both surfaces are above 0; (b) the
     area above 0, in km²; (c) the maximum value. No rule uses these
     numbers. The radius stays 20 km whatever the result.
6. **Time windows (d3).**
   - The three surfaces of point 1 use all years, 2006–2022.
   - **Counts by window.** For each clean set (tiger 1 km set, tiger 5 km
     set, obscured set; background 1 km set, 5 km set and matched 1 km
     set): the number of records and the number of units (1 km cells; 0.2°
     cells for the obscured set) in each window of `KDE_WINDOWS`: 2006–2010
     (`BASELINE_WINDOW`), 2011–2017 (the years between) and 2018–2022
     (`CURRENT_WINDOW`). The window of a record is its `year`. One `tbl_15`
     table; its slug is a process choice of task 13.6. Counts only.
   - **Effort window surfaces.** The effort surface is also built for
     2006–2010 and for 2018–2022 (`KDE_WINDOW_SURFACES`), at 20 km only, from
     the units of the window: a cell counts if it has one or more
     background records of that window. A window surface is built only if
     the window has `KDE_WINDOW_MIN_UNITS` = 100 units or more. If it has
     fewer, the count is reported and no surface is built.
   - No tiger window surface. No settlement window surface: the settlement
     layer has no date.
   - Each window surface gives its unit count, its sum and its value range,
     as each other surface does. No other comparison of the two windows is
     fixed here.
   - The windows are the Phase-1 windows. They are not the census series
     (Decision 6; baseline 2014).
7. **Edge rule (e2).** A uniform edge correction (`KDE_EDGE`; Diggle 1985;
   the default of `spatstat` `density.ppp`).
   - The window is the complete-case cells of `cov_stack_1km_7755.tif`.
   - For each cell, M is the kernel mass of its disc that falls on window
     cells (the sum of the scaled weights of those cells). The value of the
     cell is its kernel sum divided by M. M depends on the window and the
     radius only, so one M per radius serves the three surfaces.
   - A cell with M below `KDE_EDGE_FLAG_MASS` = 0.5 keeps its value. The QA
     counts these cells for each radius.
8. **Getis-Ord Gi\* (f2).** Week 13 builds no Gi*. The Week-14 model
   Decision decides whether Gi* is built, where and how, as a part of the
   effort result. If it is built, its distance band is a new value: the
   Phase-1 documents give 50 km (final report) and 25 km (method notes and
   story-map outline).
9. **Publication (g1).**
   - **The tiger surface is never published and never committed**
     (`KDE_PUBLISH_TIGER` = `FALSE`). The same applies to its QA surfaces.
     They stay under `data/` (gitignored). With 44 units, a peak of the
     surface is at a record cell.
   - **The published tiger product is the count of clean records by
     reserve** (task 13.8). A count of 1 or 2 is not published; it is given
     as "fewer than 3" (`KDE_SMALL_N` = 3; `warn_small_n()`). Task 13.8 is
     optional: if it is not done, Week 13 publishes no tiger product.
   - **The effort and settlement surfaces** hold no tiger position (tier
     T0). They can be published at 1 km or coarser, through
     `assert_publishable_rast()`. Their published form is decided with the
     Stage-3 figures; each published map states the effort caveat
     (proposal §7).
   - The console text and each `tbl_15` table hold counts and statistics
     only: no coordinate, no cell number and no position of a maximum.

**What was seen before this Decision (pre-registration, stated plainly):**
- **In the documents (the author and the chat):** the cleaned counts of
  tasks 13.3 and 13.4 (tiger 1 km set 45 records in 17 cells; 5 km set 300
  records in 44 cells; obscured set 884 records in 104 cells of 0.2°;
  background 23,901 records; 1 km background 20,905 records in 4,554
  cells; matched 1 km background 6,082 records in 417 cells); the dataset
  shares (one dataset gives 273 of the 300 records of the tiger 5 km set;
  one background dataset gives 3,201 records of the 1 km background; two
  datasets give 4,829 of the 6,082 matched records); the background counts
  by order; the settlement classes; the Phase-1 KDE and Gi* settings and
  results.
- **By the author:** the Week-13 console of tasks 13.2 to 13.4. The author
  stated on 2026-10-17 that values from that console that are not in the
  documents are not remembered.
- **By the chat that drafted this Decision:** the documents, the scripts,
  the Phase-1 and Phase-2 documents of the Project, and the literature. No
  data file.
- **Not seen by anyone:** a density surface, a count by time window, a
  count by reserve, a position, and the number of cells of the 5 km
  background.
- **Post-seen in principle:** forks p and u. The chat knew the dataset
  shares when it recommended p1 and u2.
- **The choices.** The chat gave one recommended option for each fork. The
  author took it for each fork but two: c2 (the chat recommended c1, one
  radius with no QA radii) and d3 (the chat recommended d2, the counts by
  window with no window surface). c2 and d3 add surfaces to the
  recommended set; they remove nothing from it.

**Outcome of STEP 13.4 (task 13.6, `scripts/08`, run on the project machine
on 2026-10-18):**
- The hand-made case passed (16 of 16 checks). The guard passed: the clean
  layers on disk give the counts of `tbl_15_occ_sets.csv`, and point 8 is
  `no_1km_model`.
- Window: 3,067,467 complete-case cells (the `tbl_10` value).
- Units (point 3): effort 5,512 cells (the 23,901 records of the 5 km
  background); tiger 44 cells (300 records); settlement 4,588 cells (the
  4,597 city and town points; each point is on a complete-case cell).
- Effort window surfaces (point 6): 2006–2010 has 623 units and 2018–2022
  has 3,569 units. Both are above 100, so both surfaces are built.
- Counts by window (2006–2010 / 2011–2017 / 2018–2022):

  | Set | Records | Units |
  |---|---|---|
  | tiger 1 km set | 15 / 12 / 18 | 8 / 11 / 1 cells |
  | tiger 5 km set | 20 / 12 / 268 | 11 / 11 / 26 cells |
  | obscured set | 101 / 329 / 454 | 21 / 54 / 71 cells of 0.2° |
  | background 1 km set | 5,225 / 7,597 / 8,083 | 515 / 1,893 / 2,961 cells |
  | background 5 km set | 5,706 / 8,691 / 9,504 | 623 / 2,304 / 3,569 cells |
  | matched 1 km background | 1,670 / 3,685 / 727 | 62 / 330 / 142 cells |

- Window cells with an edge mass below 0.5: 8,843 at 20 km (2,815 at 10 km;
  15,702 at 30 km).
- The values of each surface (units, maximum, integral, area above 0) are
  in `tbl_15_kde_summary.csv`.
- No rule of this Decision changed after the run.

**QA radii (point 5; task 13.7, `scripts/08` STEP 13.5, 2026-10-18;
descriptive, no rule):** Spearman rank correlation with the 20 km surface,
on the cells where one or both surfaces are above 0
(`tbl_15_kde_radius_compare.csv`):

| Surface | 10 km | 30 km |
|---|---|---|
| effort | 0.788 (1,124,852 cells) | 0.911 (1,697,516 cells) |
| tiger | 0.791 (20,716 cells) | 0.906 (40,537 cells) |
| settlement | 0.800 (2,360,835 cells) | 0.899 (2,799,615 cells) |

The radius stays 20 km (point 5). The QA of the surfaces passed (the grid,
no value below 0, `NA` outside the window, the units, the integrals, the
edge masses, and a direct calculation at 45 sample cells of each 20 km
surface).

**Reason and sources:**
- **Two surfaces side by side (a2).** Proposal question 4 asks how much of
  the pattern is effort and how much is distribution. A description of
  that needs the effort surface and the tiger-record surface on the same
  rules. `maxnet` uses the target-group background points directly
  (Phillips et al. 2009), so the target-group method does not need a
  density surface. In two simulation studies, a filter of the records was
  the most consistent correction (Fourcade et al. 2014; Kramer-Schadt et
  al. 2013), and a correction can over-correct where the effort is low
  (Ranc et al. 2017; Barber et al. 2022). The bias use of the effort
  surface is therefore a candidate for Week 14 only.
- **The 5 km sets (p1).** The disc of a 20 km kernel is about 1,257 km². A
  position error of 5 km or less moves little of the mass of a unit. A
  surface from the 17 cells of the tiger 1 km set shows only those cells.
- **The cell as the unit (u2).** The cell is the unit of Decision 21. The
  repeated records of one study or one observer cannot make a peak alone.
- **City and town (b2).** OpenStreetMap holds 195,203 village points;
  Census 2011 counts 640,932 villages, including uninhabited villages
  (about 30 %). It holds 4,597 city and town points; Census 2011 counts
  7,933 towns, including census towns (about 58 %). A village surface
  would thus show the mapping effort of OpenStreetMap as well as the
  settlements. The comparison is rough: an OpenStreetMap village point and
  a Census village are not the same unit. The Phase-2 plan (§6.2) used
  cities and towns as its settlement layer. Human pressure (`ghm`) and
  road access (`dist_road_m`) are already in the stack.
- **The 15 km and the 20 km.** Both values are correct, for two different
  surfaces. 20 km is the search radius of the Phase-1 tiger-record KDE
  (Phase-1 final report §3.3). 15 km is the radius of the settlement
  density in the Phase-2 plan (§6.2; roads 10 km there). The pending item
  and the Week-13 plan called one of the two "wrong"; that was not
  correct.
- **Quartic, 20 km (c2).** The kernel and the radius of Phase 1 make the
  surfaces comparable with Phase 1. The QA radii show how much the radius
  changes each surface. A sigma from a data rule (c3) can be very small for
  clustered records, and the Phase-1 comparison is then lost.
- **Windows (d3).** The counts show the change in effort with no small
  surface. The two effort window surfaces show where the change is. Phase 1
  called a KDE from about 100 points "marginal"; 100 units is the minimum
  for a window surface.
- **Edge rule (e2).** The Sundarbans and the Terai reserves are on the
  coast or on the Nepal or Bangladesh border. The data has no record
  outside India. With no correction, their effort looks low for that
  reason only. The uniform correction divides by the kernel mass inside
  the window (Diggle 1985); it is the default of `spatstat`. ArcGIS, and so
  Phase 1, has no edge correction.
- **Gi* in Week 14 (f2).** The form of the Stage-3 result depends on the
  Week-14 Decision (no model, or a model at a coarser grain). Week 13 is
  already above its time estimate, and the Phase-1 band is not clear.
- **No tiger surface published (g1).** Sensitive-data policy §3: a
  published occurrence product is aggregated, and a unit with few records
  can narrow a position. A surface from 44 units shows record cells.

**Judgement values:** 20 km (radius, the Phase-1 value), 10 and 30 km (QA
radii, the Phase-1 test values), 100 units (window surface), 0.5 (edge
mass flag), 3 (small count; the default of `warn_small_n()`).

**Rejected:**
- *a1 — the effort surface only; a3 — a2 plus a ratio surface.* See "Two
  surfaces side by side".
- *p2 — the 1 km sets.* 17 tiger cells.
- *u1 — each record counts 1.* One dataset gives 273 of the 300 tiger
  records.
- *b1 — no settlement surface; b3 — all three classes.* b3: the village
  coverage.
- *c1 — 20 km with no QA radii* (the chat's recommendation); *c3 — a
  Gaussian kernel with a sigma from a data rule.*
- *d1 — all years only; d2 — counts by window with no window surface* (the
  chat's recommendation); *d4 — d3 plus tiger window surfaces.*
- *e1 — no edge correction.*
- *f1 — Gi\* in Week 13; f3 — no Gi\*.*
- *g2 — the tiger surface on the 10 km grid in 5 classes; g3 — the tiger
  surface at 1 km.*

**Limitations:**
- The effort surface shows where mammal records are, not where people
  looked: a survey with no record leaves no trace.
- A small number of sources give most background records (iNaturalist
  gives 21,083 of the 39,057 records of the entry state). The cell unit
  makes this smaller; it does not remove it.
- The tiger surface has 44 units, and one dataset gives 273 of the 300
  records. It describes records, not tigers.
- The OpenStreetMap city and town layer holds about 58 % of the Census
  towns, and its coverage by region is not known.
- The edge correction assumes that the rate outside the window is the rate
  inside it. Small islands and thin strips get large factors; the count of
  cells with M below 0.5 shows them.
- 20 km is the Phase-1 value. The QA radii show its effect; they do not
  test it.
- A position of the 5 km sets can be up to 5 km from the true position.
- A change between the two windows mixes a change of effort with the
  growth of the recording platforms.
- The window counts and the window surfaces are not corrected for the
  number of years in a window (5, 7 and 5 years).

**Consequences:**
- `R/00_config.R`: the `KDE_*` settings of this Decision, in a new block.
  `KDE_RADIUS_M` moves into the block; the comment "starting value; test
  10/20/30 km" is removed.
- `scripts/08` STEP 13.4 (task 13.6): the three surfaces at 20 km; the
  same three at 10 and 30 km for the QA; the effort window surfaces that
  reach the minimum; the counts by window. Process choices of task 13.6:
  the tool (a convolution on the template grid, or `spatstat`), the file
  names (`kde_<what>_1km_7755.tif`), where the QA surfaces are kept, the
  slug of the window table, and any new package.
- QA (task 13.7) adds: a hand-made case for the kernel and the edge rule
  (a known unit, a known mass) before the real run; each surface on the
  template grid (`compareGeom`); no value below 0; `NA` outside the
  complete-case cells; the unit count of each surface equals the cell
  count of its set; the count of cells with M below 0.5; the QA-radius
  numbers of point 5; no tiger surface under `outputs/`; no position in a
  table or in the console text.
- `docs/project-plan.md`: task 13.5 done; dated notes on tasks 13.6 to
  13.8.
- The Week-14 model Decision also decides: the bias use of the effort
  surface, the covariate use of the settlement surface, and Gi* (pending
  item).

This closes the **[Week 8–9 → Week 13] Settlement layer for the KDE**
pending item.

### Decision 23 — Model at a coarser grain: model, grain and input set, model cells, minimum, background, target group, background minimum, Facebook check, Gi*
**Date:** 2026-10-25 (fixed **before** any count of presence or background
cells at a coarser grain and before any model — see "What was seen before
this Decision")
**Choice:** Settings in `R/00_config.R` (`SDM_*`). The Week-14 script
(`scripts/09_<verb_object>.R`, named in task 14.2) applies them. Fork codes
as raised on 2026-10-18 and chosen on 2026-10-25: a2, b3, v1, c1, r2, s1,
m1, e1, f2. *(Decisions 21 and 22 use some of the same letters. Write the
Decision with the code, for example "Decision 23 r2".)*

1. **Model (a2).** Stage 3 fits a `maxnet` suitability model at a coarser
   grain. There is no 1 km model (Decision 21 point 8, `no_1km_model`).
   This is branch B of the Week-14 plan. A model is fitted only if the
   counts of task 14.4 reach the limits of points 4 and 6.
2. **Grain and input set (b3).**
   - **Presences:** the obscured set of Decision 21 point 4 — 884
     iNaturalist records in 104 cells of 0.2°, before point 3. The tiger
     1 km set and the 5 km set are not model inputs.
   - **Grain:** the cells of the iNaturalist obscuring grid: 0.2° of
     latitude by 0.2° of longitude, with edges at multiples of 0.2°, in
     EPSG:4326 (`SDM_GRAIN_DEG` = `OCC_OBSCURED_CELL_DEG`;
     `SDM_GRAIN_CRS`). The cell of a record is its coordinates rounded down
     to a multiple of 0.2° (the rule of Decision 21 point 4).
   - **Not an aggregate of the 1 km template.** A 0.2° cell is a polygon. A
     covariate value of a cell is a summary of the 1 km cells of
     `cov_stack_1km_7755.tif` with their centre inside the polygon. Decision
     24 fixes the summary of each band.
   - In India a 0.2° cell is 396–488 km²: 22.1 km north–south by 22.0 km
     east–west at 8° N, and 22.2 km by 17.8 km at 37° N (computed for this
     Decision on the WGS 84 ellipsoid). That is about 400 to 490 one-km
     cells.
   - **Unit:** a model cell (point 3) with one or more records of the set
     counts 1, as Decision 21 point 5. The number of records in a cell is
     not a weight.
   - The model sets of Decision 21 point 9 (`main`, `uncert5km`, `matched`)
     are not run. Decision 24 fixes the sensitivity runs at this grain.
3. **Model cells (v1).** A 0.2° cell is a model cell if the complete-case
   1 km cells with their centre inside its polygon cover 50 % or more of
   the polygon area (`SDM_CELL_MIN_COVER` = 0.5). The share is (the number
   of those cells × 1 km²) ÷ (the area of the polygon), both in EPSG:7755
   units.
   - Only a model cell can be a presence cell, a background cell or a
     prediction cell.
   - The script counts the presence records and the presence cells that
     this rule removes.
4. **Minimum number of presence cells (c1).** The test value is the number
   of presence cells after point 3. The limits are those of Decision 21
   point 8. No new value is set.

   | Presence cells | Outcome |
   |---|---|
   | below 25 (`SDM_MIN_CELLS`) | **No model** (`no_model_presence`). Stage 3 gives the effort result (branch A). There is no further Decision about a model, and no other grain is tried |
   | 25 to 79 | **A reduced model** (`reduced_model`). The feature classes are linear and quadratic at most (`SDM_REDUCED_MAX_CLASSES` = `lq`). Each output of the model says that the sample is small |
   | 80 or more (`SDM_MIN_CELLS_FULL`) | **The planned model** (`planned_model`). Decision 24 fixes the settings; it can be more strict than the `maxnet` default, not less |

   - Task 14.4 compares the count with the limits and states the outcome.
     The outcome is locked in `R/00_config.R` (as `OCC_POINT8_OUTCOME`) and
     does not change after that.
5. **Background (r2, s1).** The clean records of the iNaturalist dataset
   (`SDM_BG_DATASET_KEY` = `OCC_INAT_DATASET_KEY`), all Mammalia except the
   tiger. Two parts:
   - **(a) The obscured background:** the background records that pass
     steps 1 to 5 of Decision 21 and the obscured rule of its point 4
     (iNaturalist; uncertainty of 25,000 m or more), each in its 0.2° cell.
     Week 13 counted 7,029 records in 825 cells (before point 3;
     `tbl_15_occ_sets.csv`).
   - **(b) The iNaturalist records of the 5 km background:** the records of
     the clean background with `uncert_set` `1km` or `5km`
     (`SDM_BG_UNCERT_SETS`), each in the 0.2° cell of its own coordinates.
     These coordinates are not obscured. Not counted. *(2026-10-25, task
     14.2: 9,777 records — the 7,238 iNaturalist records of the 1 km
     background and 2,539 with an uncertainty above 1 km and up to 5 km.
     These are counts of records; task 14.4 counts the cells.)*
   - **Unit:** a model cell with one or more background records of part (a)
     or (b) counts 1.
   - **Scope (s1):** all Mammalia (Decision 5; `SDM_BG_SCOPE`). No taxon is
     removed. The target group does not change, so the Decision-22 effort
     surfaces are not built again (Decision 22 point 1).
   - The background holds no record of another dataset.
   - **A new output.** Part (a) is not on disk: Decision 21 point 4 counts
     the obscured background and does not keep it. Task 14.2 decides where
     it is made (`scripts/08` STEP 13.3 again with `RUN_CLEANING = TRUE`, or
     a new STEP of `scripts/09`). Part (b) needs `datasetKey`: the clean
     background layer has it (`scripts/08` STEP 13.3 writes it), and the
     guard of task 14.2 checks it on disk.
   - By default, `maxnet` adds each presence that is not in the background
     to the background (`addsamplestobackground = T`). Decision 24 says
     whether the default applies.
6. **Minimum size of the background (m1).** The number of background cells
   (point 5, after point 3, before a presence cell is added) must be 10
   times the presence cells of point 4 or more (`SDM_BG_MIN_RATIO` = 10).
   - Below it: **no model** (`no_model_background`), as in point 4: Stage 3
     gives the effort result, with no further Decision about a model and no
     other background.
   - Point 4 is tested first. The four outcomes are `SDM_OUTCOME_VALUES`.
     Task 14.4 states the outcome of points 4 and 6 together.
7. **The Facebook dataset (e1).** With b3, the dataset "Bengal Tiger
   (Panthera tigris) Sighting based on Photographs from Facebook in India"
   gives no record to the model: the obscured set is from iNaturalist only
   (Decision 21 point 4), and so is the background of point 5. e1 is
   therefore **a check, not a run**: the QA counts the records of this
   dataset (`SDM_CHECK_ABSENT_DATASETS`) in the presence set and in the
   background of the model, and each count must be 0. *(2026-10-25, task
   14.6: 0 records in the presence set and 0 in the background;
   `tbl_16_sdm_qa.csv`.)*
8. **Gi\* and the ratio (f2).**
   - **A Gi\* of the effort** is built (proposal question 4).
   - **A Gi\* of the tiger records in the Phase-1 form** is built for a
     comparison with Phase 1. The Phase-1 Gi* used the tiger records
     (1,411 points, 2006–2022), a fixed distance band of 50 km (the peak of
     its Incremental Spatial Autocorrelation was at 25 km) and a false
     discovery rate (Phase-1 final report §3.3). The Ranthambore cold spot
     came from that Gi*.
   - **The tiger Gi\* is never published and never committed**, as the
     tiger surface (Decision 22 point 9; `SDM_GISTAR_PUBLISH_TIGER` =
     `FALSE`). It stays under `data/` (gitignored).
   - **Settings later.** A numbered Decision in Week 15 or 16, before any
     Gi* is computed, fixes: the input set of the tiger Gi* (the 5 km set,
     the obscured set or both), the grid, the value of a cell, the
     neighbours and the distance band (a new value), the correction for
     many tests, and what the docs can state from the tiger Gi* (for
     example, whether the Phase-1 cold spot at Ranthambore is found again).
     Task 14.7 puts that Decision in the plan.
     *(2026-11-07, Decision 26 x1: the tiger Gi\* is compared with the
     effort Gi\* of this project only. There is no Phase-1 form and no
     comparison with Phase 1. Decision 26 fixes the settings. The text of
     this point does not change.)*
   - **No ratio** of the tiger and the effort surfaces (`SDM_RATIO` =
     `FALSE`). The model is the bias-corrected product. If task 14.4 gives
     a no-model outcome, the Gi* Decision also decides the ratio and the
     other parts of the effort result (the branch-A list of task 14.3).
9. **Sensitivity and publication.**
   - The obscured set and each layer made from it (the presence cells) are
     tier T1. They stay under `data/` (gitignored).
   - A `tbl_16_*` table holds counts and statistics only: no 0.2° cell, no
     corner coordinate and no other position.
   - The console text that goes to a chat holds counts and names only.
   - The published form of a suitability surface at 0.2° is decided with
     the prediction (Week 15). It must not mark the presence cells.
   - The QA check "no file with 'tiger' in its name under `outputs/`" (task
     13.7) and the file name of a model are a process choice of task 14.2
     or 14.3.

**What was seen before this Decision (pre-registration, stated plainly):**
- **In the documents (the author and the chat):** each count of the
  `tbl_15` tables (the entry state of the Week-14 plan). Among them: the
  obscured set, 884 records in 104 cells of 0.2°; the obscured background,
  7,029 records in 825 cells; the tiger 5 km set, 300 records in 44 cells of
  1 km, 273 of them from the Facebook dataset; the background by order and
  family; the counts by window; the counts per reserve; the Phase-1 Gi*
  settings.
- **By the author:** the Week-13 console. The author stated on 2026-10-25
  that the statement of 2026-10-17 is still true: values from that console
  that are not in the documents are not remembered. The author has not
  looked at a density surface or a point layer on a map.
- **By the chat that drafted this Decision:** the documents, the scripts,
  five committed `tbl_15` tables (`occ_sets`, `occ_window_counts`,
  `occ_by_reserve`, `background_taxa`, `kde_summary`),
  `data/data_manifest.csv`, the Phase-1 and Phase-2 documents of the
  claude.ai Project, the literature, and the iNaturalist source code. No
  data file and no map. *(It also read the Phase-1 spreadsheet
  `data_inventory_v2.xlsx` once, on 2026-10-18, before the author stated
  that the file is not a part of this project. No value of it is used.)*
- **Not computed by anyone:** a count of presence or background cells after
  point 3; the number of model cells; the number of cells of part (b) of
  the background; the taxa of the obscured background; a model, a Gi* or a
  ratio.
- **Post-seen in principle:** points 4 and 6. The upper limit of 104
  presence cells and the 825 cells of part (a) were known. The limits of
  point 4 were fixed on 2026-10-11, before any count. The chat wrote the
  value 10 of point 6 when it knew that 825 ÷ 104 = 7.9 for part (a) alone;
  part (b) is not counted.
- **The choices.** The chat gave one recommended option for each fork. The
  author took it for each fork but f: the chat recommended f1 (a Gi* of the
  effort only) and the author chose f2, which adds a tiger Gi* that is not
  published. For fork e, the chat said that with b3 there is nothing to
  choose; the author chose e1, which point 7 records as a check.

**Outcome of points 4 and 6 (task 14.4, `scripts/09` STEP 14.1, run on the
project machine on 2026-10-25):**
- The hand-made case passed (19 of 19 checks), and the guards passed (35
  of 35).
- **Grid (points 2 and 3):** 7,450 cells of 0.2° hold one or more
  complete-case 1 km centres. **6,969 are model cells** (cover share of
  50 % or more). They hold 3,025,000 of the 3,067,467 complete-case 1 km
  cells; the other 42,467 are in the 481 cells below the rule. A guard
  checks the count of each cell against the 1 km cell-id raster.
- **Presences (point 4):** 884 records in 104 cells. The 50 % rule removes
  no presence cell. **104 presence cells**, which is 80 or more
  (`SDM_MIN_CELLS_FULL`).
- **Background (point 6):** part (a), 7,029 records in 825 cells, 800 of
  them model cells; part (b), 9,777 records in 1,239 cells, 1,200 of them
  model cells. Together: **1,486 background cells**. The minimum is 10 ×
  104 = 1,040; the ratio is 14.3. The background cells are 21 % of the
  model cells. 86 of the 104 presence cells hold a background record; 18 do
  not.
- **Outcome: `planned_model`.** Decision 24 fixes the settings of the
  planned model; it can be more strict than the `maxnet` default, not less
  (point 4). With 104 presences, the default feature classes of
  `maxnet.formula()` are `lqph` (product features from 80; Decision 21,
  "Reason and sources").
- The outcome is locked in `R/00_config.R` (`SDM_GRAIN_OUTCOME` =
  `"planned_model"`, process choice l1). It does not change after this run.
- **Stated plainly:** part (a) alone (r1, rejected) has 800 background cells
  on model cells, which is below the minimum of 1,040. With r1, the outcome
  would have been `no_model_background`.
- Outputs: `data/processed/sdm_grid_cell02_7755.gpkg` and
  `sdm_cellid_1km_7755.tif` (gitignored; no presence or background flag);
  `outputs/tables/tbl_16_sdm_counts.csv` (21 rows; counts only). STEP 14.1
  took 0.1 minutes.
- No covariate summary and no model yet: Decision 24 comes first (process
  choice o2).

**Reason and sources:**
- **The obscured set at its own grain (a2, b3).**
  - At the 0.2° grain an obscured record has no position error. In the
    iNaturalist source code (`app/models/observation.rb`, branch `main`,
    commit `0e15a4a`, read 2026-10-18), the cell centre is the coordinate
    minus (the coordinate modulo 0.2) plus 0.1, and the public point is the
    centre plus a random offset of up to 0.1° on each axis. So the public
    point is in the same fixed cell as the true point. The help page of
    iNaturalist says that the rectangle includes the true location. This
    confirms the cell rule of Decision 21 point 4.
  - Gábor et al. (2022) found that a coarser grain does not make up for a
    position error. At the cell of the iNaturalist grid there is no error
    to make up for. A grain 10 times coarser did not severely affect the
    predictions of 50 species and 10 methods (Guisan et al. 2007).
  - The 5 km set is in effect one dataset: the Facebook dataset gives 273 of
    its 300 records, and 27 records stay without it. Its position error of
    up to 5 km stays at each grain (Gábor et al. 2022). Its records are
    grouped (300 records in 44 cells; records in 10 reserve polygons).
  - 104 cells, before point 3, is above the two limits of Decision 21
    point 8.
  - The years of the obscured set are more even: 454 of its 884 records
    (51 %) are from 2018–2022, against 268 of 300 (89 %) for the 5 km set.
- **Model cells (v1).** A cell that is mostly outside the complete-case
  window gets a covariate summary from a small part of its area. On a
  border cell, the true point of an obscured record can be outside India:
  step 0 tested the public point. The 50 % rule makes this smaller.
- **The limits of Decision 21 (c1).** No new value after the counts were
  seen. "No other grain" stops a search through grains until one passes.
- **One platform for the background (r2).**
  - A target-group background has the bias of the presences when its
    species are "observed by similar methods" (Phillips et al. 2009). Here
    the presences and the background are photographs uploaded to one
    platform.
  - iNaturalist obscures a taxon with an IUCN status of Near Threatened or
    worse (forum posts; see Decision 21), and an observer can obscure a
    record. Part (a) alone is therefore mostly threatened mammals, which
    probably share much of the range of the tiger (not verified). The
    target group must be "jointly abundant over the broadest environmental
    sub-area" (Botella et al. 2020); a correction can over-correct (Ranc et
    al. 2017; Barber et al. 2022).
  - Part (b) adds the common species of the same visits and the records
    outside the reserves.
  - A record of part (b) that is less than 5 km from a cell edge can be in
    the next cell. With the cell unit, the effect on the background is
    probably small (not measured).
- **All Mammalia (s1).** The iNaturalist filter removes the survey datasets
  of other methods (bat, trap and dolphin surveys are separate GBIF
  datasets). Most of the kept rodent records are squirrels: 5,377 of the
  6,361 rodent records of the 5 km background (84.5 %;
  `tbl_15_background_taxa.csv`), which are active by day and which
  visitors photograph. The pending item said that rodents are not observed
  by the methods that record tigers; for squirrels that is not correct. The
  taxa of the iNaturalist records are not counted. A smaller target group
  would need the effort surfaces built again (Decision 22 point 1).
- **10 times the presence cells (m1).** No published minimum was found for
  a target-group background. With 10 times the presence cells, the
  background — the sample of the conditions in the study area — is much
  larger than the presence set. The rule does not depend on the grain.
  `maxnet` 0.1.4 adds each presence to the background by default.
- **e1 as a check.** The check confirms that one dataset that dominates the
  tiger records is not in the model.
- **Two Gi\* (f2).** Proposal §5 names KDE and Gi* for the effort thread.
  The Phase-1 Gi* used the tiger records, so a tiger Gi* gives the
  comparison with that result. A Gi* from few units shows record areas, so
  it is not published (sensitive-data policy §3; Decision 22 point 9). A
  ratio is near to a simple bias-corrected model (Decision 22 point 1), and
  in branch B the model is that product.

**Judgement values:** 50 % (model cell), 10 (background ratio). From
Decision 21: 25 and 80 (presence cells), `lq` (reduced model), 25,000 m
(obscured). Fixed by the source, not judgement values: the cell size of
0.2° and the edges of the grid.

**Rejected:**
- *a1 — no model* (valid, and cheaper; see "Reason and sources").
- *b1 — the 5 km set on the 10 km grid; b2 — the 5 km set on a 5 km grid;
  b4 — two models (b3 and b1).* Not offered: one model with the two sets
  (two observer groups, and the Facebook dataset gives no background
  record).
- *v2 — a cell with one or more complete-case 1 km cells.*
- *c2 — new limits for a coarse grain; c3 — one limit of 25 and `lq` at
  each count.*
- *r1 — the obscured background only; r3 — the background of all
  datasets.*
- *s2 — all Mammalia except the taxa that other methods record (bats,
  whales and dolphins, shrews and moles, hedgehogs, small ground rodents:
  1,248 of the 23,901 records of the 5 km background); s3 — the
  large-bodied guild (Carnivora, Artiodactyla, Perissodactyla, Proboscidea:
  11,177 of 23,901).*
- *m2 — 10 % of the model cells of the grid; m3 — no minimum.*
- *e2 — no check.*
- *f1 — a Gi\* of the effort only* (the chat's recommendation); *f3 — no
  Gi\* and no ratio.*

**Limitations:**
- The grain is about 20 km. The result is a relative suitability at that
  grain. It is not habitat at the scale of a reserve and not an occupancy
  (Decision 1).
- The cells are not equal in area: a cell at 8° N is about 23 % larger than
  a cell at 37° N.
- The presences are iNaturalist photographs. Most are probably from the
  tourist zones of reserves (not verified). A comparison of suitability
  with the reserves is then partly circular; Decision 24 fixes a check that
  is not.
- Steps 7 to 9 of Decision 21 (centroid, zoo, footprint) are not applied to
  the obscured set (its point 4). A record at a zoo, or of a captive animal
  marked as wild, can give a presence cell. A research-grade iNaturalist
  record must be of a wild animal (as far as known; not checked record by
  record).
- The obscured set is found by inference (Decision 21): an iNaturalist
  record with a large uncertainty for another reason is in a cell that may
  not hold its true point.
- The obscuring code was read in its current version. The code of earlier
  years was not checked.
- On a border cell the true point can be outside India. Point 3 makes this
  smaller; it does not remove it.
- The background mixes two kinds of records: part (a), with a sure cell, and
  part (b), with a cell that is sure to about 5 km. The iNaturalist records
  with an uncertainty above 5 km and below 25 km are in no part.
  *(2026-10-25, task 14.2: the entry state has 1,535 such iNaturalist
  records, and 2,299 with no uncertainty value.)*
- The target-group method assumes that the effort for all mammals on
  iNaturalist is the effort for tigers. A visitor who looks for a tiger
  does not look for a squirrel in the same way.
- The covariates are from 2021 and 2022; the records are from 2006 to 2022.
- s1 keeps the taxa that other methods record. With the iNaturalist filter,
  the effect is probably small (not counted).
- The numbers in "Judgement values" are judgement values.

**Consequences:**
- `R/00_config.R`: a new block "Stage 3: model at a coarser grain (Decision
  23)" with the `SDM_*` settings. No other value changes.
- Task 14.2 (process choices): where the obscured background is made (a
  new output); a guard for `datasetKey` in the clean background layer; how
  the 0.2° cell polygons are made (in EPSG:4326, with densified edges,
  projected to EPSG:7755); the name of the outcome lock; the model file
  name against the QA check of task 13.7.
- Task 14.3 (Decision 24, branch B): the covariates and their summary to
  the 0.2° cells (with the pending item "Terrain variables"); the feature
  classes and the regularisation; whether a bias input is added to the
  background of point 5 (pending points 4 and 5); whether `maxnet` adds
  the presences to the background; the evaluation, with a check that is
  not circular; the sensitivity runs (pending point 2); the model file and
  what it holds.
- Task 14.4 (STEP 14.1): the 0.2° cells, the model cells (point 3), the
  presence cells and the background cells, and the outcome of points 4 and
  6, locked in the config. This is a stop point, as task 13.3.
- QA (task 14.6) adds: a hand-made case for the cell of a coordinate (a
  known coordinate gives a known cell, also on an edge) and for the cover
  share (a known polygon) before the real run; each presence record has the
  iNaturalist key and an uncertainty of 25,000 m or more; each background
  record has the iNaturalist key; the check of point 7 (0 records of the
  Facebook dataset); no 0.2° cell and no position in a `tbl_16` table; no
  file from the tiger records under `outputs/`, except a model file that
  Decision 24 allows.
- If task 14.4 gives a no-model outcome: Decision 24 (if recorded) gets a
  dated note "not used"; the effort result goes to the Gi* Decision of
  point 8.
- `proposal.md` §8: an entry. §5.4 is written again; §5.5 gets a dated note.
- `docs/project-plan.md`: task 14.1 done; the branch-A parts of tasks 14.3
  to 14.5 are not used (dated note); notes on tasks 14.2 to 14.6 and on the
  rows of Weeks 15 and 16.

This closes the **[Week 13–14 → Week 14] Target-group scope** pending item
(s1). The item **[Week 14] Model Decisions that Decision 21 names** gets a
dated note: points (1), (3) and (7) are closed; points (2), (4) and (5) go
to Decision 24; the settings of point (6) go to the Gi* Decision.

### Decision 24 — Model settings: covariates, water and elevation, collinearity, features and regularisation, bias input, background, evaluation, gate, reserve check, sensitivity runs, model file
**Date:** 2026-10-25 (fixed after the count of task 14.4 and **before** any
covariate summary at 0.2°, any correlation, any model and any prediction —
see "What was seen before this Decision")
**Choice:** Settings in `R/00_config.R` (`SDM_*`, a second block after the
Decision-23 block). `scripts/09` STEP 14.2 (task 14.5) and STEP 14.3 (task
14.6) apply them; the reserve check and the gate are applied in Week 15.
Fork codes as raised and chosen on 2026-10-25: c1, z1, k1, f3, b1 (with b2
as a sensitivity run), a1, v1, g2, r3, s3, m1. *(Earlier Decisions use some
of the same letters. Write the Decision with the code, for example
"Decision 24 f3".)*

1. **Covariates (c1).** Each covariate of a model cell (Decision 23 point
   3) is a summary over the complete-case 1 km cells of that cell
   (`sdm_cellid_1km_7755.tif`). Nine candidates (`SDM_COVARIATES`):

   | Covariate | Summary of the 1 km cells |
   |---|---|
   | `ghm_mean` | mean of `ghm` |
   | `elev_mean` | mean of `elev` (point 2) |
   | `slope_mean` | mean of `slope` (point 2) |
   | `tri_mean` | mean of `tri` (point 2) |
   | `droad_km_mean` | mean of `dist_road_m`, in km |
   | `lc_forest` | share of the cells of land-cover classes 10 and 95 (tree cover, mangroves) |
   | `lc_open` | share of classes 20, 30 and 90 (shrubland, grassland, herbaceous wetland) |
   | `lc_crop` | share of class 40 (cropland) |
   | `lc_built` | share of class 50 (built-up) |

   - A share is the number of cells of the group ÷ the number of
     complete-case cells of the model cell (`SDM_LC_GROUPS`).
   - Classes 60, 70, 80 and 100 (bare, snow and ice, water, moss and
     lichen) are the rest of a cell, not a covariate, so the four shares do
     not add up to 1.
   - *(The fork text of 2026-10-25 said "eight covariates": it counted
     slope and TRI as one, because point 3 is expected to keep one of
     them. There are nine candidates.)*
   - No other covariate is used. Point 3 can remove candidates; it adds
     none.
2. **Water and negative elevation (z1).**
   - The terrain means (`elev_mean`, `slope_mean`, `tri_mean`) do not use
     the 1 km cells of land-cover class 80 (permanent water;
     `SDM_WATER_CLASS`).
   - On the cells that they use, an elevation below 0 m becomes 0 m
     (`SDM_ELEV_MIN_M`).
   - A model cell with no complete-case cell other than water gets the
     means of its water cells, with an elevation below 0 m set to 0 m.
   - The QA counts the 1 km cells that each part of the rule changes, and
     the model cells of the last case.
3. **Collinearity (k1).** Pearson r between the candidates on all 6,969
   model cells (no presence or background information). The candidates
   are taken in a fixed order (`SDM_COV_PRIORITY`): `ghm_mean`,
   `lc_forest`, `elev_mean`, `slope_mean`, `tri_mean`, `lc_crop`,
   `lc_open`, `droad_km_mean`, `lc_built`. A candidate is kept if its |r|
   with each candidate already kept is 0.7 or less (`SDM_COR_MAX`);
   otherwise it is removed. The correlation table is written (statistics
   only).
4. **Feature classes and regularisation (f3).** Twelve models: feature
   classes `lq`, `lqh`, `lqph` (`SDM_FC_GRID`) × regularisation
   multiplier 1, 2, 3, 4 (`SDM_REGMULT_GRID`), each fitted on all presence
   and background cells with the covariates of point 3.
   - **AICc** (Warren & Seifert 2011; the ENMeval method): the raw output
     (`predict()` type `exponential`, with clamping) over the 6,969 model
     cells is scaled to a sum of 1; LL = the sum of the logs of the scaled
     values at the 104 presence cells; K = the number of non-zero
     coefficients (`betas`); n = 104; AICc = 2K − 2LL + 2K(K + 1) / (n −
     K − 1). A model with K ≥ n − 1 gets no AICc.
   - **Selection:** the models with an AICc within 2 of the lowest
     (`SDM_AICC_DELTA`); of these, the one with the fewest coefficients;
     if two have the same K, the one with the lower AICc.
   - If no model of the grid gets an AICc, the script stops and the author
     decides.
   - The AICc table is written (statistics only). The selected feature
     classes and multiplier are the settings of the main model and of each
     run of points 7 and 10.
5. **Bias input (b1; b2 is a sensitivity run).** The main model has no bias
   covariate: the background is the target-group background of Decision 23
   r2 (`SDM_BIAS_MAIN` = `"none"`). The effort surface of Decision 22 is
   not a model input. The city/town surface of Decision 22 is used only in
   the sensitivity run of point 10.
6. **Presence cells in the background (a1).** `maxnet` with
   `addsamplestobackground = TRUE` (`SDM_ADD_SAMPLES`): the 18 presence
   cells with no background record are added to the background. A presence
   record is also a record of the observer group, so a presence cell is a
   sampled cell.
7. **Evaluation (v1).** Spatial blocks (Roberts et al. 2017; Valavi et al.
   2019):
   - **Blocks:** 2° × 2° (`SDM_CV_BLOCK_DEG`; 10 × 10 cells of 0.2°, about
     220 km), with edges at multiples of 2° of longitude and latitude. The
     block of a model cell is (floor(`ix` / 10), floor(`iy` / 10)).
   - **Folds:** 5 (`SDM_CV_K`). The blocks that hold one or more presence
     or background cells are sorted by their number of presence cells
     (most first), then by their number of background cells (most first),
     then by block id. They are given to the folds in the order 1, 2, 3,
     4, 5, 5, 4, 3, 2, 1, 1, 2, … No random seed.
   - For each fold: the model of point 4 is fitted on the presence and
     background cells of the other four folds (point 6 applies) and
     predicts all 6,969 model cells.
   - **Output for the evaluation:** cloglog, with clamping
     (`SDM_EVAL_TYPE`; the `predict.maxnet()` default clamps).
   - **Metrics of each test fold:**
     - the continuous Boyce index (Hirzel et al. 2006): the
       predicted-to-expected ratio in a moving window of 1/10 of the
       prediction range (`SDM_BOYCE_WINDOW`), at 100 points
       (`SDM_BOYCE_RES`); "predicted" = the test presence cells,
       "expected" = all 6,969 model cells; the index is the Spearman
       correlation of the ratio and the window centre;
     - the test AUC: the test presence cells against the test background
       cells;
     - OR10: the share of the test presence cells below the 10th
       percentile of the predictions at the training presence cells
       (`SDM_OR_QUANTILE`);
     - AUCdiff: the training AUC of the fold model − its test AUC.
   - **Reported:** each metric for each fold, with the number of test
     presence cells; the mean and the SD over the folds; and the training
     AUC of the main model.
8. **The gate (g2).** If the mean test Boyce index over the folds is 0 or
   below (`SDM_BOYCE_GATE`), the result is not published as a suitability
   map. The docs then say that the model is no better than a random model,
   and Stage 3 gives the effort result. The gate is applied in Week 15,
   before any figure. Above 0, the metrics are published with the map.
9. **The reserve check (r3), run in Week 15.** The prediction of the main
   model (cloglog, with clamping). A **reserve value** is the mean of the
   predictions over the complete-case 1 km cells inside the reserve polygon
   (`boundary_reserves_all_7755.gpkg`; an edge counts), each 1 km cell with
   the value of its 0.2° cell. A cell in two overlapping polygons counts in
   each (as process choice o1 of task 13.8).
   - **r1 — census density:** the Spearman ρ between the reserve value and
     the 2022 census density (`density_2022`, Decision 8) over the
     reserves with a polygon and a value. Reported: ρ, n and the two-sided
     p-value. The reading: "agrees" if ρ > 0 and p < 0.05
     (`SDM_RESERVE_P`); otherwise "no agreement shown".
   - **r2 — reserves with no presence cell:** a reserve has a presence cell
     if one or more of its complete-case 1 km cells is in a presence cell.
     For the reserves with none, the share whose value is above the median
     prediction of the 6,969 model cells. Reported: counts and the share
     only. **No reserve name is linked to a presence or no-presence
     state** (Decision 22 point 9).
10. **Sensitivity runs (s3).** Two runs, each with the selected feature
    classes and multiplier of point 4:
    - **`bias_settlement` (b2):** the main data plus `settl_mean`, the mean
      of `kde_settlement_citytown_1km_7755.tif` over the complete-case 1 km
      cells of the cell, as a bias covariate (Warton et al. 2013). Point 3
      does not apply to it. At prediction, `settl_mean` is fixed at its
      median over the 6,969 model cells (`SDM_SENS_BIAS_FIX`).
    - **`window_2018_2022`:** the presence cells of the obscured records of
      2018–2022 (`SDM_SENS_WINDOW` = `CURRENT_WINDOW`) and the background
      cells of the background records (both parts) of 2018–2022, on the same
      model cells. The limits of Decision 23 points 4 and 6 apply to this
      run: below 25 presence cells, or below a background of 10 times its
      presence cells, the run is not made and the docs say so; from 25 to 79
      presence cells, the feature classes are `lq` at most.
    - **Comparison with the main model** (cloglog over the 6,969 model
      cells): the Spearman ρ, and the share of the main model's top 20 % of
      cells (`SDM_SENS_TOP_SHARE`) that are also in the top 20 % of the run.
      "Robust" if ρ ≥ 0.9 and the share ≥ 2/3 (`SDM_SENS_RHO_MIN`,
      `SDM_SENS_OVERLAP_MIN`; the values of Decisions 18 to 20); otherwise
      "sensitive".
    - The sensitivity sets of Decision 21 point 9 are not run (Decision 23
      point 2).
11. **Model file (m1).** `save_model(..., species = "tiger", model =
    "sdm_maxnet_cell02", dir = DIR_PROCESSED)` →
    `data/processed/tiger_sdm_maxnet_cell02_<date>.rds` (gitignored;
    `SDM_MODEL_DIR`). It holds the main model and a list of the settings
    (the covariates kept, the feature classes, the multiplier, the AICc
    table). The QA checks that no part of the saved object (at any depth)
    is a vector or a matrix with the length or the number of rows of the
    data rows (presence and background cells). The check "no file with
    'tiger' in its name under `outputs/`" stays as it is.

**What was seen before this Decision (pre-registration, stated plainly):**
- **In the documents (the author and the chat):** each count of
  `tbl_16_sdm_counts.csv` (104 presence cells; 1,486 background cells; 6,969
  model cells; 18 presence cells with no background record); the values of
  `tbl_10_covariate_stack_qa.csv` (for example the elevation range −434.168
  to 7,843.875 m and the slope maximum 42.334°); each count of the `tbl_15`
  tables, among them the obscured set of 2018–2022 (454 records in 71 cells
  of 0.2°, before the model-cell rule).
- **By the author:** the consoles of Weeks 13 and 14. The author stated on
  2026-10-25 that the two statements of Decision 23 still apply: no density
  surface or point layer was looked at on a map, and values from a console
  that are not in the documents are not remembered.
- **By the chat that drafted this Decision:** the documents, the scripts,
  the committed count tables, the `maxnet` source code and the literature.
  No data file and no map.
- **Not computed by anyone:** a covariate summary at 0.2°, a correlation of
  the covariates, a model, a prediction, a block or fold count.
- **Post-seen in principle:** fork f (the chat knew n = 104 when it wrote the
  grid and the rule K ≥ n − 1) and fork s (the 71 cells of the obscured set
  of 2018–2022 were known).
- **The choices.** The chat gave one recommended option for each fork. The
  author took it for each fork.

**Result of the run (task 14.5, `scripts/09` STEP 14.2, run on the
project machine on 2026-10-25; facts, not a reading):**
- The hand-made case of STEP 14.2 passed (23 of 23 checks). `maxnet` 0.1.4
  and `glmnet` 5.0 (in `renv.lock` after the run). STEP 14.2 took 0.2
  minutes.
- **Covariates (points 1 and 2):** one row for each of the 6,969 model
  cells (`data/processed/sdm_covariates_cell02.csv`). The water rule took
  46,183 water 1 km cells out of the terrain means; 551 1 km cells got the
  elevation floor of 0 m; 1 model cell has water cells only, and its
  terrain means use them.
- **Collinearity (point 3):** 7 of the 36 pairs have |r| > 0.7. **Kept (6):**
  `ghm_mean`, `lc_forest`, `elev_mean`, `lc_open`, `droad_km_mean`,
  `lc_built`. **Removed (3):** `slope_mean` (r = −0.710 with `ghm_mean`;
  0.847 with `elev_mean`), `tri_mean` (−0.715; 0.841), `lc_crop` (0.842
  with `ghm_mean`; −0.724 with `lc_forest`).
  - **Stated plainly:** the note of point 1 expected that point 3 keeps one
    of slope and TRI. It kept neither: each has |r| > 0.7 with `elev_mean`,
    which comes before them in the order. The terrain is in the model as
    `elev_mean` only.
- **AICc (point 4):** each of the 12 models got an AICc (K from 8 to 31; n
  = 104). **Selected: `lq`, multiplier 1** (K = 10, AICc 1,724.30). No
  other model is within 2: the next are `lq` with multiplier 2 (ΔAICc
  9.42) and `lqph` with multiplier 4 (9.55). The `maxnet` default (`lqph`,
  multiplier 1) has ΔAICc 48.63. The selected multiplier is the lowest
  value of the grid.
- **Main model (points 5 and 6):** the selected model of the grid, on the
  104 presence cells and the 1,486 background cells; training AUC 0.806.
- **Block cross-validation (point 7):** 98 blocks of 2° hold a presence or
  a background cell; 19 or 20 blocks per fold. Test presence cells: 26, 23,
  22, 17 and 16 (104 in total). Values rounded to 3 decimals (the full
  values are in `tbl_16_sdm_cv.csv`):

  | Metric | Fold 1 | Fold 2 | Fold 3 | Fold 4 | Fold 5 | Mean | SD |
  |---|---|---|---|---|---|---|---|
  | Boyce index | 0.796 | 0.779 | 0.362 | 0.702 | 0.703 | 0.668 | 0.177 |
  | Test AUC | 0.837 | 0.798 | 0.655 | 0.681 | 0.775 | 0.749 | 0.078 |
  | OR10 | 0.077 | 0.217 | 0.227 | 0.176 | 0.125 | 0.165 | 0.064 |
  | Training AUC | 0.786 | 0.804 | 0.832 | 0.813 | 0.811 | 0.809 | 0.017 |
  | AUCdiff | −0.052 | 0.006 | 0.177 | 0.132 | 0.036 | 0.060 | 0.093 |

- **The value for the gate (point 8):** the mean test Boyce index is
  0.668, above 0 (`SDM_BOYCE_GATE`). The gate is applied in Week 15, before
  any figure (point 8).
- **Sensitivity runs (point 10):**
  - `bias_settlement`: 104 presence cells, 1,486 background cells; `lq`,
    multiplier 1; ρ = 0.988, top-20 % share 0.931 → **robust**.
  - `window_2018_2022`: 71 presence cells (25–79, so `lq` at most) and
    1,229 background cells (minimum 10 × 71 = 710); `lq`, multiplier 1; ρ
    = 0.991, top-20 % share 0.896 → **robust**.
- **Model file (point 11):**
  `data/processed/tiger_sdm_maxnet_cell02_20261025.rds`. The object check
  passed before the save, and the file was read back.
- **Seen from this run on (for the Week-15 Decision on the prediction):**
  the console text of STEP 14.2 and the five tables, by the author and the
  chat. No prediction is written to a file and no map was made: the
  predictions of the AICc grid, the folds and the sensitivity runs are
  computed in memory only.
- Process choices, implementation points, tests and outputs: change log,
  2026-10-25, task 14.5.
- *(2026-11-01, Week 15: the gate (point 8) is open, and the reserve check
  (point 9) reads "agrees" (ρ = 0.379, n = 51, p = 0.00614); r2 is not
  published under Decision 25 point 9. The facts: Decision 25, "Result of
  STEP 15.1" and "Result of STEP 15.2".)*
- **QA (task 14.6, 2026-10-25):** STEP 14.3 computed the cell counts, the
  covariates of the 6,969 model cells (`terra::zonal()`), the correlations,
  AICc and K of the selected model (from the model file) and the training
  AUC (Wilcoxon) again by a second path. 133 of 133 checks pass (change
  log, task 14.6).

**Reason and sources:**
- **Shares, not the modal class (c1).** A cell of about 450 km² holds many
  classes; a modal class keeps one of them. Herbaceous wetland is in
  `lc_open` because the tall grasslands of the Terai are partly in that
  class; mangroves are in `lc_forest` for the Sundarbans.
- **Water (z1).** The elevation of the source tiles over the sea is a
  depth (`tbl_10` minimum −434.168 m; India's lowest land is about −2 m),
  and the slope and TRI of those cells come from the sea floor. The
  Sundarbans hold much water.
- **0.7 (k1).** In a simulation study, |r| > 0.7 was "an appropriate
  indicator" of when collinearity starts to distort the estimates and the
  prediction (Dormann et al. 2013). The order of the list keeps the human
  pressure index and forest first; slope is above TRI because it does not
  depend on the units of the DEM.
- **AICc and not the cross-validation (f3).** With the folds of point 7
  used to choose the model, the same folds would choose and test it. AICc
  uses all data and the likelihood over the study area (Warren & Seifert
  2011; the ENMeval method, which counts the non-zero coefficients as "an
  estimate of the true degrees of freedom"). The default regularisation of
  Maxent can overfit (Radosavljevic & Anderson 2014). The grid holds the
  default (`lqph`, multiplier 1), so the result is at least as strict as
  the default (Decision 23 point 4).
- **No bias covariate in the main model (b1).** The target-group background
  already has the bias of the observer group (Phillips et al. 2009). A bias
  covariate on top of it corrects the bias two times; the run of point 10
  shows how much the choice changes the result.
- **Blocks (v1).** Random cross-validation of data with structure can give
  a "serious underestimation of predictive error" (Roberts et al. 2017); the
  presence cells are grouped in reserves. The serpentine order gives each
  fold a similar number of presence cells with no random seed.
- **Boyce index (v1, g2).** The continuous Boyce index evaluates
  presence-only predictions; a value near 0 means that a model does not
  differ from a chance model (Hirzel et al. 2006). AUC with a background
  measures how presence cells differ from sampled cells, not from absences.
- **Census density (r3).** The census does not use GBIF records, so r1 is
  a check that does not use the presences. r2 uses the reserves where the
  model had no presence cell.
- **Two sensitivity runs (s3).** The bias choice (pending point 5) and the
  time: 51 % of the obscured records are from 2018–2022 and the covariates
  are from 2021–2022.
- **The model file under `data/` (m1).** Each file made from the tiger
  records stays under `data/` (Decision 22 point 9). The `maxnet` object
  holds the coefficients and summary statistics (`samplemeans`, the
  minimum and maximum of each covariate and feature), not the data rows
  (`maxnet.R`, read 2026-10-25).

**Judgement values:** 0.7 (|r|) and the order of the list; the grid of
feature classes and multipliers; 2 (ΔAICc); 2° blocks and 5 folds; 0.1 and
100 (Boyce window and points; the recommendation of Hirzel et al. 2006 for
the window); 10 % (OR10); 0 m (elevation floor); the median (the fixed bias
value); 0.05 (the reading of r1); 20 % (top cells). From earlier Decisions:
0.9 and 2/3 (Decisions 18 to 20).

**Rejected:**
- *c2 — forest and built shares only; c3 — the modal land-cover class.*
- *z2 — negatives set to 0 with no water rule; z3 — no elevation.*
- *k2 — |r| > 0.8; k3 — no collinearity check.*
- *f1 — the default only; f2 — `lqh` with multiplier 2; f4 — selection by
  the cross-validation.*
- *b2 for the main model; b3 — the effort surface as a covariate.*
- *a2 — no presence cell added to the background.*
- *v2 — four bins by latitude and longitude lines; v3 — random folds.*
- *g1 — no gate; g3 — a higher gate.*
- *r1 or r2 alone.*
- *s1 — no run; s2 — the bias run only.*
- *m2 — `outputs/models/` with an exception in the check.*

**Limitations:**
- A covariate is a summary over about 450 km². A tiger uses parts of a
  cell; the summary does not show which.
- The land cover is of 2021 and the human pressure of 2022.
- K counts the non-zero coefficients, which is an estimate of the degrees
  of freedom (ENMeval documentation).
- The block size is a judgement value. The range of spatial
  autocorrelation was not estimated.
- The continuous Boyce index depends on the output scale and the window.
- r1 is partly linked to the presences (a reserve with many tigers probably
  has many visitors), and the census density is per notified total area
  while the polygon is the core protected area (Decisions 4 and 8).
- r2 depends on a coarse rule: a 0.2° cell can touch more than one reserve.
- The sensitivity runs test two choices only.
- A bias covariate at a fixed value assumes that the bias acts the same way
  at each cell (Warton et al. 2013).
- The numbers in "Judgement values" are judgement values.

**Consequences:**
- `R/00_config.R`: a new block "Stage 3: model settings (Decision 24)" with
  the `SDM_*` settings of this Decision. No other value changes.
- `scripts/09` STEP 14.2 (task 14.5), with `RUN_GRID = FALSE`: the
  covariate summaries; the correlation check; the AICc grid; the main
  model; the cross-validation; the two sensitivity runs; the model file;
  `tbl_16` tables (statistics only). Process choices of task 14.5 first:
  the table slugs; whether the covariate table of the model cells is
  written (`data/processed/`, no presence flag); the Boyce function (own
  code or a package); run switches; `maxnet` in `renv.lock` (snapshot after
  the first run of the STEP).
- QA (task 14.6) adds: hand-made cases for the covariate summary (a known
  cell with known classes and values, a water cell, a cell with water only),
  for the collinearity rule, for AICc (a known small case), for the fold
  assignment, and for the Boyce index (a known ranking); the model-file
  check of point 11; no position or cell column in a `tbl_16` table; the
  check of Decision 23 point 7 (the Facebook dataset).
- Week 15: a numbered Decision on the prediction (the output type and
  clamping of the published map, its classes and form) before any map;
  then the gate of point 8 and the reserve check of point 9.
- The Gi* Decision of Decision 23 point 8 (Week 15 or 16) is not changed.

This closes the **[Week 14] Model Decisions that Decision 21 names** pending
item (point (2) by point 10; points (4) and (5) by points 5 and 10; the Gi*
settings of point (6) go to a new pending item) and the **[Week 14] Terrain
variables in the SDM** item (points 1 to 3).

### Decision 25 — Prediction and publication: model file and output, cells outside the training range, classes, published form, caption, figures, reserve table, cells of the reserve check
**Date:** 2026-10-31 (fixed **before** any prediction is written to a file
or seen — see "What was seen before this Decision")
**Choice:** Settings in `R/00_config.R` (a new block "Stage 3: prediction
and publication (Decision 25)" after the QA block of task 14.6). `scripts/09`
applies them in Week 15 (tasks 15.3–15.5); the two figures and the caption
drafts are made in Week 16. Fork codes as raised and chosen on 2026-10-31:
a1, b2, c1 (with n5), d1, e1, f3 (two figures, the legend label, the hatch
on both), t1, h1; point 9 (added in task 15.2 on 2026-10-31, before any
result): y1, z1. *(Earlier Decisions use some of the same letters. Write
the Decision with the code, for example "Decision 25 b2".)*

**Fixed by earlier Decisions (not forks; stated here so that the record is
complete):**
- The prediction cells are the 6,969 model cells only (Decision 23 point
  3). The 481 other cells of the grid get no value.
- The gate (Decision 24 point 8): the mean test Boyce index is 0.668, above
  0, so the gate allows a suitability map. Week 15 states this in a table
  and in the console.
- The reserve check (Decision 24 point 9): r1 and r2, on the cloglog values
  with clamping. Point 8 below is a reading of point 9. The text of
  Decision 24 does not change.

1. **Model file, output type and clamping (a1).**
   - The prediction uses the model file of the record,
     `data/processed/tiger_sdm_maxnet_cell02_20261025.rds`
     (`SDM_PRED_MODEL_FILE`). It does not use a model that a later run of
     `scripts/09` fits again.
   - The input is the six kept covariates of the 6,969 model cells
     (`sdm_covariates_cell02.csv`; Decision 24 points 1–3).
   - Output type: cloglog (`SDM_PRED_TYPE` = `SDM_EVAL_TYPE`), with
     clamping (`SDM_PRED_CLAMP` = `TRUE`, the `predict.maxnet()` default).
   - The classes (point 3), the value figure (point 6), the reserve values
     (points 7 and 8) and the counts of point 2 all use these values. No
     other output type is published.
2. **Cells outside the training range (b2).**
   - The training range of a covariate is its minimum and its maximum over
     the data rows of the main model (the 104 presence cells and the 1,486
     background cells), as the model object holds them (`varmin`,
     `varmax`). Clamping holds each covariate and each feature in its
     training range.
   - A model cell is **outside the training range** if one or more of its
     six covariates is below `varmin` or above `varmax`
     (`SDM_PRED_FLAG_RANGE` = `TRUE`). A value equal to a limit is inside.
     - These are the cells where clamping can change the value.
     - They are also the cells with a negative MESS when the reference set
       is the data rows (Elith et al. 2010).
     - The six covariates are 0 or more, so a quadratic feature is outside
       its range only when its covariate is outside its range.
   - **Reported** (statistics only): the number of model cells outside the
     range; for each covariate, the number below `varmin` and the number
     above `varmax`. No limit applies: the count is a result, not a rule.
   - In both figures (point 6), a cell outside the range keeps its class or
     its value and gets a hatch. The caption names the hatch and gives the
     count.
   - The reserve check uses the clamped values of all cells. This flag
     removes no cell.
   - By this definition, no presence cell and no background cell is outside
     the range. A hatched cell is thus a cell with no record of the model.
     The hatch does not mark a presence cell.
3. **Classes (c1, n5).**
   - Five classes (`SDM_PUB_N_CLASSES`) of equal count, by the rank of the
     cloglog value over the 6,969 model cells.
   - **Rank r:** 1 is the highest value; a tie goes to the lower cell id
     first (the order of `sdm_compare()`, Decision 24 point 10).
   - **Class:** K − floor(K × (r − 1) / n), with K = 5 and n = 6,969. Class
     5 holds the highest values. With n = 6,969, classes 5, 4, 3 and 2 hold
     1,394 cells each and class 1 holds 1,393 cells (arithmetic, not a
     result).
   - Class 5 is the same set of cells as the top 20 % of the sensitivity
     rule (ceiling(0.2 × n) = 1,394 cells, in the same order).
   - **Legend:** the classes by rank, from "highest 20 % of model cells" to
     "lowest 20 % of model cells". The legend gives no cloglog value.
   - 5 is a judgement value inside the range of 3 to 7 classes that the
     cartography texts give for a simple map. No source fixes the number
     for a suitability map.
4. **Published form, tier and check (d1).**
   - **Week 15 publishes no layer.** The prediction layer stays under
     `data/processed/` (gitignored). It holds, for each model cell, the
     cell id, the cloglog value, the class and the flag of point 2, and no
     presence or background field. Task 15.2 names the file.
   - The published forms are the two static figures of point 6 (national
     scale, Week 16), the reserve table of point 7 and tables of
     statistics.
   - A layer that a reader can zoom or download (the Stage-4 maps) waits
     for a rule in Week 18. The pending item "[Week 18] Published path
     layer" becomes "[Week 18] Published layers" and includes this surface.
     *(2026-11-26: the rule is Decision 29 point 5 (S3 with Sf1).)*
   - **Tier T1** (sensitive-data policy §2: public data that the source
     obscured; "normal use; document the obscuring"). The caption says
     that the presences are obscured records (point 5, item 3).
   - **Check:** the figure code reads only the prediction layer of this
     point and the grid layer. Neither has a presence or a background field
     (Decision 23 point 9: the published form must not mark the presence
     cells). The check is written with the figures in Week 16.
5. **Caption content (e1).** The caption of each figure holds all of these
   items, as the caption of `fig_03` does. The caption text is drafted in
   Week 16 and marked as a draft (the narrative is the author's).
   1. Relative suitability from a `maxnet` model at the 0.2° grain (cells
      of about 20 km; 396–488 km² in India). *(2026-11-07, task 16.4: the
      model cells give 404–489 km²; see Decision 26, "Result of STEP
      16.2".)*
   2. Not occupancy (Decision 1), and not a probability of presence.
   3. The presences: the obscured iNaturalist tiger records, in 104 cells
      of 0.2° (obscured by the source; point 4). The background: the
      iNaturalist mammal records, in 1,486 cells. The effort caveat
      (proposal §7).
   4. How to read the figure: for `fig_04`, the classes by rank; for
      `fig_05`, the legend label of point 6. For both: the top-20 % overlap
      of each sensitivity run with the main model (0.931 and 0.896).
   5. The evaluation: a mean test Boyce index of 0.668 over 5 folds of 2°
      blocks, with the tie rule of implementation point 3 of Decision 24
      (not the `ecospat.boyce()` default), and a mean test AUC of 0.749.
   6. The hatch: outside the training range of one or more covariates
      (point 2), with the count. A blank cell: not a model cell (less than
      50 % complete-case cover).
   7. The reserve outlines are the core protected-area polygons (Decision
      4), not the notified total area.
   8. The reading of r1 of the reserve check, with ρ, n and p (Decision 24
      point 9).
   9. The data sources.
6. **Figures (f3: two figures).**
   - **`fig_04_<slug>.png`** (`SDM_PUB_FIG_CLASS` = 4): the five classes of
     point 3.
   - **`fig_05_<slug>.png`** (`SDM_PUB_FIG_VALUE` = 5): the cloglog value of
     each model cell on a continuous colour scale. The legend label is
     "model output (cloglog), relative; not a probability of presence"
     (`SDM_PUB_VALUE_LABEL`). The caption holds the same item (point 5,
     item 2).
   - **Both figures:** the 0.2° model cells, the hatch of point 2
     (`SDM_PUB_HATCH`), the reserve outlines and the state boundaries, at
     national scale. No presence mark, no background mark, no point. The
     sensitivity runs are numbers in the caption, not maps.
   - The slugs, the colours and the size are set in Week 16. A slug does
     not hold the word "tiger" (the QA check "no file with 'tiger' in its
     name under `outputs/`").
7. **Reserve table (t1).** One published table with one row for each
   reserve of `boundary_reserves_all_7755.gpkg` (58 rows, as
   `tbl_15_occ_by_reserve.csv`), keyed on `unit_id`
   (`SDM_PUB_RESERVE_TABLE` = `TRUE`). Content:
   - `unit_id`, `unit_name`, `state`;
   - the reserve value (point 8) and its rank among the reserves with a
     value (1 = the highest);
   - `density_2022` (Decision 8; `stats_reserve_census_7755.gpkg`);
   - the number of 1 km cells that the value uses, and the number of 1 km
     cells inside the polygon with no value (point 8).
   - A reserve with no polygon, or with no 1 km cell that has a value, has
     no value and no rank.
   - **No presence column.** r2 stays as counts and a share only (Decision
     24 point 9), with the rule of point 9.
   - The table number, the slug, the column names, the rounding and the
     tie rule of the rank are process choices of task 15.2.
8. **Cells of the reserve check (h1; a reading of Decision 24 point 9).**
   - **Inside:** a complete-case 1 km cell is inside a reserve polygon if
     its centre is inside the polygon or on its edge
     (`SDM_RESERVE_CELL_RULE` = `"centre"`). This is the literal reading of
     point 9 ("inside the reserve polygon …; an edge counts") and the rule
     for a record of task 13.8.
   - **A 1 km cell whose 0.2° cell is not a model cell** has no value
     (42,467 complete-case 1 km cells are in the 481 such cells; Decision
     23, the count of task 14.4). It is left out of the mean, and the
     number of such cells is reported for each reserve
     (`SDM_RESERVE_NONMODEL` = `"exclude_and_count"`).
   - A reserve with no 1 km cell that has a value gets no reserve value. It
     is not in r1 or r2.
   - A cell in two overlapping polygons counts in each (Decision 24 point
     9).
9. **The presence state of a reserve in the published outputs (y1, z1).**
   *(Added 2026-10-31 in task 15.2, before any result. The chat found the
   gap after points 1–8 were recorded.)* Decision 24 point 9 says that no
   reserve name is linked to a presence or no-presence state. Two
   combinations of points 2, 4, 7 and 8 can make that link.
   - **r2 and the reserve table (y1).**
     - The reserve table gives the value of each named reserve (point 7),
       and `tbl_16_sdm_prediction.csv` gives the median of the model cells.
       Over the reserves with a value, take the 2 × 2 count: value above
       the median or not (a value equal to the median is "not above") ×
       with or without a presence cell.
     - A count of 0 links each reserve of its row to one state. A count of
       1 or 2 almost does.
     - **Rule:** r2 (its counts and its share) is published only if each of
       the four counts is 3 or more (`SDM_PUB_R2_MIN_N` = `KDE_SMALL_N`, the
       value of Decision 22 point 9). Here 0 is also below the limit.
     - Otherwise `tbl_16_sdm_reserve_check.csv`, the console and the docs
       say "r2 not published (a count below 3)". They give no count of r2
       and no count of the 2 × 2 table.
   - **A state that follows from the figures or the table (z1).** STEP
     15.2 counts the reserves with a polygon of two kinds:
     - (a) one or more 1 km cells with a value, and each of them in a cell
       outside the training range (a hatched cell has no record, point 2);
     - (b) no 1 km cell with a value (no presence cell is outside the model
       cells: Decision 23, the count of task 14.4).
     - The count of each kind goes into the QA of STEP 15.3. If the total is
       above 0, the check fails and the script stops. The author then
       decides, before the figures and before the commit of the reserve
       table.
     - The QA table holds the counts only. The console gives the names of
       these reserves only when the check fails, marked "not for the docs".
     - This count uses the grid and the flag of point 2. It uses no
       suitability value.
   - The text of Decision 24 does not change.

**What was seen before this Decision (pre-registration, stated plainly):**
*(Point 9: added in task 15.2 on 2026-10-31. Nothing more was seen; no
prediction exists.)*
- **In the documents (the author and the chat):** each value of Decision 24
  "Result of the run" and of the `tbl_16` tables as the documents quote
  them: the counts (104 presence cells, 1,486 background cells, 6,969
  model cells; 42,467 complete-case 1 km cells in the 481 other cells); the
  kept covariates; the AICc table; the cross-validation metrics by fold
  (mean test Boyce 0.668, mean test AUC 0.749); the sensitivity ρ and
  top-20 % overlaps (0.988 and 0.931; 0.991 and 0.896); the QA, 133 of 133.
- **By the author:** the consoles of Week 14. The author stated on
  2026-10-31 (fork g of this Decision): (g1) no prediction, no covariate
  table and no grid was looked at in a map viewer; (g2) no value from the
  Week-14 consoles that is not in the documents is remembered.
- **By the chat that drafted this Decision:** the documents,
  `R/00_config.R`, the seven function files in `R/`,
  `scripts/09_model_suitability.R`, the `maxnet` documentation and the
  literature. The `tbl_16` files were not attached: the chat saw their
  values only as the documents quote them. No data file and no map.
- **Not computed or not seen by anyone:** a prediction written to a file,
  a class break, a count of cells outside the training range, a reserve
  value, the reserve check, a map. The predictions of STEP 14.2 (the AICc
  grid, the folds, the sensitivity runs) were made in memory only, and the
  console gave statistics only.
- **Post-seen in principle:**
  - Fork c: class 5 is the top 20 % of the sensitivity rule, and the
    overlaps of that set (0.931 and 0.896) were known when n5 was chosen.
  - Fork b: the chat knew that the background covers 21 % of the model
    cells (1,486 of 6,969), and said that some model cells are probably
    outside the training range (not checked).
  - The gate value (0.668) was known. Each fork assumes a map.
- **The choices.** The chat gave one recommended option for each fork.
  - The author took it for forks a, b, c (n5), d, e, t and h, and for two
    of the three points of f3 (the legend label; the hatch on both
    figures).
  - **Not the chat's recommendation:** f3 (the chat recommended f1, the
    class map only) and the form of f3 (the chat recommended one PNG with
    two panels; the author chose two figures).
  - The author asked for references on the number of classes before the
    choice n5.
  - Point 9 (task 15.2): the author took the chat's recommendation, y1 and
    z1, and the recording of the two forks as a point of this Decision.

**Result of STEP 15.1 (task 15.3, `scripts/09`, run on the project
machine; console text sent on 2026-11-01; facts, not a reading):**
- `RUN_FIT` = `FALSE` (w1 of task 15.2): STEP 14.2 was skipped, and STEP
  14.3 read the model file of the record: QA 133 of 133. The hand-made case
  of STEP 15.1 passed (18 of 18).
- **The gate (Decision 24 point 8):** the mean test Boyce index is 0.668,
  above 0. The gate allows a suitability map. `tbl_16_sdm_prediction.csv`
  and the console state it.
- **The prediction (point 1):** `tiger_sdm_maxnet_cell02_20261025.rds`; six
  covariates (`ghm_mean`, `lc_forest`, `elev_mean`, `lc_open`,
  `droad_km_mean`, `lc_built`); `lq`, multiplier 1; 6,969 model cells,
  cloglog with clamping. The values: minimum 2.139e−13, median 0.2898,
  maximum 0.9998.
- **The classes (point 3)** (values to 4 significant digits; the full
  values are in `tbl_16_sdm_prediction.csv`):

  | Class | Cells | Ranks | Lowest value | Highest value |
  |---|---|---|---|---|
  | 5 (highest 20 %) | 1,394 | 1–1,394 | 0.6037 | 0.9998 |
  | 4 | 1,394 | 1,395–2,788 | 0.362 | 0.6032 |
  | 3 | 1,394 | 2,789–4,182 | 0.2257 | 0.3618 |
  | 2 | 1,394 | 4,183–5,576 | 0.09924 | 0.2255 |
  | 1 (lowest 20 %) | 1,393 | 5,577–6,969 | 2.139e−13 | 0.09922 |

  No cell is in a tie across a class break.
- **Cells outside the training range (point 2):** 32 of 6,969. By
  covariate: `ghm_mean` below the minimum, 20; `elev_mean` below the
  minimum, 5, and above the maximum, 1; `lc_open` above the maximum, 7; no
  other covariate. The counts by covariate add up to 33, so one cell is
  outside on two covariates. No presence or background cell is outside
  the range (the guard of STEP 15.1 passed).
- **The layer (point 4; l1 of task 15.2):**
  `data/processed/sdm_prediction_cell02.csv`, 6,969 rows, written and read
  back.
- **Seen from this run on:** the console text of STEP 15.1 (statistics
  only), by the author and the chat. No map was made, and no reserve value
  exists yet.
- **For point 9 (z1), a fact and not a reading:** 32 cells are hatched, so
  a reserve of kind (a) is possible. STEP 15.2 (task 15.4) counts it.

**Result of STEP 15.2 (task 15.4, `scripts/09`, run on the project
machine; console text sent on 2026-11-01; facts, not a reading beyond the
rules of Decision 24 point 9):**
- The hand-made case of STEP 15.2 passed (17 of 17).
- **Reserves:** 58 rows; 56 with a polygon; 56 with a value (each reserve
  with a polygon has one or more 1 km cells with a value); 52 with a
  `density_2022`; 51 with a value and a density (Pilibhit has a density
  and no polygon).
- **The cells of point 8:** 42,713 1 km cells used, summed over the
  reserves (a cell in two polygons counts in each); 1,564 1 km cells in a
  0.2° cell that is not a model cell, in 6 reserves (Namdapha 454,
  Sundarbans 445, Manas 260, Valmiki 203, Dudhwa 193, Buxa 9).
- **r1 (Decision 24 point 9):** Spearman ρ = 0.379, n = 51, two-sided p =
  0.00614 (`exact = FALSE`). The reading of the rule: **"agrees"** (ρ > 0
  and p < 0.05).
- **r2 (Decision 24 point 9 with point 9 of this Decision):** **not
  published** (a count of the 2 × 2 table is below 3). The reason follows
  from the published tables, not from a presence state: 55 of the 56
  reserves with a value are above the median of the model cells (0.2898),
  so the row "not above" holds 1 reserve.
- **z1 (point 9):** kind (a) 0, kind (b) 0, total 0. No name was printed.
- **Tables:** `tbl_16_sdm_reserve_check.csv` (14 rows) and
  `tbl_17_reserve_suitability.csv` (58 rows; 2 with no value: Pilibhit
  and Dholpur-Karauli, no polygon).
- **Seen from this run on:** the console text of STEP 15.2, with the value
  and the rank of each reserve (the content of `tbl_17`), by the author and
  the chat. No map was made.

**Result of STEP 15.3, the QA (task 15.5, `scripts/09`, run on the project
machine; console text sent on 2026-11-01; facts):**
- **84 of 84 checks pass** (`tbl_16_sdm_pred_qa.csv`): test case 45 (the
  hand-made cases of STEPs 15.1–15.3: 18, 17 and 10), prediction 9,
  classes 5, reserves 6, r1 2, r2 1, z1 2, info 1, publish 13.
- **The second path agrees:** the values by hand from the model file; the
  flag; the ranks, the classes and the class sizes; class 5 = the top set
  of the sensitivity rule; the 1 km cells of each reserve by
  `terra::extract()` (no reserve differs from the centre rule of point 8);
  the reserve values and ranks; r1; the rule of point 9 for r2 (not
  published); z1 total 0.
- **The publish checks of the Week-15 tables pass** (c1 of task 15.2).
- **Information count** (the author's choice of task 15.5; not a check):
  1 reserve has valued 1 km cells outside the training range — Mukundara
  Hills, 19 of its 316 1 km cells (one 0.2° cell is hatched). The other 55
  reserves with a value use no cell outside the range; among them the
  Sundarbans, which has the highest reserve value.
- *(2026-11-01, task 15.6: the author chose m1 — `tbl_17` and the caption
  items of point 5 do not change. The docs record the fact; the figures
  show the hatch, and caption item 6 gives the count of hatched cells.
  Rejected: m2, a column of the cells outside the range in `tbl_17`; m3,
  one more caption item.)*
- *(2026-11-07, task 16.4: STEP 16.2 drew `fig_04` and `fig_05`; see
  Decision 26, "Result of STEP 16.2".)*

**Reason and sources:**
- **One model file and one output type (a1).**
  - The evaluation (Decision 24 point 7) and the reserve check (point 9)
    use cloglog with clamping. One type for each output keeps the outputs
    the same.
  - The Maxent output types are "monotonically related, but they are
    scaled differently" (Phillips 2017). A class by rank is thus the same
    with each type. A mean (the reserve value) and the colour scale of
    `fig_05` change with the type.
  - The record names the file that the prediction used. Each run of
    `scripts/09` fits the models again and writes one more dated file (w1
    of task 14.5).
- **Clamping and the flag (b2).**
  - With clamping, "predictors and features are restricted to the range
    seen during model training" (`maxnet` reference manual). With no
    clamping (b4), a quadratic term outside the data range can go far up or
    down.
  - A negative MESS marks a site where one or more variables are outside
    the range of the reference set (Elith et al. 2010). The hatch shows the
    reader where the model extrapolates. With b3, the map and the reserve
    check would use different cells.
- **Classes by rank, no value in the legend (c1).**
  - Presence–background data "must be augmented with an additional datum,
    e.g., species' prevalence, to reliably estimate absolute (rather than
    relative) probability of presence" (Phillips & Elith 2013). From
    presence-only data, one cannot learn the prevalence "without making
    unjustified simplifying assumptions" (Hastie & Fithian 2013).
  - Fixed breaks on the value (c2) or a threshold (c3) would give the value
    a meaning that it does not have.
- **Five quantile classes (n5).**
  - Quantile and minimum-boundary-error classes gave the best results for
    general map-reading tasks, and careful optimisation gave "no benefit
    over the simpler quantile method" (Brewer & Pickle 2002).
  - For a simple map, cartographers recommend 3 to 7 classes (Slocum et
    al., as Lei et al. 2023 cite them). The estimates of the number of grey
    shades that a reader can tell apart are near "seven, plus or minus two"
    (Gilmartin & Shelton 1990).
  - Five classes make class 5 the set of the sensitivity rule.
  - n4 (four classes from the P/E curve of the Boyce index; Hirzel et al.
    2006, and four classes in Hirzel et al. 2007) would set the breaks from
    the presences, after the curve is seen (post-result), with unequal
    counts. n7 would make the top class 14.3 % of the cells, not the set of
    the sensitivity rule.
- **No layer before Week 18 (d1).**
  - As for the paths (Decision 20 point 7; policy §3): a layer that a reader
    can zoom or download needs its own rule first.
  - `assert_publishable_rast()` compares the cell size with 1,000 map
    units. A 0.2° raster in EPSG:4326 has a cell size of 0.2, so the check
    refuses it. A 0.2° layer needs a new check. With d1 the check is not
    needed before Week 18.
- **All items in the caption (e1).** Each published map states its effort
  caveat (proposal §7). Above the gate, the metrics are published with the
  map (Decision 24 point 8). The Boyce value of this project is not the
  `ecospat.boyce()` default (Decision 24, implementation point 3). The
  caption of `fig_03` holds all its items.
- **A value figure next to the class figure (f3; author choice).**
  - The value figure shows the differences inside a class.
  - Cloglog "estimates probability of presence assuming that the sampling
    design is such that typical presence localities have an expected
    abundance of one individual per quadrat" (Phillips 2017). A Maxent
    user-group answer calls cloglog "an estimate of suitability" when these
    assumptions are not met. The legend label and the caption item tell
    the reader this.
  - The hatch is on both figures: in `fig_05`, a clamped value looks like
    any other value.
- **Reserve table (t1).** Proposal question 3 asks whether modelled
  suitability agrees with where the reserves are; the values by reserve
  answer it. A reserve value is a mean of the published values over a
  public polygon. It holds no record and no presence state.
- **Centre rule; no value outside the model cells (h1).** It needs no new
  value, and the counts show the effect. `touches = TRUE` (h2) adds edge
  cells that are mostly outside the polygon. A cell that is not a model
  cell has no prediction (Decision 23 point 3).
- **The small-count rule for r2 (y1).** A count of 1 or 2 by reserve is
  not published (Decision 22 point 9), and "a published total can give a
  suppressed count" (handoff). In the 2 × 2 count, a 0 is a disclosure too,
  because it links a full row. y1 keeps r2 where it is safe; y2 would drop
  it in each case.
- **A check, not a rule, for the states that the outputs show (z1).** The
  count needs only the grid and the flag, so a choice made after it does
  not depend on a suitability value. With z2 the rule of Decision 24 point
  9 would have an exception that nobody decided.

**Judgement values:** 5 (the number of classes; inside the range of 3 to 7
that the cartography texts give); the text of the legend label. From
earlier Decisions: 20 % (`SDM_SENS_TOP_SHARE`, Decision 24; class 5 is that
set).

**Rejected:**
- *a2 — the model of each run; a3 — raw (exponential) or logistic output.*
- *b1 — the count only; b3 — no class for a cell outside the range; b4 — no
  clamping.*
- *c2 — fixed breaks on the cloglog value; c3 — two classes from a
  threshold; c4 — a continuous scale as the only map (f3 adds a value
  figure next to the classes). n4 — four classes from the P/E curve; n7 —
  seven quantile classes.*
- *d2 — a committed layer of the 0.2° cells with the class; d3 — a
  committed layer with the cloglog value.*
- *e2 — a short caption and a note file.*
- *f1 — the class figure only (the chat's recommendation); f2 — the class
  figure and two small maps of the sensitivity runs; one PNG with two
  panels (the chat's recommendation for the form of f3).*
- *t2 — statistics only.*
- *h2 — `touches = TRUE`; h3 — no reserve value if more than a set share of
  its 1 km cells has no value.*
- *y2 — r2 not published; y3 — r2 published in each case, with the risk
  recorded.*
- *z2 — accept the states that the outputs show, and record the count.*
- *The two forks as a new Decision 26 (the Gi* Decision would become 27).*

**Limitations:**
- The classes are relative to the 6,969 model cells. A cell in class 5 is
  in the top 20 % of the model cells of India; this is not "suitable" in an
  absolute sense. The classes have equal counts by construction, so the
  map gives no share of suitable land.
- The flag uses the range of each covariate alone. It does not show a new
  combination of values inside the ranges. It counts a covariate outside
  its range also when the model gives that covariate no weight.
- A hatched cell has no record of the model (point 2). The hatch thus shows
  cells with no presence and no background record. It does not show a
  presence cell.
- A legend label and a caption item cannot stop a reader from reading
  `fig_05` as a probability map.
- A tie at a class break puts equal values in two classes (the cell-id
  rule).
- A 0.2° cell can cover parts of more than one reserve and land outside
  them. A small reserve can take its value from one or two 0.2° cells.
- A reserve at the coast or at the national border can lose 1 km cells
  under point 8. The count in the reserve table shows how many.
- **y1 can hide r2.** Most reserves are probably above the median of all
  model cells (not checked). Then a count below 3 is likely, and r2 is not
  published.
- **The z1 check can stop the script.** A coastal reserve can have no
  1 km cell with a value (kind (b); not checked). The author then decides
  with the count known.
- The presence cells come from records that the source obscured (tier T1).
  A reader can get the presence state of a reserve from iNaturalist. Point
  9 follows the rule of Decision 24 point 9; it does not make that state
  secret.
- The number of classes and the legend text are judgement values.

**Consequences:**
- `R/00_config.R`: a new block "Stage 3: prediction and publication
  (Decision 25)". No other value changes. *(2026-10-31, task 15.2: point 9
  adds `SDM_PUB_R2_MIN_N`; two process choices add `SDM_PUB_RANK_TIES` and
  `SDM_RESERVE_P_EXACT`.)*
- **Task 15.2 (process choices, before code):**
  - How `scripts/09` uses the named model file: a switch that skips the 19
    fits (w2 of task 14.5), or a direct read of the file. With either,
    STEP 14.3 check m1 ("the model file of this run") must change.
  - The STEP numbers, the table slugs and the name of the prediction layer
    (`data/processed/`, gitignored).
  - The number of the reserve table. STEP 14.3 scans each `tbl_16_*.csv`
    (except the QA table) and stops on a reserve column or name (check s1)
    and on a number column that is not in its list (check (a)). The
    reserve table thus needs another number (`tbl_17` is the next free) or
    a change of the scan.
  - The publish check of the reserve table (no presence column, no cell
    id) and of the summary tables.
  - A hand-made case first (as h1 of tasks 14.4–14.6).
- **Task 15.3 (STEP 15.1):** the prediction, the classes, the flag and its
  counts; the gate stated.
- **Task 15.4 (STEP 15.2):** the reserve check with the cells of point 8;
  the reserve table of point 7.
- **Task 15.5 (STEP 15.3), QA:** hand-made cases for the class rule (a tie;
  n not a multiple of 5), for the flag (a value at a limit is inside) and
  for the cells of point 8 (a centre on an edge; a 1 km cell in a cell that
  is not a model cell); the prediction again from the model file by a
  second path; the class sizes; class 5 against the top set of
  `sdm_compare()`; no presence or background field in the prediction
  layer; no presence column in the reserve table. The number of cells in a
  tie across a class break can be reported. Point 9: hand-made cases for
  the r2 rule (a count of 0, of 2 and of 3) and for the two kinds of z1;
  the z1 count must be 0.
- *(2026-10-31: the process choices of task 15.2 are in the change log.)*
- **Week 16:** `fig_04` and `fig_05`; the caption drafts with the items of
  point 5 (marked as drafts); the check of point 4 written with the
  figures.
- **Week 18:** the pending item "[Week 18] Published layers" decides a
  layer of the surface that a reader can zoom or download.
- `naming-conventions.md` §6: `fig_04` and `fig_05` are reserved.

This closes the **[Week 15] Prediction and publication of the suitability
surface** pending item, and widens the **[Week 18] Published path layer**
item to **[Week 18] Published layers**.

### Decision 26 — Gi\*: aim, input sets, cells and value, neighbours and band, QA bands, test and correction, publication, time window, code
**Date:** 2026-11-07 (fixed **before** any Gi\* is computed and before any
neighbour list is made — see "What was seen before this Decision")
**Choice:** Settings in `R/00_config.R` (a new block "Stage 3: Gi\*
(Decision 26)" after the Decision-25 block; prefix `GISTAR_`). `scripts/09`
applies them in Week 16: the Gi\* in task 16.3, the figure `fig_06` in task
16.4, the QA in task 16.5. Fork codes as raised and chosen on 2026-11-07:
x1, a3, b1 (with C1-2), c1, d1 (with k1 and q2), e1, m1, f1, s2 (with L1
and S-a), w1, g1; the author's statements h1 and h2. *(Earlier Decisions
use some of the same letters. Write the Decision with the code, for example
"Decision 26 e1".)*

1. **Aim (x1).**
   - The Gi\* show where cells with records cluster. Each tiger Gi\* is
     compared with the effort Gi\* of its observer group (point 2). This is
     a part of the answer to proposal question 4.
   - There is no comparison with Phase 1 and no Phase-1 form. The author
     stated on 2026-11-07 that this project is not Phase 1. Decision 23
     point 8 said "in the Phase-1 form … for a comparison with Phase 1";
     this point narrows it. The text of Decision 23 does not change; a
     dated note there points here.
   - The tiger Gi\* are never published and never committed (Decision 23
     point 8; `SDM_GISTAR_PUBLISH_TIGER` = `FALSE`). Point 7 says what the
     docs can state.
2. **Four Gi\* (a3, b1, C1-2).**

   | Gi\* | Input | Compared with |
   |---|---|---|
   | `effort_inat` | b1: the background cells of Decision 23 point 5 (iNaturalist Mammalia, tiger excluded; parts (a) and (b)): 1,486 model cells, from before `maxnet` adds a presence cell | `tiger_obscured` |
   | `tiger_obscured` | the obscured set (Decision 21 point 4): 884 records in 104 model cells | `effort_inat` |
   | `effort_all` | C1-2: the clean background of all datasets, the 5 km set of Decision 22 point 2 (23,901 records; the input of the Decision-22 effort surface) | `tiger_5km` |
   | `tiger_5km` | the tiger 5 km set (Decision 21 point 3; 300 records in 44 cells of 1 km) | `effort_all` |

   - **The cell of a record of `effort_all` and `tiger_5km`:** the 0.2°
     cell of its own coordinates, by the cell rule of Decision 21 point 4
     (the coordinates in EPSG:4326 rounded down to a multiple of 0.2°).
     This is the rule of part (b) of the background of Decision 23. A
     record in a 0.2° cell that is not a model cell is not used; the script
     counts these records and their cells. *(Reading 1 of 2026-11-07,
     confirmed by the author.)*
   - The number of 0.2° cells of `effort_all` and of `tiger_5km` is not
     counted yet. The tiger 5 km set has 44 cells of 1 km, so it has 44
     cells of 0.2° or fewer.
   - **No presence cell goes into an effort input.** `effort_inat` is the
     1,486 cells of Decision 23 point 6, from before `maxnet` adds the 18
     presence cells with no background record (Decision 24 a1).
     `effort_all` holds no tiger record (Decision 5).
   - `tiger_5km` comes from precise positions (tier T2). `tiger_obscured`
     comes from records that the source obscured (tier T1). Part (a) of
     `effort_inat` is records of other mammals that the source obscured.
3. **Cells and value (c1).**
   - The cells: the 6,969 model cells of Decision 23 point 3
     (`sdm_grid_cell02_7755.gpkg`, `model` = `TRUE`). The 481 other cells
     of the grid are in no Gi\*.
   - The value of a cell: 1 if the cell holds one or more records of the
     input, otherwise 0. The number of records is not a weight (the unit
     rule of Decision 21 point 5, Decision 22 point 3 and Decision 23 point
     2).
4. **Neighbours and band (d1, k1).**
   - The distance between two cells is the distance between their centres
     in EPSG:7755. The definition of the centre is a process choice of task
     16.2.
     *(Amended 2026-11-07, Amendment 1 (A1): the distance is on the sphere,
     between the centres in longitude and latitude. See "Amendment 1"
     below.)*
   - **Band:** cell j is a neighbour of cell i if the distance is 50 km or
     less (`GISTAR_BAND_KM`). The weights are binary. The cell itself is in
     its own window (w_ii = 1; the "star" of Gi\*). The window of cell i is
     the cell and its neighbours; n_i is the number of cells in it.
   - On the sphere, an inner cell has 20 neighbours at each latitude from
     8° N to 37° N (computed for this Decision; 25 km gives 4, 35 km gives
     8, 75 km gives 36–46 and 100 km gives 68–82). The script counts the
     neighbours of each cell, and the QA reports their distribution.
   - **Minimum (k1):** a cell with fewer than 8 neighbours
     (`GISTAR_MIN_NEIGHBOURS`; the cell itself is not counted) gets no
     class (`few_neighbours`) and is counted. Its value stays in the
     windows of the other cells.
5. **QA bands (q2).** Descriptive only; no rule uses them; the band stays
   50 km.
   - **queen:** the 8 cells around a cell (by the cell index `ix`, `iy`)
     that are model cells. With k1, a cell gets a class only if all 8 are
     model cells.
   - **75 km:** a fixed band of 75 km (36–46 neighbours for an inner cell).
   - Each of the four Gi\* is computed again at each QA band, with k1 and m1
     applied to each separately (reading 2 of 2026-11-07). Reported for each
     Gi\* and QA band: the number of `hot` and of `cold` cells, and the share
     of the `hot` cells (and of the `cold` cells) at 50 km that have the
     same class at the QA band.
6. **Statistic, p-value and correction (e1, m1).**
   - **Statistic (the standard form; Ord & Getis 1995):** with n the number
     of model cells, x̄ and S the mean and the standard deviation (divisor n)
     of the values, and K_i = Σ_j w_ij x_j the number of cells with the
     value 1 in the window of i:
     G\*_i = (K_i − x̄ n_i) / (S √((n n_i − n_i²) / (n − 1))).
     The denominator is the standard deviation of a window sum when the n
     values are put at random on the n cells (sampling without
     replacement). G\*_i is reported as a statistic; the class uses the
     p-value below.
   - **Exact p (e1):** when the n values are put at random on the n cells
     (random relabelling, the null hypothesis of the denominator above),
     K_i follows a hypergeometric distribution: n cells, M cells with the
     value 1, a sample of n_i cells. With binary weights, G\*_i is a linear
     function of K_i. So:
     - p_hot = P(K ≥ K_i) and p_cold = P(K ≤ K_i) (`stats::phyper`);
     - the two-sided p = min(1, 2 × min(p_hot, p_cold)).
     There is no random number and no Monte Carlo error.
   - **Correction (m1):** Benjamini–Hochberg (`stats::p.adjust(method =
     "BH")`) over the two-sided p of the cells with a class, for each Gi\*
     and each band separately; q = 0.05 (`GISTAR_FDR_Q`).
   - **Classes:** `hot` if the adjusted p is 0.05 or less and K_i is above
     its expectation (x̄ n_i); `cold` if the adjusted p is 0.05 or less and
     K_i is below it; `not_significant` otherwise; `few_neighbours` (point
     4). A cell that is not a model cell has no class.
   - **Arithmetic from the published counts (before any run; not a
     result):**
     - `tiger_obscured` at 50 km (M = 104, n_i = 21): a window with no
       record has P(K ≤ 0) = 0.729, so the two-sided p of a cell below the
       expectation is 1. No cell can be `cold`. A two-sided p of 0.05 for a
       cell below the expectation needs a window of 242 cells or more (a
       band of about 175–195 km), before the correction. `tiger_5km` has 44
       cells with the value 1 or fewer, so the same is true for it.
     - So the tiger Gi\* can show clusters of cells with records (`hot`)
       only. They cannot show where tiger records are fewer than expected.
     - `effort_inat` at 50 km (M = 1,486): the smallest two-sided p of a
       cell below the expectation is 0.0129 (a window of 21 cells with no
       record). Whether a cell is `cold` after the correction depends on
       the other p-values.
     - At this sparsity the normal approximation is far from the exact p.
       For `tiger_obscured`, a window of 21 cells with 2 cells with a record
       gives a normal one-sided p of 0.0012; the exact P(K ≥ 2) is 0.039.
7. **Publication (f1, s2 with L1 and S-a; readings 3 and 4).**
   - **`effort_inat` — a figure:** `fig_06_<slug>.png` (`GISTAR_PUB_FIG` =
     6), static, at national scale, with the frame of `fig_04` and
     `fig_05`: the model cells by class (`hot`, `cold`, `not_significant`,
     `few_neighbours`); the reserve outlines and the state boundaries; no
     presence mark, no background mark, no point. A blank cell is not a
     model cell. The slug, the colours (readable with a colour-vision
     deficiency) and the size are process choices of task 16.2. The slug
     does not hold "tiger".
     - **Tier T1:** part (a) of the input is records that the source
       obscured, and the figure is at the grain of that obscuring (0.2°).
       Sensitive-data policy §2: "normal use; document the obscuring".
       Caption item 2 states it.
     - **Caption items** (reading 4; drafted in Week 16 and marked as
       drafts; the narrative is the author's):
       1. The Getis–Ord Gi\* of the iNaturalist mammal records (tiger
          excluded) at the 0.2° grain (cells of 396–488 km²), 2006–2022. It
          shows clusters of cells with records; it does not show search
          effort or animals.
          *(2026-11-07, task 16.4: the model cells give 404–489 km²; see
          "Result of STEP 16.2".)*
       2. The input: the 1,486 model cells with one or more records, of the
          6,969 model cells; the source obscured part of the records to
          their 0.2° cell. The presence cells of the model are not in the
          input; the figure uses no tiger record.
       3. The neighbours: a fixed band of 50 km (20 neighbours for an inner
          cell), the cell itself included; a cell with fewer than 8
          neighbours has no class (with the count).
       4. The test: the exact p under random relabelling; the false
          discovery rate (Benjamini–Hochberg) at q = 0.05; the classes with
          their counts. *(2026-11-07, k-a, chosen by the author after the
          run of task 16.3 (after the result was seen): item 4 also says
          that no cell is `cold` at 50 km, and gives the count of `cold`
          cells at the 75 km QA band, from `tbl_18_gistar.csv`. Caption
          text only; no rule changes. Rejected: k-b, no change.)*
       5. A blank cell: not a model cell.
       6. The two QA bands: the share of the `hot` cells that stay `hot`
          (queen; 75 km).
       7. The effort caveat (proposal §7).
       8. The reserve outlines are the core protected-area polygons
          (Decision 4), not the notified total area; the state lines are
          from Natural Earth.
       9. The data sources, with the GBIF download DOI.

       *(Item 2 says that the source obscured part of the records. This was
       added when this Decision was written, for the T1 rule of the policy;
       reading 4 did not hold it.)*
   - **`effort_all` — the statistics table only**, no figure. *(The chat's
     reading of C1-2, stated in its reply of 2026-11-07: C1-2 adds
     `effort_all` "for the 5 km comparison only", and f1 names one figure.
     The author can change it before task 16.4.)*
   - **One statistics table** (committed and publishable; the number and
     the slug are a process choice of task 16.2). Counts and statistics
     only (reading 3):
     - for each Gi\* and band: the cells by class; the neighbour counts
       (minimum, median, maximum, and the cells below 8); for the two
       effort Gi\*, the shares of the QA bands;
     - for the two tiger Gi\*, only the counts of the next item;
     - no cell id, no position and no reserve name.
   - **What the docs and the table can state from the tiger Gi\* (S-a):**
     - **`tiger_obscured` (s1):** the number of `hot` cells; how many of
       them are `hot` in `effort_inat`; that share. Also the number of
       `cold` cells (0, point 6) and of `few_neighbours` cells. No name of
       a reserve, a landscape complex or a state; no position.
     - **`tiger_5km` (s2):** the counts of s1, against `effort_all`; and the
       number of `hot` cells by landscape complex, by rule L1. No reserve
       name; no position. The record counts of this set by reserve are
       already published (`tbl_15_occ_by_reserve.csv`).
     - **L1:** a `hot` cell counts for a landscape complex if one or more
       of its complete-case 1 km cells is inside a reserve polygon of that
       complex (the centre rule of Decision 25 point 8). A `hot` cell with
       no such 1 km cell counts as "outside the reserve polygons". A cell
       with reserves of two complexes counts in each, so the rows can add
       up to more than the `hot` cells.
     - **S-a:** the obscured set gets no count by landscape complex. The
       Sundarbans complex holds one reserve, so a count there would link a
       reserve name to a presence state of the obscured set (Decision 24
       point 9; Decision 25 point 9).
   - **Layers:** the four Gi\* at 50 km are written under `data/processed/`
     (gitignored): one row per model cell with the cell id, the value,
     K_i, n_i, G\*_i, the p-values and the class. The layer names are a
     process choice of task 16.2 (prefix `hot_`, naming §2). The two tiger
     layers are never committed. No layer is published before the Week-18
     rule (pending item "Published layers").
     *(2026-11-26: the rule is Decision 29 point 6 (G2); the two tiger
     layers stay unpublished.)*
   - **Check (as Decision 25 point 4):** the code of `fig_06` reads only
     the `effort_inat` layer, the grid layer, the reserve layer and the
     state layer: no tiger layer and no presence field. The check is
     written with the figure.
   - The console text holds counts and statistics only; for the tiger
     Gi\*, only the counts of this point.
8. **Time window (w1).** All years, 2006–2022 (the years of the clean
   sets). No Gi\* by time window.
9. **Code (g1).** Own code in base R and `sf`: the neighbours by the
   distance between cell centres; K_i and G\*_i; `stats::phyper`;
   `stats::p.adjust`. No new package; `renv.lock` does not change. `sfdep`
   stays in the `scripts/00a` list only, and no script loads it (task 16.6
   decides whether the list keeps it).

**What was seen before this Decision (pre-registration, stated plainly):**
- **In the documents (the author and the chat):** each value of the
  `tbl_15`, `tbl_16` and `tbl_17` tables as the documents quote them. Among
  them: the counts that point 6 uses (104 presence cells and 1,486
  background cells of 6,969 model cells; the tiger 5 km set, 300 records
  in 44 cells of 1 km; the background 5 km set, 23,901 records in 5,512
  cells of 1 km); the counts by time window; the record counts by reserve
  (`tbl_15_occ_by_reserve.csv`); the reserve values
  (`tbl_17_reserve_suitability.csv`).
- **By the author (stated on 2026-11-07):** h1 — no density surface,
  prediction, grid or point layer was looked at on a map; h2 — no value
  from a console that is not in the documents is remembered.
- **By the chat that drafted this Decision:** the documents;
  `R/00_config.R` and four function files in full, and the other code in
  part; the committed `tbl_15`, `tbl_16` and `tbl_17` tables; the
  literature. One search of the Phase-1 documents of the claude.ai Project
  (for the Phase-1 Gi\* settings, before x1); by x1, no value of it is
  used. No data file and no map.
- **Not computed by anyone:** a Gi\*, a neighbour list, the number of 0.2°
  cells of `tiger_5km` and of `effort_all`, a map.
- **Post-seen in principle:**
  - Forks c, e and x: the counts 104 and 1,486 of 6,969 were known. The
    arithmetic of point 6 was made from them and was in the fork text
    before the choice.
  - Fork a: the record counts by reserve of the tiger 5 km set were known.
- **The choices.** The chat gave one recommended option for each fork. The
  author took it for each fork but three: a3 (the chat recommended a2, the
  obscured set only), s2 (the chat recommended s1 for the tiger Gi\*) and
  C1-2 (the chat recommended C1-1, `effort_inat` for both comparisons).
  After the first choices and before this text, the chat raised two
  conflicts (C1: a3 against the reason of b1; the cell rule and the
  Sundarbans complex for s2) and four readings. The author chose C1-2, L1
  and S-a, and confirmed the readings.

**Amendment 1 — 2026-11-07, in task 16.2, before any Gi\* and before any
neighbour list (A1):**
- **The error.** Point 4 put the distance between cell centres in
  EPSG:7755. The count of 20 neighbours and the reason for d1 came from
  arithmetic on the sphere. The scale factor of EPSG:7755 is 1.018 at 8° N
  (the chat had estimated about 1.003). A check with PROJ (2026-11-07): at
  50 km in EPSG:7755, the rows of cells with a centre at 9.5° N or south
  have 12–18 neighbours, and at about 8.6° N one pair of cells is 30 m from
  the band. The fork text of task 16.2 (fork p) also said that no
  neighbour count changes at 50 km, with margins of 49.4 and 53.1 km; for
  EPSG:7755 that was wrong.
- **The rule now.** The distance between two cells is the great-circle
  distance (the haversine formula) on a sphere of radius 6,371.0088 km
  (`GISTAR_EARTH_RADIUS_KM`; the mean radius of WGS 84, (2a + b) / 3),
  between the cell centres in longitude and latitude (p1 of task 16.2:
  ((ix + 0.5) × 0.2°, (iy + 0.5) × 0.2°)). The band (50 km), the binary
  weights, the cell in its own window and k1 do not change. The 75 km QA
  band of point 5 uses the same distance.
- **Checked for this amendment (arithmetic on cell centres made from the
  grid rule; not a result):**
  - 50 km: an inner cell has 20 neighbours at each row of cells from
    6.1° N to 37.3° N. The largest distance inside the band is 49.675 km;
    the smallest outside is 53.212 km.
  - 75 km: 36–46 neighbours, by latitude. At some rows a pair of cells is
    20–30 m from the band. Both QA paths use the same distance formula, so
    no pair can change sides between them. No band from 60 to 90 km has a
    margin of 1 km at each row.
- **Options:** A1 (chosen; the chat's recommendation); A2 — EPSG:7755 and
  a band of 52 km; A3 — EPSG:7755 and 50 km, as recorded; A4 — the 5 × 5
  block of cells without its four corners (an index rule).
- **What was seen:** nothing more than the list above. No Gi\* and no
  neighbour list exists, and no data file was read.
- **Consequences:** `GISTAR_DIST` = `"sphere"` and `GISTAR_EARTH_RADIUS_KM`
  in `R/00_config.R`. Caption item 3 of point 7 ("20 neighbours for an
  inner cell") is now true for each row of India.

**Result of STEP 16.1 (task 16.3, `scripts/09`, run on the project
machine; console text sent on 2026-11-07; facts, not a reading):**
- The hand-made case of STEP 16.1 passed (26 of 26). The earlier STEPs ran
  as before (QA of STEP 15.3: 84 of 84). STEP 16.1 took 0.1 minutes.
- **Cells and neighbours (points 3 to 5; Amendment 1):** 6,969 model cells.
  Neighbours of a cell (the cell itself not counted):

  | Band | Min | Median | Max | Cells with fewer than 8 |
  |---|---|---|---|---|
  | 50 km | 0 | 20 | 20 | 40 |
  | queen | 0 | 8 | 8 | 814 |
  | 75 km | 0 | 36 | 42 | 12 |

- **Inputs (point 2):**
  - `effort_inat`: 16,806 records, 429 of them in a 0.2° cell that is not a
    model cell; 1,486 model cells (the background cells of STEP 14.1); 55
    cells with a record are not model cells.
  - `effort_all`: 23,901 records, 429 of them in a cell that is not a model
    cell; 1,375 model cells; 47 cells with a record are not model cells.
  - The tiger inputs: no count (point 7). `tiger_obscured` has the 104
    presence cells of STEP 14.1 (a guard).
  - The guards passed: each clean record has its GBIF coordinates once
    (r2); each iNaturalist record of `effort_all` has the cell of the
    iNaturalist layer; no record of an effort input is a tiger record; each
    record is of 2006–2022.
- **Classes at 50 km (points 6 and 7):**

  | Gi* | hot | cold | not_significant | few_neighbours |
  |---|---|---|---|---|
  | `effort_inat` | 654 | 0 | 6,275 | 40 |
  | `effort_all` | 559 | 0 | 6,370 | 40 |
  | `tiger_obscured` | 200 | 0 | — | 40 |
  | `tiger_5km` | 52 | 0 | — | 40 |

  (— : not given for a tiger Gi\*, point 7.)
- **The comparison (point 7, s1):** 85 of the 200 `hot` cells of
  `tiger_obscured` are `hot` in `effort_inat` (0.425). 20 of the 52 `hot`
  cells of `tiger_5km` are `hot` in `effort_all` (0.385).
- **Rule L1 (`tiger_5km`, s2):** the `hot` cells by landscape complex:
  `central_india_eastern` 12, `western_ghats` 8, `northeast_hills` 4,
  `shivalik_gangetic` 0, `sundarbans` 0; outside the reserve polygons 28.
  The rows add up to 52, so no `hot` cell counts in two complexes.
- **QA bands (point 5; descriptive, no rule):**

  | Gi* | hot (queen) | cold (queen) | hot (75 km) | cold (75 km) | share of the 50 km hot cells that stay hot: queen / 75 km |
  |---|---|---|---|---|---|
  | `effort_inat` | 278 | 0 | 977 | 1,408 | 0.390 / 0.962 |
  | `effort_all` | 208 | 0 | 817 | 949 | 0.354 / 0.953 |
  | `tiger_obscured` | 106 | 0 | 289 | 0 | 0.480 / 0.910 |
  | `tiger_5km` | 17 | 0 | 110 | 0 | 0.327 / 1 |

  The shares of the `cold` cells are `NA`: no cell is `cold` at 50 km.
- **Stated plainly (facts of the run; no rule changes):**
  - At 50 km, no cell of an effort Gi\* is `cold`. Point 6 gave the
    smallest two-sided p of a cell below the expectation at 50 km (0.0129)
    and said that the result depends on the other p-values. At the 75 km
    QA band, the two effort Gi\* have 1,408 and 949 `cold` cells. The band
    stays 50 km (point 5).
  - The two effort inputs have the same number of records outside the
    model cells (429). The QA of task 16.5 counts the inputs again by a
    second path.
    *(2026-11-07, task 16.5: 354 of the 429 are the same records in both
    inputs; the other 75 of each input are different records. See "Result
    of STEP 16.3".)*
  - No cell of a tiger Gi\* is `cold` at any band, as point 6 said.
- **Outputs:** `data/processed/hot_effort_inat_cell02.csv`,
  `hot_tiger_obscured_cell02.csv`, `hot_effort_all_cell02.csv` and
  `hot_tiger_5km_cell02.csv` (6,969 rows each; written, read back and
  checked; gitignored); `outputs/tables/tbl_18_gistar.csv` (92 rows).
- **Seen from this run on:** the console text of STEP 16.1 (the table), by
  the author and the chat. No map was made.

**Result of STEP 16.2, the figures (task 16.4, `scripts/09`, run on the
project machine; console text sent on 2026-11-07; facts):**
- The hand-made case of STEP 16.2 passed (15 of 15), and the 12 checks
  before the write passed. STEP 16.2 took 0.1 minutes.
- **The files that the figure code read (k1 of task 16.2):** for `fig_04`
  and `fig_05`, the prediction layer, the grid layer, the reserve layer
  and the state layer; for `fig_06`, `hot_effort_inat_cell02.csv`, the
  grid layer, the reserve layer and the state layer; for the captions,
  five `tbl_16` tables, `tbl_18_gistar.csv` and the two GBIF DOI files.
  No other file. Of the reserve and state layers, only the geometry is
  drawn.
- **`fig_04` and `fig_05`:** 6,969 model cells; classes 5 to 1 with 1,394,
  1,394, 1,394, 1,394 and 1,393 cells; 32 hatched cells (76 hatch lines).
- **`fig_06`:** 654 `hot`, 0 `cold`, 6,275 `not_significant` and 40
  `few_neighbours` (the counts of `tbl_18_gistar.csv`).
- **Files:** `outputs/figures/fig_04_suitability_classes.png`,
  `fig_05_suitability_value.png` and `fig_06_effort_gistar.png`, each
  2,200 × 2,120 pixels (11 × 10.6 in at 200 dpi; the size read back from
  each file).
- **The caption values of the run:** the cell area 404–489 km² (on the WGS
  84 ellipsoid, over the model cells); 104 presence cells and 1,486
  background cells; the top-20 % overlaps 0.931 and 0.896; a mean test
  Boyce index of 0.668 and a mean test AUC of 0.749; 32 hatched cells; r1
  "agrees" (ρ 0.379, n 51, p 0.006); for `fig_06`, 1,486 input cells, 20
  neighbours for an inner cell, 40 cells with fewer than 8 neighbours,
  1,408 `cold` cells at the 75 km QA band (k-a), and the shares 39 %
  (queen) and 96 % (75 km); the two GBIF DOIs.
- **Stated plainly (facts of the run; no rule changes):**
  - Decision 25 point 5 item 1 and point 7 item 1 of this Decision give
    396–488 km². That range was the chat's arithmetic for India from 8° N
    to 37° N, not a value of the model cells. The model cells give
    404–489 km². The captions use the value of the run.
  - The titles, the subtitles and the captions are drafts of the chat (d1
    of task 16.2; printed under "DRAFT"). The narrative is the author's.
- **Seen from this run on:** the console text of STEP 16.2 (the author and
  the chat) and the three figures (the author).

**Result of STEP 16.3, the QA (task 16.5, `scripts/09`, run on the project
machine; console text sent on 2026-11-07; facts):**
- **113 of 113 rows pass** (`tbl_18_gistar_qa.csv`; 110 checks and 3
  information rows): test case 60 (the hand-made cases of STEPs 16.1, 16.2
  and 16.3: 26, 15 and 19), inputs 10, neighbours 3, gistar 8, permutation
  4, table 7, figures 10, publish 8, info 3. STEP 16.3 took 0.3 minutes.
- **The inputs again:** the value of each model cell in the four layers =
  the second path (0 of 6,969 cells differ in each layer); the r2 cell of
  each record of the two 5 km sets is a cell of its point in the clean
  layer (0 of 23,901 records of `effort_all` differ; 0 records of
  `tiger_5km`); `effort_inat` has the 1,486 background cells of
  `tbl_16_sdm_counts.csv` and no presence cell with no mammal record;
  `tiger_obscured` has the presence cells of the same table; no record of
  an effort input is a tiger record; each record is of 2006–2022.
- **The neighbours by all pairs:** each pair is there in both directions;
  at 50 km, 5,471 model cells have all 24 cells of their 5 × 5 block among
  the model cells, and each of them has 20 neighbours; the neighbour
  counts = `n_nb` of the four layers.
- **The Gi\* again:** for each Gi\* at 50 km, K, `n_nb`, `n_win` and the
  class of each cell = the layer (0 cells differ); G\*, `p_hot`, `p_cold`,
  `p_two` and `p_adj` agree (the largest relative difference is 4.81e-15).
- **The permutation check (q1):** for each Gi\*, 20 of 20 sample cells
  have the exact p inside the 99.9 % interval of 9,999 relabellings.
- **`tbl_18_gistar.csv` again:** its 92 rows are the rows of point 7 and
  t1 (none more, none fewer); each value = the second path (0 rows
  differ); the 36 tiger rows hold only the counts of point 7.
- **The figures:** the read record of STEP 16.2 (16 reads) holds only the
  files of the lists of k1, and no tiger Gi\* layer, other Gi\* layer, or
  occurrence or background layer. `fig_04` and `fig_05` read the
  prediction layer, the grid layer and the geometry of the reserve and
  state layers (Decision 25 point 4); `fig_06` read the `effort_inat` Gi\*
  layer, the grid layer and the same geometry. The code of STEP 16.2 uses
  no object of an earlier STEP (0 objects). No drawn table has a presence,
  background, record, tiger or occurrence word (6 tables). The drawn
  classes and the hatch = the second path and the prediction layer (0
  cells differ; 32 hatched cells). The legend and the subtitle of `fig_06`
  give the counts of the second path. The three PNG files have the names
  of g1 and 2,200 × 2,120 pixels.
- **The publish checks pass:** no file with "tiger" in its name under
  `outputs/` (0 of 71 files); no Gi\* layer under `outputs/`; the four
  layers under `data/processed/` (gitignored); the scans of
  `tbl_18_gistar.csv` and of the QA table.
- **Information (facts, not checks):**
  - The records that are not on a model cell: `effort_inat` 354 (part
    `uncert`) and 75 (part `obscured`); `effort_all` 354 (the iNaturalist
    dataset) and 75 (other datasets). By the guard of STEP 16.1, each
    iNaturalist record of `effort_all` is a record of part `uncert` with
    the same cell, so the two counts of 354 are the same records. The two
    sets of 75 are different records (different datasets). The same total
    of 429 is a fact of the data, not an error.
  - 14 records of `effort_all` have a point within `GISTAR_QA_EDGE_CELLS`
    of a cell edge; for each, the r2 cell is one of its two cells.
  - The distance between two cell centres nearest to the band: at 50 km,
    49.624 km inside and 54.584 km outside; at 75 km, 74.943 km inside and
    75.023 km outside (23 m from the band; Amendment 1 said 20–30 m).
- **Seen from this run on:** the console text of STEP 16.3 (the author and
  the chat) and `tbl_18_gistar_qa.csv` (the chat).

**Reason and sources:**
- **This project only (x1).** The author's direction of 2026-11-07.
  Proposal question 4 asks how much of the pattern of this project is
  effort.
- **One effort Gi\* for each observer group (a3, b1, C1-2).** A
  target-group background has the bias of the presences when its records
  come from the same observers (Phillips et al. 2009; Decision 23). The
  obscured set and `effort_inat` are both from iNaturalist. 273 of the 300
  records of the tiger 5 km set come from one dataset that is not
  iNaturalist (Decision 21), so its comparison uses the background of all
  datasets.
- **0/1 on the model cells (c1).** One unit rule for Stage 3. A count of
  records is skewed (one dataset gives 273 of the 300 records of the tiger
  5 km set). A 0/1 value gives the exact p of e1.
- **A fixed band of 50 km (d1).** Getis & Ord (1992) define the statistics
  by a distance band. On this grid, 50 km gives the same number of
  neighbours (20) at each latitude of India; 25 km gives 4.
- **At least 8 neighbours (k1).** "Features should have about eight
  neighbors each, especially if the values for the Input Field parameter
  value are skewed" (Esri, Hot Spot Analysis).
- **QA bands (q2).** A Gi\* result depends on the band. The QA bands show
  how much, with no rule (as Decision 22 c2).
- **The exact p (e1).**
  - The denominator of G\*_i is the standard deviation of a window sum
    under random relabelling. Under the same relabelling, K_i is
    hypergeometric, so its tail probability is the exact p. A permutation
    test of the same statistic gets nearer to it as the number of
    permutations increases.
  - At this sparsity the normal approximation is far off (point 6). For a
    variable that is not bell-shaped, a permutation p is preferred to the
    analytical one (Bivand, R-sig-Geo, 2024).
  - With permutations, the number of permutations sets the smallest p,
    and this limits what a correction for many tests can find (Anselin
    2023, §16.5). The exact p has no such limit.
  - Anselin & Li (2019) prefer a conditional permutation to an exact
    probability for the local join count. Their exact probability is the
    probability of one count, with the value of the cell fixed at 1. e1 is
    a tail probability under total relabelling, the null hypothesis of the
    denominator of G\*_i. The QA compares e1 with a permutation test at
    sample cells.
- **The false discovery rate (m1).** Benjamini & Hochberg (1995); for
  local statistics, Caldas de Castro & Singer (2006). Bivand (2024) calls it
  "a reasonable compromise". One level of q gives three classes in the
  figure.
- **A figure of the effort Gi\* (f1).** Proposal question 4 and §7.
- **Counts only for the obscured set (S-a); counts by landscape complex for
  the tiger 5 km set (s2, L1).** See point 7.
- **All years (w1).** The tiger sets have 21, 54 and 71 cells of 0.2°
  (obscured set) and 11, 11 and 26 cells of 1 km (5 km set) in the three
  windows (Decision 22).
- **Own code (g1).** e1 needs no package. Own code is also used for the
  paths (Decision 17) and the Boyce index (y1 of task 14.5).

**Judgement values:** 50 km (band); 8 (minimum neighbours; the Esri
guidance); 0.05 (q); queen and 75 km (QA bands). From earlier Decisions:
the 0.2° model cells (Decision 23); the sets (Decisions 21–23).

**Rejected:**
- *x2 — the Phase-1 form and comparison; x3 — no tiger Gi\*.*
- *a1 — the tiger 5 km set only; a2 — the obscured set only (the chat's
  recommendation).*
- *b2 as the only effort input; C1-1 — `effort_inat` for both comparisons
  (the chat's recommendation).*
- *c2 — the number of records as the value; c3 — all 7,450 cells.*
- *d2 — queen contiguity as the main rule; d3 — 100 km; d4 — a band from
  the data (a choice after a result). k2 — no minimum. q1 — no QA band.*
- *e2 — permutation p-values; e3 — the normal approximation.*
- *m2 — three levels (seven classes); m3 — no correction; m4 —
  Bonferroni.*
- *f2 — a table only; f3 — nothing published.*
- *s1 for both tiger Gi\* (the chat's recommendation); s3 — nothing; S-b —
  the Sundarbans count with "outside the reserve polygons"; S-c — s2 for
  both, with the link recorded.*
- *w2 — the effort Gi\* by time window. g2 — `sfdep`.*
- *Not offered: a Gi\* on the sampled cells only (near a ratio; Decision 23:
  no ratio).*

**Limitations:**
- A `hot` cell is a cluster of cells with records at about 20 km. It is not
  a cluster of tigers or of search effort.
- The tiger Gi\* cannot show a `cold` cell (point 6).
- The effort inputs are records, not search effort (Decision 22).
- A position of `effort_all` and `tiger_5km` can be up to 5 km from the
  true position; a record near a cell edge can be in the next cell.
- `tiger_5km` is in effect one dataset (273 of 300 records). Its Gi\* shows
  that dataset.
- The cells are not equal in area (396–488 km²), and the band is in km.
  Cells at the coast and the border have fewer neighbours, and the data
  has no record outside India.
- The exact p assumes random relabelling over the model cells. A
  large-scale trend (for example in effort) can make many cells
  significant for that reason only: "the p-values of the local statistic
  may be affected by the presence of global spatial autocorrelation"
  (Anselin 2023).
- The tests are dependent, because the windows overlap. Benjamini–Hochberg
  controls the false discovery rate under positive dependence (Benjamini &
  Yekutieli 2001; not read, see `references.md`); this is not checked here.
  With discrete p-values, the correction is conservative.
- 50 km and 8 are judgement values. The QA bands show the effect of the
  band; they do not test it.
- L1 uses the core polygons (Decision 4). A cell counts for a complex if
  one of its 1 km cells is in a reserve, and a cell can count for two
  complexes.

**Consequences:**
- `R/00_config.R`: a new block "Stage 3: Gi\* (Decision 26)" (`GISTAR_*`);
  a dated note in the Decision-23 block. No earlier value changes.
- **Task 16.2 (process choices, before code):** the STEP numbers of
  `scripts/09`; the cell centre (point 4); how a record of the 5 km sets
  gets its 0.2° cell (point 2: its coordinates in EPSG:4326, from the GBIF
  file or from the point converted from EPSG:7755); the layer names
  (`hot_`); the number and the slug of the statistics table; the slugs,
  the colours and the size of `fig_04`, `fig_05` and `fig_06`; where the
  caption drafts go; the checks of Decision 25 point 4 and of point 7 of
  this Decision; hand-made cases first.
- **Task 16.3 (STEP 16.1):** the four Gi\* at 50 km and at the two QA
  bands; the layers; the statistics table.
- **Task 16.4 (STEP 16.2):** `fig_04`, `fig_05` and `fig_06`, with the
  caption drafts.
- **Task 16.5 (STEP 16.3), QA:** hand-made cases (a small grid: the
  neighbours at a known band, K_i, G\*_i by hand, the exact p by a direct
  sum, a `cold` case, the Benjamini–Hochberg step, k1); the neighbour count
  of the inner cells (20); K_i, G\*_i and the classes again by a second
  path; the exact p against a permutation test at sample cells; the inputs
  again from the layers (the cell counts; no presence cell in an effort
  input); the publish checks (no tiger Gi\* file under `outputs/`, no file
  with "tiger" in its name, the scan of the table, only the tiger counts of
  point 7, the check of the `fig_06` code).
- **The time of Week 16:** two more Gi\* (`effort_all`, `tiger_5km`), the
  QA bands and `fig_06` add about 45–75 min to the estimate of 3.4–4.9 h
  (an estimate).
- `naming-conventions.md` §6: `fig_06` is reserved; `fig_07` is the next
  free number.
- `references.md`: a new section "Gi\* settings (Decision 26)".
- The pending item "[Week 18] Published layers" gets a dated note.
- Decision 23 point 8 and §5.5 get dated notes.
- *(2026-11-07: the process choices of task 16.2 are in the change log;
  Amendment 1 above changes point 4.)*

This closes the **[Week 15–16] Gi\* settings** pending item.

### Decision 27 — SDM-based resistance and the circuit-theory check: input, transform, grain, method and tool, pairs and phases, comparison and reading, published form
**Date:** 2026-11-14 (fixed **before** any resistance surface from the
suitability, any effective resistance, any current and any path on such a
surface — see "What was seen before this Decision")
**Choice:** Settings in `R/00_config.R` (a new block "Stage 3+:
SDM-based resistance and the circuit-theory check (Decision 27)" after the
Gi\* block; prefix `SDMRES_`). `scripts/10_check_sdm_connectivity.R`
applies them in Week 17 (s1 of task 17.2). Fork codes as raised and chosen
on 2026-11-14: a2 with k1, b3, c1, d3 with t1 (reading R1), e1 and e3 in
two phases (reading R2), f1, g3 with F2, the author's statement h1; the
sub-forks P1b, P2c, Z1 and P3a. *(Earlier Decisions
use some of the same letters. Write the Decision with the code, for
example "Decision 27 a2".)*

**Aim.** This closes the pending item raised on 2026-09-26 with Decision
14 (F1): a resistance surface from the suitability of Decision 25, a
circuit-theory run between the reserves, least-cost paths on the same
surface, and a comparison with the Stage-2 least-cost paths.
- It is a check in the form of the national method (Qureshi et al. 2014;
  Jhala et al. 2021), not a copy of it. The national input is an occupancy
  probability Ψ from sign surveys with a detection model, on 10 × 10 km
  grids. The input here is a relative suitability from presence and
  background records, at 0.2° (Decisions 23 and 25).
- No surface of this project is validated with movement data. "Agrees" or
  "differs" (point 7) compares two models.

**Fixed by earlier Decisions (not forks; stated here so that the record is
complete):**
- The suitability: the prediction of Decision 25
  (`sdm_prediction_cell02.csv`: 6,969 model cells; cloglog with clamping;
  `rank` with a tie to the lower cell id; 32 cells outside the training
  range). The 481 other cells of the grid have no value (Decision 23 point
  3).
- The Stage-2 side: the baseline surface (Decisions 14–16); the 106 pairs
  of Decision 17 point 1 (97 not contiguous, 9 contiguous); the baseline
  paths and their costs (`lcp_reserve_network_7755.gpkg`, layer
  `baseline`, field `cost_rkm`); the comparison metric of Decision 18.
- The cells of a reserve at 0.2°: the centre rule of Decision 25 h1.
- The distance between two 0.2° cells: on the sphere, between the centres
  in longitude and latitude (Decision 26 Amendment 1 and p1 of task 16.2;
  `GISTAR_EARTH_RADIUS_KM`).
- Publication: no layer before the rule of the pending item "Published
  layers" (Week 19); a modelled path or crossing at a 10 km cell at most
  in a committed table (sensitive-data policy §3; Decision 20 point 7);
  the tier of the model output (T1; Decision 25 point 4).

1. **Input (a2, k1).**
   - x = the percentile rank of the cloglog value over the 6,969 model
     cells: x = (n − `rank`) / (n − 1), with n = 6,969 and `rank` from
     `sdm_prediction_cell02.csv` (Decision 25 point 3). x = 1 for the
     highest value and 0 for the lowest.
   - This changes the literal text of the pending item ("1 −
     suitability"): the input is the rank of the value, not the value.
   - **The 32 cells outside the training range (k1)** keep their clamped
     value and its rank, as in the figures and the reserve check (Decision
     25 b2). Reported (counts only): for each surface and phase, the number
     of these cells that the paths cross and the number of paths that
     cross one or more of them.
2. **Transform and range (b3).**
   - The range is 1 to 100 (`SDMRES_R_MIN`, `SDMRES_R_MAX`), as in Stage 2
     (Decision 14): R = 1 at x = 1 and R = 100 at x = 0.
   - **Main surface, `main` (b1):** R = 1 + 99 × (1 − x). The linear form
     of the national method (1 − Ψ).
   - **Variant, `negexp8` (b2):** R = 100 − 99 × (1 − exp(−c × x)) / (1 −
     exp(−c)), with c = 8 (`SDMRES_NEGEXP_C`). Arithmetic, not a result:
     R is about 45.5 at x = 0.1, 21.0 at x = 0.2 and 2.8 at x = 0.5.
   - The variant is compared with the main surface by the rule of point 7
     (label "robust" or "sensitive").
3. **Grain and graph (c1).**
   - **Nodes:** the 6,969 model cells. The 481 other cells are not nodes.
   - **Links:** each model cell to each of its 8 neighbours (rook and
     diagonal) that is a model cell. A diagonal link needs no other cell.
   - **Link resistance** (resistance-km) = d × (R_i + R_j) / 2, with d the
     distance between the two cell centres on the sphere in km. This is
     the rule of Decision 17 point 3 for orthogonal and diagonal steps. The
     conductance of a link is 1 / its resistance.
   - A path cost and an effective resistance are in resistance-km. They
     are not on the scale of the Stage-2 costs; point 7 compares ranks.
   - **The cells of a reserve:** the model cells that hold the centre of
     one or more complete-case 1 km cells of the reserve polygon
     (Decision 25 h1; `SDM_RESERVE_CELL_RULE`). Each of the 56 reserves
     with a polygon has one or more (STEP 15.2).
   - **Contiguous at 0.2°:** a pair whose two reserves share a model cell.
     Effective resistance 0, path cost 0, no path. Counted; out of the
     comparisons of point 7.
   - **No path:** a pair with no route through model cells (a gap of cells
     that are not model cells). Effective resistance `Inf`, no path.
     Counted; out of point 7; ranked last in point 8.
4. **Method (d3; Z1).** On each surface:
   - **Circuit theory.** For a pair (A, B), the cells of A are joined into
     one node and the cells of B into one node, for that pair only (the
     focal regions of Circuitscape). 1 A goes in at A; B is the ground. The
     effective resistance of the pair is the voltage at A. The cells of
     the other reserves are ordinary nodes.
   - **Current (Z1).** The current of a cell for a pair is half the sum of
     the absolute currents of its links (the node current of
     Circuitscape). The cells of A and B get 0 for that pair (the
     Circuitscape option `set_focal_node_currents_to_zero`). The total
     current of a phase is the sum over its pairs (1 A each).
   - **Least-cost path.** Dijkstra on the same graph, with the link
     resistances as weights, from all cells of A to the first cell of B
     that it reaches (edge to edge, as Decision 17 point 6). A tie goes to
     the lowest vertex id, as in `lcp_search()`. The line runs through the
     cell centres in EPSG:7755.
   - **Redundancy (descriptive).** For each pair: the path cost divided by
     the effective resistance (1 or more; a higher value shows more
     parallel routes; Dickson et al. 2019; *the citation corrected from
     McRae et al. 2008 on 2026-12-02, task 21.5*).
5. **Tool and checks (t1; reading R1).**
   - Own R code: a sparse graph Laplacian (`Matrix`), one solve for each
     pair; `igraph` for the paths. No new package and no Julia.
   - **Checks before any real run** (hand-made cases first; a failure
     stops the script):
     - (i) circuits with exact values: two resistors in series, two in
       parallel, a bridge circuit, and a region joined into one node;
     - (ii) `gdistance::commuteDistance` on a small projected grid with
       point nodes: the effective resistance of the own code × the volume
       of the graph against the gdistance value (relative difference ≤
       1e-6, the limit of Decision 17 point 4);
     - (iii) each path cost again from the cell values (as `lcp_search()`
       does).
6. **Pairs and phases (e1, e3; reading R2; P1b).**
   - **Phase 1 (e1):** the 106 pairs of Decision 17, on both surfaces.
     Point 7, the counts of point 1, and the two figures of point 10.
   - **Phase 2 (e3, P1b):** all pairs of the 56 reserves with a polygon,
     1,540 pairs, on both surfaces (the chat's reading of P1b, 2026-11-14):
     on each surface, the effective resistance of each pair, one total
     current, and a least-cost path for each pair. Phase 2 runs after the
     QA of phase 1 passes, with its own STEP and its own QA (switch
     `RUN_PHASE2`, w1 of task 17.2). Point 8 reads it.
   - Pilibhit and Dholpur-Karauli are out (no polygon; Decision 17 G1).
   - *(Task 17.6b, 2026-11-14, the author's reading R5 and choice F2a: a
     phase-2 pair goes from the lower `unit_id` to the higher one, so the
     1,540 pairs are choose(56, 2) in that order (`p2_id`). The columns
     `decision17` and `pair_id_decision17` link a pair to its pair of
     Decision 17, in either direction. Phase 2 uses `circ_run_pairs()`,
     with the checks of STEP 17.2 for each pair; STEP 17.2 does not
     change. F2a is a process choice of task 17.6b, not the F2 of point
     10.)*
7. **Phase 1 against the Stage-2 paths (f1).**
   - **Pairs compared:** the 97 pairs that are not contiguous in Decision
     17, less the pairs that are contiguous at 0.2° and the pairs with no
     path (point 3). The counts are reported.
   - **Labelled comparison: the `main` paths against the Stage-2 baseline
     paths.** The rule of Decision 18, with one change (the route
     distance):
     - **Route:** the overlap of Decision 18 point 2 (min of share A and
       share B) at d = 20 km (`SDMRES_COMPARE_ROUTE_D_KM`; about one 0.2°
       cell); material if below 0.5. Descriptive columns at 5, 10, 20 and
       40 km.
     - **Cost rank:** the percentile rank of the `main` path cost and of
       the Stage-2 `cost_rkm` among the compared pairs (ties at the
       average rank); material if the change is 0.25 or more. The Spearman
       ρ of the two costs.
     - **Material pair:** a material route or a material rank.
     - **Label:** "agrees" if 20 % of the compared pairs or fewer are
       material and ρ ≥ 0.9; otherwise "differs".
   - **Variant:** the `negexp8` paths against the `main` paths, by the
     same rule, over the pairs compared on both: "robust" or "sensitive".
   - **Descriptive (no label), for `main` and for `negexp8`:**
     - the Spearman ρ of the effective resistance and the Stage-2
       `cost_rkm`; the partial Spearman ρ given `gap_km` (the Pearson
       partial correlation of the ranks);
     - the redundancy of point 4 for each pair;
     - for each Stage-2 baseline path: the share of its length inside the
       top 20 % of the model cells by the phase-1 total current of the
       surface (1,394 cells, `SDMRES_TOP_CURRENT_SHARE`; a tie to the
       lower cell id), with the cells as polygons in EPSG:7755.
   - *(Task 17.5, 2026-11-14, the author's reading R4: the per-pair table
     has a row for each of the 97 Stage-2 baseline paths on each surface;
     a pair that is not compared has NA in the columns of Decision 18;
     the summary values, the descriptive values too, use the compared
     pairs. TB1: the summary is a sixth table, as
     `tbl_12_lcp_variant_summary.csv`.)*
   - *(Task 17.6, 2026-11-14, the author's choice NT1, after the first QA
     run: before a rank or a Spearman ρ of this point, the values are
     rounded to 12 significant digits (`SDMRES_RANK_SIGNIF`). Two values
     that are equal in exact arithmetic but differ in the last bits of the
     floating-point number (for example the same route summed in the other
     direction) are then a tie at the average rank, as the rule says. The
     first run of STEP 17.3 ranked them as two values.)*
8. **Phase 2 and the pair rule of Decision 17 (P2c).** On the `main`
   surface:
   - **Share:** the share of the 106 pairs of Decision 17 among the 106
     pairs with the lowest effective resistance of the 1,540. A tie goes to
     the lower `from_unit_id`, then the lower `to_unit_id` (from < to). A
     pair contiguous at 0.2° (0) is among the lowest; a pair with no path
     is last.
   - **Count:** the number of the 56 reserves whose partner of lowest
     effective resistance is not a pair of Decision 17 (ties as above).
   - **Label:** "agrees" if the share is 2/3 or more
     (`SDMRES_PAIRRULE_MIN_SHARE`; the limit of Decisions 19 and 20);
     otherwise "differs".
   - For `negexp8`: the same share and count, with no label. For the
     phase-2 paths: counts and lengths only (no comparison; Stage 2 has no
     path for 1,434 of the 1,540 pairs).
   - *(Task 17.6b, 2026-11-14, the author's reading R6: the rank uses the
     effective resistance rounded to 12 significant digits
     (`SDMRES_RANK_SIGNIF`; NT1 of task 17.6), then the tie rule above.)*
9. **The current of `fig_07` (P3a).** The phase-1 total current of the
   `main` surface (`SDMRES_FIG07_PHASE` = `"phase1"`): the phase-1 pairs
   with a path at 0.2°. The phase-2 total currents go into
   a table as statistics only. *(The author chose P3a on 2026-11-14 in a
   later reply, before any surface; the first reply did not answer P3.
   Decision 17 has a sub-fork P3 too: write "Decision 27 P3a".)*
   *(Text corrected 2026-11-14, task 17.5 (D1): the first text said "the
   97 pairs whose Stage-2 paths the figure draws". The current comes from
   the 94 pairs with a path at 0.2°; the 3 pairs that are contiguous at
   0.2° carry no current (point 3). The figure draws the 97 Stage-2
   baseline paths. No change to the code.)*
10. **Published form (g3, F2).**
    - **No layer.** The surfaces, the currents, the effective resistances
      by cell and the paths stay under `data/processed/` (gitignored)
      before the rule of the pending item "Published layers" (Week 19). A
      current layer waits for the same rule.
      *(2026-11-26: the rule is Decision 29 points 1, 7 and 8: the
      class of the phase-1 current of `fig_07` and the phase-1 paths of
      `main` of `fig_08`; no other layer.)*
    - **Tables `tbl_19_*`** (slugs: n1 of task 17.2): counts, statistics
      and pair rows with reserve names; no position
      (`assert_publishable_table()` with no prefix); no cell id. *(Task
      17.5, TB1: a sixth slug, `sdmres_compare_summary`.)* *(Task 17.6b,
      T2a: two more slugs, `sdmres_phase2_summary` and
      `sdmres_phase2_qa`; `sdmres_phase2` was in n1.)*
    - **`fig_07`:** the total current of point 9 on the `main` surface, on
      the 0.2° model cells, in five classes of equal count by rank (as
      Decision 25 c1; no value in the legend), with the 97 Stage-2
      baseline paths as lines.
    - **`fig_08` (F2):** the 94 phase-1 paths of the `main` surface (the
      compared pairs of point 7) and the 97 Stage-2 baseline paths, as
      lines in two styles, on a plain background. *(Text corrected
      2026-11-14, task 17.5 (D2; the author's reading R3): the first text
      said "the 97 phase-1 paths of the `main` surface"; the 3 pairs that
      are contiguous at 0.2° have no path (point 3). Their 3 Stage-2 paths
      keep the normal style; the caption gives the count and the
      reason.)*
    - **Both:** national scale; the reserve outlines and the state lines;
      the hatch of the 32 cells (Decision 25 point 6); no point and no
      presence or background mark; each path labelled as modelled, not
      observed (policy §3). The figure code reads no presence or
      background field (as Decision 25 point 4). The captions are drafts
      (the narrative is the author's). Caption items: modelled routes, not
      observed movement; relative suitability as a rank, not occupancy and
      not Ψ; the transform; the 0.2° grain; the effort caveat (proposal
      §7); India only; the label of point 7; the data sources.

**What was seen before this Decision (pre-registration, stated plainly):**
- **In the documents (the author and the chat):** the Stage-2 and
  Stage-3 results as the documents quote them, for example the path cost
  median (577.3 resistance-km), the class breaks of the prediction and 55
  of the 56 reserve values above the median of the model cells.
- **By the author (h1, stated on 2026-11-14):** no surface, current or
  path from the suitability was looked at (none exists). The author has
  seen `fig_03` (the Stage-2 paths) and `fig_04` and `fig_05` (the
  suitability). So where a path on the suitability surface goes is partly
  foreseeable.
- **By the chat that drafted this Decision:** the documents; the blocks of
  `R/00_config.R`, `R/00_functions_io.R`, `R/00_functions_sensitive.R` and
  the engine of `R/00_functions_lcp.R`; the outline of the other code; the
  committed tables `tbl_12_reserve_pairs.csv` (the gaps: 5 of the 97 pairs
  that are not contiguous are below 20 km), `tbl_12_lcp_variant_summary.csv`,
  `tbl_16_sdm_prediction.csv` (the class breaks) and
  `tbl_17_reserve_suitability.csv` (the cell counts: 18 of the 56 reserves
  use fewer than 450 valued 1 km cells; the console also showed the value
  of one reserve); the literature. No data file, no figure and no map.
- **Not computed by anyone:** a resistance surface from the suitability, an
  effective resistance, a current, a path on such a surface, the number of
  pairs that are contiguous at 0.2°.
- **The choices.** The chat gave one recommended option for each fork and
  sub-fork. The author took it for each but four: e1 and e3 in two phases
  (the chat recommended e1), g3 (g2), P1b (P1a) and F2 (F1). The author
  confirmed the readings R1 ("t1 with some validation") and R2 ("e1 and e3
  in two phases"). The reading of P1b (phase 2 on both surfaces) is the
  chat's, stated in its reply of 2026-11-14. The author chose P3a in a
  later reply on the same day, before any surface.

**Result of STEP 17.1 (task 17.3, `scripts/10_check_sdm_connectivity.R`,
run on the project machine; console text sent on 2026-11-14; facts, not a
reading):**
- The guards: 49 checks pass. The hand-made case of STEP 17.1 passes (20
  of 20).
- **The surfaces (points 1 and 2):** `resist_sdm_main_cell02.csv` and
  `resist_sdm_negexp8_cell02.csv`, 6,969 rows each; written, read back and
  checked (gitignored).
  - `main`: R from 1 to 100; quartiles 25.75, 50.5 and 75.25; mean 50.5
    (the arithmetic of a rank input).
  - `negexp8`: R from 1 to 100; quartiles 1.212, 2.781 and 14.37; mean
    13.35.
  - The 32 cells outside the training range (k1): R from 1.298 to 99.99 on
    `main` (1.001 to 99.89 on `negexp8`). They are near both ends of the
    rank.
- **The graph (point 3):** 6,969 nodes; 26,844 links (13,507 rook, 13,337
  diagonal). Link length on the sphere 18.15 to 31.33 km (median 22.24 km,
  the north-south step). Link resistance (resistance-km): `main` 20.81 to
  2,969 (median 1,259); `negexp8` 19.01 to 2,874 (median 90.48).
  - 5 connected sets: one of 6,958 cells and 4 sets with 11 cells in total
    (one cell has no link). No reserve has cells in two or more sets. Where
    the 11 cells are was not checked (the console gives no position).
- **The cells of the reserves:** each of the 56 reserves with a polygon has
  2 to 17 model cells (median 6; no reserve has one cell). 34 model cells
  are cells of two or more reserves. The 1 km counts agree with
  `tbl_17_reserve_suitability.csv` for each reserve (42,713 in model cells,
  1,564 in other cells).
- **The phase-1 pairs (point 3):** the 9 contiguous pairs of Decision 17
  are also contiguous at 0.2°. Of the 97 other pairs, 3 are contiguous at
  0.2° and none has no path: **94 pairs to compare** (point 7).
- `tbl_19_sdmres_surface.csv`: 52 rows.
- **Seen from this run on:** the console text of STEP 17.1 (statistics
  only), by the author and the chat. No effective resistance, current or
  path exists yet; no map was made.

**Result of STEP 17.2 (task 17.4, `scripts/10`, run on the project machine;
console text sent on 2026-11-14; facts, not a reading):**
- STEP 17.1 ran again and gave the same table.
- **The checks of point 5:** (i) and the hand-made paths, 22 of 22; (ii)
  `gdistance::commuteDistance()`, 3 of 3 (largest relative difference
  1.7e-15); (iii) and the checks of each pair passed for each of the 94
  pairs on each surface (1 A out of the first reserve; the path cost again
  from the cells; the path cost not below the effective resistance; the
  path from one reserve to the other).
- **Pairs:** 94 solved on each surface; the 12 pairs contiguous at 0.2°
  get 0 and no path; no pair has no path.
- **`main`** (resistance-km; median, then the range): effective resistance
  166.1 (20.05 to 1,015); path cost 1,867 (130.7 to 22,750); redundancy
  (path cost / effective resistance) 12.32 (4.10 to 46.04); path length
  140.8 km (21.89 to 607.5).
- **`negexp8`:** effective resistance 12.55 (3.689 to 233.2); path cost
  166.8 (23.31 to 5,508); redundancy 13.79 (4.259 to 48.82); path length
  132.3 km (21.75 to 1,050).
- **Hatched cells (k1):** on each surface, 2 paths cross a hatched cell,
  and the two paths cross the same 1 cell.
- **The total current of phase 1:** 6,956 of the 6,969 model cells carry
  current. 13 do not: the 11 cells outside the largest connected set, and
  2 more (the cause was not checked). The largest cell current is 3.808 on
  `main` and 1.995 on `negexp8` (in units of the 1 A of each pair).
- **Files:** the paths (`lcp_sdm_network_7755.gpkg`, layers `main_phase1`
  and `negexp8_phase1`, 106 features each); the two current files (6,969
  rows each); `tbl_19_sdmres_pairs.csv` (212 rows).
- **Seen from this run on:** the console text of STEP 17.2 (statistics
  only), by the author and the chat. `tbl_19_sdmres_pairs.csv` holds the
  values by pair, with the reserve names; the chat has not read its rows.
  No map was made. The comparison of point 7 is not computed.

**Result of STEP 17.3 (task 17.5, `scripts/10`, run on the project machine;
the console text and the two figures sent on 2026-11-14; facts, not a
reading):**
- STEPs 17.1 and 17.2 ran again and gave the same console text and the
  same tables.
- **The checks:** the settings of task 17.5, 10 of 10; the hand-made cases
  15 of 15 (the comparison, with the test against
  `lcp_compare_variant()`), 15 of 15 (the figure helpers of STEP 16.2) and
  6 of 6 (the frame); the guards of the Stage-2 layer, of the pairs and of
  the top cells; the 13 checks of the figures.
- **The pairs (point 7):** 97 Stage-2 baseline paths; 94 compared; 3
  contiguous at 0.2°; none with no path.
- **`main` against the Stage-2 baseline paths (labelled):** material route
  29 of 94 (0.3085), material rank 25 (0.2660), material pair 46
  (0.4894); Spearman ρ of the path costs 0.7583; median route overlap at
  20 km 0.7109. **Label: "differs"** (0.4894 is above 0.20 and 0.7583 is
  below 0.9).
- **`negexp8` against `main` (labelled):** material route 26 of 94
  (0.2766), material rank 6 (0.0638), material pair 29 (0.3085); ρ
  0.8867; median route overlap 0.9168. **Label: "sensitive"** (0.3085 is
  above 0.20 and 0.8867 is below 0.9).
- **Descriptive (no label), `main` and then `negexp8`:** the Spearman ρ of
  the effective resistance and the Stage-2 `cost_rkm` 0.5701 and 0.6385;
  the partial ρ given `gap_km` 0.3461 and 0.4049; the median redundancy
  12.32 and 13.79; the median share of a Stage-2 path inside the top
  20 % of the cells by the current (1,394 cells) 0.9369 and 0.9169.
- **Files:** `tbl_19_sdmres_compare.csv` (194 rows: 97 Stage-2 paths × 2
  surfaces) and `tbl_19_sdmres_compare_summary.csv` (2 rows);
  `fig_07_sdm_current.png` and `fig_08_sdm_paths.png`, 2,200 × 2,120
  pixels each. `fig_07`: classes of 1,394 cells (four) and 1,393 cells; 13
  cells carry no current (in the lowest class); 32 hatched cells. The
  caption drafts were printed under "DRAFT". STEP 17.3 took 0.5 min.
- **Seen from this run on:** the console text of STEPs 17.1–17.3 and the
  two figures, by the author and the chat (the author sent the two PNG
  files to the chat). The chat has not read the rows of
  `tbl_19_sdmres_compare.csv`.
- *(Run again 2026-11-14 with NT1 (task 17.6): the ranks and the ρ of
  point 7 now use the values rounded to 12 significant digits. The
  rounding made 1 tie in the `main` costs and 2 in the `negexp8`
  comparison (1 in its reference cost, 1 in its cost). 6 rows of
  `tbl_19_sdmres_compare.csv` and the two ρ of the path costs in
  `tbl_19_sdmres_compare_summary.csv` changed; the change of a ρ is
  below 5e-5 (the console gives 0.7583 and 0.8867 as above). The labels,
  the material counts, the other values above and the two figures (the
  PNG files are the same) do not change.)*

**Result of STEP 17.4 (task 17.6, `scripts/10`, run on the project machine;
console text sent on 2026-11-14; facts, not a reading):**
- **The first run** stopped at the QA: 4 of 191 checks failed, all in the
  comparison (the ranks and the summary). The cause: two SDM path costs
  that are equal in exact arithmetic differed in the last bits in memory
  (smallest relative gap 1.34e-16). STEP 17.3 ranked them as two values;
  the CSV, with 15 significant digits, holds them as one value, so the QA
  gave them the average rank. Effect: the rank of 2 pairs on each
  surface by 0.00538; no material flag; ρ by less than 5e-5. The
  author's choice NT1 (point 7, the dated note): the ranks and the ρ use
  the values rounded to 12 significant digits.
- **The run with NT1:** 196 of 196 checks pass (103 hand-made checks of
  STEPs 17.1–17.4, 89 checks of the second path and 4 information rows).
  STEP 17.4 took 1.8 min.
  - **Surfaces and graph:** x and R again from the rank (largest relative
    difference 9.2e-15); the 26,844 links by `terra::adjacent()` = the
    links of STEP 17.1; 5 connected sets; the items of
    `tbl_19_sdmres_surface.csv` again.
  - **Reserves and pairs:** the model cells of each of the 56 reserves by
    `terra::rasterize()` = the cells of STEP 17.1; the 1 km counts =
    `tbl_17_reserve_suitability.csv`; the status of the 106 pairs again.
  - **Circuit and current (QE1):** each conjugate-gradient solve converged
    (at most 578 iterations on `main`, 607 on `negexp8`); the effective
    resistance of the 94 pairs on each surface = the table (largest
    relative difference 5.6e-13); the same with the two reserves swapped;
    the energy = the effective resistance; the total current = the
    current files (largest difference 2.05e-12 of the largest current).
  - **Paths (QP1):** the cost of the second search = the table for the 94
    pairs on each surface (largest relative difference 5.9e-15); the 94
    written lines on each surface again from their cells; the second
    search gave the same path for 94 of 94 pairs on each surface.
  - **Comparison (QO1):** the overlaps by points within 0.0057 of the
    table (limit 0.02); no material route differs by points (1 pair on
    `main` and 2 on `negexp8` are within 0.02 of the limit 0.5); the
    shares in the top cells within 0.0022; the ranks, the flags, the
    summary and the two labels again ("differs", "sensitive"); each tie
    of the rounding joins values that differ by 3.2e-16 or less.
  - **Figures and publish (QF):** the two PNG files 2,200 × 2,120 pixels;
    the classes of `fig_07` again; the four `tbl_19` tables pass
    `assert_publishable_table()`; 0 of 79 files under `outputs/` with
    "tiger" in the name; no layer of Decision 27 under `outputs/`; the QA
    table holds no cell id and no reserve name.
- **File:** `tbl_19_sdmres_qa.csv` (196 rows).
- **Seen from this run on:** the console text of STEPs 17.3 and 17.4 and
  the counts of the diagnosis, by the author and the chat. The chat has
  not read a row of a `tbl_19` table.

**Result of STEP 17.5 (task 17.6b, `scripts/10` with `RUN_PHASE2 =
TRUE`, run on the project machine; console text of STEP 17.5 sent on
2026-11-15; facts, not a reading):**
- STEPs 17.1–17.4 ran first. After the run, `git status --short` showed
  no change in their tables and figures (only the three code files of
  task 17.6b and the three new tables).
- **The checks:** the hand-made case of STEP 17.5, 9 of 9; the checks of
  STEP 17.2 for each of the 1,528 solved pairs on each surface (1 A out
  of the first reserve; the path cost again from the cells; the path
  cost not below the effective resistance; the path from one reserve to
  the other).
- **The pairs (point 6; R5):** 1,540 pairs of the 56 reserves; 106 pairs
  of Decision 17 (none from the higher `unit_id` to the lower one); 12
  contiguous at 0.2° (all pairs of Decision 17: the 12 of STEP 17.1); no
  pair with no path; **1,528 solved** on each surface.
- **Point 8 on `main` (labelled):** 51 of the 106 pairs with the lowest
  effective resistance are pairs of Decision 17: **share 0.4811**. The 12
  pairs contiguous at 0.2° (effective resistance 0) are among the 106;
  so 39 of the other 94 are pairs of Decision 17 (arithmetic from the
  counts). For 2 of the 56 reserves, the partner of lowest effective
  resistance is not a pair of Decision 17. **Label: "differs"** (0.4811
  is below 2/3).
- **Point 8 on `negexp8` (no label):** 61 of 106 (share 0.5755); 2
  reserves.
- **The rounding (NT1; R6):** no tie of the effective resistance on
  either surface.
- **`main`** (the 1,528 solved pairs; median, then the range):
  effective resistance 661.9 resistance-km (20.05 to 5,361; quartiles
  387.4 and 3,467); path length 1,418 km (21.89 to 3,784); redundancy
  22.77.
- **`negexp8`:** effective resistance 72.85 (3.689 to 767.1; quartiles
  32.95 and 558.2); path length 1,253 km (21.75 to 3,573); redundancy
  24.61.
- **Hatched cells (k1):** on `main`, 5 paths cross a hatched cell (1 cell
  in total); on `negexp8`, 39 paths (3 cells).
- **The total current of phase 2** (1,528 A on each surface): 6,956 of
  the 6,969 model cells carry current; 13 do not (phase 1: also 13;
  whether they are the same cells was not checked). The largest cell
  current is 288.3 on `main` and 300.45 on `negexp8`; the median 12.66
  and 11.78 (in units of the 1 A of each pair).
- **QA of phase 2 (Q2a): 62 of 62** — 30 hand-made checks (9 of STEP
  17.5; 21 of the engines of STEP 17.4), 29 checks and 3 information
  rows.
  - **Pairs:** the 1,540 pairs once, in the order of R5; the link to the
    106 pairs of Decision 17; the status of each pair from the second
    path of STEP 17.4 = the table.
  - **The pairs of Decision 17 against phase 1:** the status, the
    effective resistance and the cost = the phase-1 table (largest
    relative difference 0 on each surface); their current = the phase-1
    current file (largest difference 1.28e-15 and 2.45e-15 of the largest
    current).
  - **Sample:** 100 of the 1,434 other pairs with a path on each surface
    (equal steps over the pair order; no seed). The conjugate-gradient
    solve of STEP 17.4 (at most 577 iterations on `main`, 607 on
    `negexp8`) and the own search = the table (largest relative
    difference of the effective resistance 2.83e-12 and 3.85e-12; of the
    cost 2.83e-15 and 4.18e-15).
  - **Paths:** each of the 1,540 written lines on each surface again
    from its cells.
  - **Point 8 again** from the table on disk (ranks by pairwise counts):
    the ranks, `in_lowest`, the lowest partner of each reserve, the share
    and the count, the label "differs".
  - **Summary and publish:** the items of the summary again from the
    files; the two tables pass `assert_publishable_table()` (no cell id);
    0 of 81 files under `outputs/` with "tiger" in the name; no layer of
    Decision 27 under `outputs/`; the QA table holds no cell id and no
    reserve name.
- **Files:** the layers `main_phase2` and `negexp8_phase2` of
  `lcp_sdm_network_7755.gpkg` (1,540 features each); the two phase-2
  current files (6,969 rows each); `tbl_19_sdmres_phase2.csv` (3,080
  rows), `tbl_19_sdmres_phase2_summary.csv` (48 rows) and
  `tbl_19_sdmres_phase2_qa.csv` (62 rows). STEP 17.5 took 2.6 min (the
  solves 0.7 min on each surface).
- **Seen from this run on:** the console text of STEP 17.5 (counts and
  statistics), by the author and the chat. The chat has not read a row
  of a `tbl_19` table. No map of phase 2 was made.

**Reason and sources:**
- **The national method.** The national report modelled occupancy on
  9,309 grids of 10 × 10 km, made the cost surface as 1 − Ψ, made
  least-cost paths with PATHMATRIX (corridors buffered by 1.5 km) and used
  Circuitscape, with the core areas of the tiger reserves as sources. The
  chapter does not state the scaling, the values for non-forest, the cell
  size or the Circuitscape mode, and it describes no validation of the
  corridors (Qureshi et al. 2014, "Materials and Methods"). Jhala et al.
  (2021) state the resistance as 1 − Ψ and the corridors between the
  reserves as modelled by circuit theory in Circuitscape. In central India
  the same method gave non-forest cells a higher cost, and the genetic
  distances agreed better with the linkage costs than with straight-line
  distance (Yumnam et al. 2014).
- **The rank as the input (a2).** The value is relative, not a
  probability of presence (Decision 25). The Maxent output types are
  monotonically related (Phillips 2017, as Decision 25 a1 quotes), so a
  rank is the same with each type. A linear transform of the cloglog value
  would use its scale as a measure; Decision 25 c2 rejected that use for
  the legend. With a2 the main surface spreads R evenly from 1 to 100.
- **The hatched cells (k1).** As Decision 25 b2: the flag removes no cell.
- **Two transforms (b3).** The main surface keeps the national form.
  Keeley et al. (2016) recommend a negative exponential function for the
  corridors of long-distance movers: then larger parts of the landscape
  have a low resistance. The function R = 100 − 99 × (1 − exp(−c × h)) /
  (1 − exp(−c)) is the form that citing studies give for it (a puma study
  of the USDA Forest Service with c = 4 and c = 8; Wright et al. 2021 with
  c = 1 to 32); c = 8 gave the best fit for wolverine dispersal (Carroll
  et al. 2020). Decision 14 left the transform to this check.
- **The 0.2° grain (c1).** The information is at 0.2°. On the 1 km frame
  each 0.2° block is uniform, so a route inside a block would follow the
  geometry and the ties, not the data. 0.2° is about two times the
  national 10 km grid. The link rule is the rule of Decision 17; the
  distance on the sphere is the rule of Decision 26 Amendment 1.
- **Both methods (d3).** Circuit theory is the national tool. In one test
  with telemetry, circuit theory predicted dispersal paths better, and
  cost-distance predicted migration paths a little better (McClure et al.
  2016). The ratio of the least-cost distance to the effective resistance
  is a measure of redundancy (Dickson et al. 2019; *the citation corrected
  on 2026-12-02, task 21.5: the text said "McRae et al. 2008, as a review
  of the circuit-theory literature gives it"; the review cites no source
  for the ratio*).
- **Zero current in the two reserves of a pair (Z1).** Each of the two is
  one node with the full 1 A, so its cells would show a high current by
  construction. Circuitscape has the same option.
- **Own code (t1).** The graph has 6,969 nodes, so a solve for each pair
  is small. Own code keeps each rule in the code, as the path engine
  (Decision 17) and the Gi\* (Decision 26) do. `gdistance` takes points
  only (the commute time: the resistance distance × the volume of the
  graph; Fouss et al. 2007, Chandra et al. 1996, as its help page gives
  them), so it is a check, not the engine. Circuitscape.jl needs Julia
  outside `renv` (the R interface `circuitscaper` 0.1.0 needs Julia 1.9 or
  later, Circuitscape.jl and Omniscape.jl).
- **Two phases (e1, e3).** Phase 1 uses the pairs that have a Stage-2
  path. Phase 2 tests the pair rule of Decision 17, which uses geometry
  only (Limitations, "The network comes from geometry rules").
- **The comparison (f1).** The rule of Decision 18 keeps one yardstick. d
  = 20 km: a path at 0.2° runs through cell centres about 20 km apart, so
  at 5 km the grain alone would count as a change. The partial ρ given the
  gap: distance alone makes cost ranks agree (Savary et al. 2022, as in
  Decision 18). An effective resistance and a path cost measure different
  things, so their ρ gets no label.
- **A label for phase 2 (P2c).** A label fixed now keeps the reading from
  following the result (the reason of f1 over f3). 2/3 is the limit of
  Decisions 19 and 20.
- **Two static figures (g3, F2).** Static figures at national scale are
  the published form of Decisions 20 and 25 before the rule of "Published
  layers". F2: the author's choice of a plain background for `fig_08`.

**Judgement values:** 1 and 100 (the range; Decision 14); c = 8; d = 20 km;
the limits 0.5, 0.25, 20 % and 0.9 (Decision 18); 2/3 (Decisions 19 and
20); the top 20 % of the current (as `SDM_SENS_TOP_SHARE`, Decision 24);
the check limit 1e-6 (Decision 17).

**Rejected:**
- *a1 — the cloglog value; a3 — the class.* k2 — no value for the hatched
  cells.
- *b1 or b2 alone.*
- *c2 — the 0.2° value on the 1 km frame; c3 — a 20 km raster in
  EPSG:7755.*
- *d1 — circuit theory only; d2 — least-cost paths only.*
- *t2 — Circuitscape.jl (Julia outside `renv`); t3 — `gdistance` as the
  engine (points only, no edge to edge); R1b — one Circuitscape.jl run as a
  check.*
- *e2 — the 73 edges of Decision 19; e1 only; e3 only.*
- *f2 — a label on the effective resistance only; f3 — no label; d = 5 km.*
- *g1 — tables only; g2 — one figure. F1 — `fig_08` over the resistance
  surface.*
- *P1a — phase 2 with no paths and on `main` only; P2a — statistics only;
  P2b — the check with no label. P3b — the phase-2 current in `fig_07`.
  Z2 — current in the two reserves of a pair (the Circuitscape default).*

**Limitations:**
- **The input is not Ψ.** It is the rank of a relative suitability from
  presence and background records. Most presence records are in reserves
  (the effort caveat): a low resistance in a reserve partly shows where
  people record tigers. The rank gives equal steps of rank, not of
  suitability.
- **The grain is 0.2°.** A route cannot show a corridor narrower than a
  cell, and a path runs through cell centres about 20 km apart. A small
  reserve is one or two cells. Two reserves that share a cell are
  contiguous at 0.2° and are out of the comparison.
- A diagonal link needs no other cell, so a link can cross the corner of
  a cell that is not a model cell.
- The cells that are not model cells (at the coast and the border) are
  gaps. The graph is in India only: no transboundary link (as Stage 2).
- Circuit theory assumes a random walker with no knowledge of the
  landscape; a least-cost path assumes full knowledge. No movement data
  checks either one.
- "Agrees" or "differs" compares two models with judgement values.
- The c of the variant: Keeley et al. (2016) were read through the
  abstract and citing studies only. No c is known for tigers.
- Point 8 tests the pair rule against the effective resistance of one
  model surface.
- The total current depends on the pairs: each pair adds 1 A, so a
  reserve with more pairs sends more current.
- *(Added 2026-11-14, task 17.5, the author's choice LS1, after the run of
  STEP 17.3.)* The share of a Stage-2 path inside the top 20 % of the
  cells by the current (point 7, descriptive) is partly a result of the
  method. The current comes from the same pairs; all of the 1 A of a pair
  goes through the cells around its two reserves, on any surface; and
  each Stage-2 path starts and ends in those cells. The top 20 % is also a
  large area (1,394 cells, about 0.6 million km²). A high share does not
  by itself show that the two surfaces agree.

**Consequences:**
- `R/00_config.R`: the block `SDMRES_*` (this Decision and task 17.2;
  the figure settings of task 17.5; the QA limits and `SDMRES_RANK_SIGNIF`
  of task 17.6; two slugs and `SDMRES_QA2_SAMPLE_N` of task 17.6b).
- `scripts/10_check_sdm_connectivity.R` with `R/00_functions_circuit.R`
  (s1 and f1 of task 17.2): STEP 17.1 (task 17.3) the two surfaces; STEP
  17.2 (task 17.4) phase 1, the circuit and the paths; STEP 17.3 (task
  17.5) the comparison of point 7 and the figures; STEP 17.4 (task 17.6)
  the QA of phase 1; STEP 17.5 (task 17.6b) phase 2 (point 8) and its QA,
  with `RUN_PHASE2` (`TRUE` in the committed script since task 17.6b;
  RS2). The hand-made cases of point 5 run first.
- `R/00_functions_fig.R` (FR1 of task 17.5): the frame of `fig_07` and
  `fig_08` (`fig_frame_paths()`), with each input as an argument;
  `scripts/09` does not use it.
- `scripts/00a_setup_environment.R`: `Matrix` in the list with the first
  code (p1 of task 17.2; rule S1).
- `naming-conventions.md`: `fig_07` and `fig_08` reserved; `tbl_19` in
  use; the prefix `circ_`.
- `references.md`: a new section "SDM-based resistance and circuit theory
  (Decision 27)"; the entry of Jhala et al. 2021 completed.

This closes the **[Week 17] SDM-based resistance + circuit-theory check**
pending item.

### Decision 28 — The form of the story site: pages, tables, maps and charts, captions, the path of the files, the deploy trigger, the publish check, the alt text
**Date:** 2026-11-21 (fixed **before** any page, any copy into `site/` and
any site script — see "What was seen before this Decision")
**Choice:** Fork codes as raised and chosen on 2026-11-21: a3 with t1 and
m1; b3 with P1, S1 and n2; c1; d1; e1; f2. The author's note with b3
(interactive maps) and the author's addition (`fig_01` as an interactive
chart); the chat's readings R7–R10, which the author confirmed. *(Task
18.1 of the same week also used a1–d1. Write the Decision with the code,
for example "Decision 28 a3".)* Settings: a block `SITE_*` in
`R/00_config.R` (task 18.4).

**Aim.** The form of the story site, before any page: where each output
goes, in which form, how a page gets it, when it becomes public, the check
before it becomes public, and the alt text. The narrative is the author's
(Week 20). This Decision does not decide a layer: the pending item
"Published layers" (Week 19) stays open.

**Fixed by earlier Decisions (not forks; stated here so that the record is
complete):**
- The sensitive-data policy §3: a modelled path or crossing at a 10 km
  cell at most; path lines in static figures at national scale only; a
  path layer that a reader can zoom or download needs its own rule first.
- Decision 20 point 7; Decision 25 point 4 (no suitability layer; tier
  T1); Decision 26 point 7 (the tiger Gi\* never published; counts only);
  Decision 27 point 10 (no layer); Decision 22 point 9 (a tiger count of
  1 or 2 is `<3`).
- The deploy workflow `.github/workflows/publish.yml` renders `site/` with
  Quarto only (no R) and deploys it to `gh-pages`.

1. **Pages (a3).** Seven pages: the six of today (Story, Growth,
   Connectivity, Habitat, Methods, Data & References) and one page for the
   SDM-based check of Decision 27 (Week 17). Its file name, its title (a
   draft) and its place in the navbar: task 18.4. The place of each
   output:
   - **Growth:** `fig_01`, `fig_02`; `tbl_01_reserve_growth.csv`,
     `tbl_02_regional_rollup.csv`.
   - **Connectivity:** `fig_03`; `tbl_03_reserve_network.csv`,
     `tbl_03b_pinch_points.csv` and the text of `tbl_03_notes.md`.
   - **Habitat:** `fig_04`, `fig_05`; `tbl_17_reserve_suitability.csv`; an
     effort section with `fig_06`, `tbl_15_occ_by_reserve.csv` and
     `tbl_18_gistar.csv`.
   - **The page of the check (Week 17):** `fig_07`, `fig_08`;
     `tbl_19_sdmres_compare_summary.csv`, `tbl_19_sdmres_pairs.csv`,
     `tbl_19_sdmres_compare.csv`, `tbl_19_sdmres_phase2.csv`.
   - **Story:** a marked place for the author's text only.
2. **Tables on a page (t1).** A table of `SITE_TABLE_MAX_ROWS` = 60 rows
   or fewer is on its page in full. A longer table is a link to its CSV
   file in the repository. As of 2026-11-21 the links are
   `tbl_03b_pinch_points.csv` (200 rows), `tbl_18_gistar.csv` (92),
   `tbl_19_sdmres_pairs.csv` (212), `tbl_19_sdmres_compare.csv` (194) and
   `tbl_19_sdmres_phase2.csv` (3,080).
3. **Methods and Data & References (m1).** Methods: a short table of the
   Decisions (from the table "Fixed Decisions" of `handoff.md`; a chat
   draft, marked as a draft) and a link to `docs/methodology.md`. Data &
   References: each data source with its licence and DOI (from
   `docs/data-sources.md`) and a link to each committed table. The
   reference list waits for Week 20: many entries of `references.md` are
   not verified (`handoff.md`, "References still to verify").
4. **Interactive maps and charts (reading R7; b3 with P1 and S1).**
   - **R7 (the author's note with b3, confirmed on 2026-11-21):** the site
     shows an interactive map in place of each static map where the rule
     of the pending item "Published layers" (Week 19) allows its layer.
     The PNG files stay in `outputs/figures/` as the record in the
     repository. **`fig_01`** (a chart, not a map) **is an interactive
     chart too** (the author's addition): a reader sees the values of
     `tbl_01_reserve_growth.csv` when the pointer is on a bar. A figure
     whose layer the rule does not allow stays the PNG on the site.
   - The growth map (`fig_02`: the reserve outlines and the census values,
     tier T0) is not under the pending item (the chat's reading, part of
     R7). It passes the check of point 8.
   - **P1:** the PNG files keep their drawn text (the title, the subtitle
     and the caption) as complete records in the repository. The scripts
     `05`, `07`, `09` and `10` do not change for the text.
   - **S1:** in the skeleton of Week 18 each figure is its PNG file as a
     stand-in, marked "static stand-in; interactive map (or chart) in Week
     19". The page adds no caption beside a stand-in: its caption is in
     the image.
   - The tool of the interactive maps and of the chart, and the layers
     that each map may hold: Week 19 (the pending item first).
5. **Captions (b3 with n2).** The caption of an interactive map or chart
   is page text. Its words are in the page (a chat draft, marked, until
   the author's edit in Week 20). Each number in it is a `{{< var >}}`
   reference to `site/_variables.yml`, a file that a script writes from
   the outputs (Week 19 or 20). The text of the "Sources" lines (c3 of
   task 18.1) is page text in the same form.
6. **The path of the files (c1; reading R8).** A site script (named in
   task 18.4) copies the figures of point 1 from `outputs/figures/` into
   `site/` and writes each table of point 2 that is on a page as a
   Markdown file with an underscore prefix in `site/`; the page includes
   it with `{{< include >}}`. The pages hold no R code: no `_freeze/` and
   no new package; the Action renders with Quarto only. The copies are
   committed.
   - **R8:** in Week 19, each interactive map or chart is a
     self-contained HTML file that a script writes into `site/`, shown in
     a frame of its page. A change to R code in the pages would be an
     amendment of this point.
7. **The deploy trigger (d1; reading R10).** `publish.yml` does not
   change: each push to `main` that changes `site/**` deploys the site,
   and a run by hand stays possible. **R10:** the first such push makes
   the skeleton public, with the draft text in the PNG stand-ins (S1). The
   check of point 8 passes before each commit that changes `site/**`.
   *(2026-11-21, v1 of task 18.6: `publish.yml` changes in one place —
   the setup step pins Quarto to `SITE_QUARTO_VERSION` (1.10.18, the
   version of the QA render on the project machine), and a stale comment
   about `site/_freeze/` is corrected. The trigger (d1) does not change.
   A push that changes `publish.yml` deploys the site, so the edit goes
   into the site commit after the QA.)*
8. **The publish check (e1; reading R9).** In the site script, before a
   file is written into `site/`, the script stops if:
   - a file is not on the allow-list (the figures and the tables of
     points 1 and 2);
   - a table does not pass `assert_publishable_table()` (a position at a
     10 km cell at most);
   - `tbl_15_occ_by_reserve.csv` has lost a `<3` value, or a page would
     hold a total or a column sum of a table with a `<3` value;
   - a file is a layer, a widget or a file from `data/`.
   After the render, a second check reads `_site/`: each file is a file of
   the list or a file of Quarto itself. **R9:** in Week 18 no layer and no
   widget is allowed. In Week 19 the rule of "Published layers" adds the
   allowed layers and a check of the coordinates inside each map file.
   The details of the checks: task 18.4.
9. **Alt text (f2).** Each figure gets a short factual alt text from the
   chat: what the figure shows and what the colour, the line or the bar
   means, with no reading of a result. It is marked as a draft; the
   author's edit is in Week 20. An interactive map or chart gets its alt
   text in Week 19.

**What was seen before this Decision (pre-registration, stated plainly):**
- The eight figures (the author, in earlier weeks). In Week 18 the chat
  read their file sizes (53–268 KB; about 1.0 MB in total) and the code
  of their captions, not the images.
- The committed tables: their columns and row counts, and the values that
  task 18.1 read.
- The six placeholder pages, `site/_quarto.yml` and `publish.yml`; the
  live site (the placeholders of 2026-09-07, `gh-pages` commit
  `f6f138a`).
- The packages: `knitr`, `rmarkdown`, `quarto`, `leaflet` and
  `htmlwidgets` are in the project library but not in `renv.lock`.
- No page, no `_freeze/`, no copy in `site/` and no site script existed.

**Reason and sources:**
- **A page for the check (a3).** The author's choice: Decision 27 has two
  phases and two figures of its own, and a page of its own keeps the
  Connectivity and Habitat pages on their stages. In the docs, §5.3 keeps
  Decision 27 under Connectivity; the site does not follow it.
- **Long tables as links (t1).** The CSV file in the repository is the
  full record; a table of hundreds of rows on a page is hard to read.
- **The reference list later (m1).** A reference is verified before the
  site cites it (`handoff.md`).
- **Interactive maps (R7, P1).** The author's choice for the story site:
  a reader can zoom and see values. The PNG file stays a complete record
  in the repository. Text drawn in an image is not read by a screen
  reader, and on a narrow screen it becomes very small.
- **Numbers from code, words in the page (n2).** "Take each figure from
  code or data" (the ways of working), and the narrative is the author's.
  Quarto reads `_variables.yml` next to `_quarto.yml`, and `{{< var a.b
  >}}` reads a nested key (Quarto documentation, "Variables"). A change of
  the words then needs no run.
- **No R code in the pages (c1).** The Action has no R. With R code, the
  results must be kept in `_freeze/`, which "should be checked in"
  (Quarto documentation, "GitHub Pages"). Quarto copies the files that a
  page references into the output folder; its documentation does not say
  this for a file outside the project (Quarto documentation, "Website
  Tools"), and `outputs/` is outside `site/`. A user report says that a
  `../` path outside a Quarto project does not work (Posit forum; not to
  be cited on the site). An included file with an underscore prefix is
  not rendered as a page (Quarto documentation, "Includes").
- **Deploy on push (d1).** The author's choice. The repository is public,
  so the source of each page is public at the push in any case.
- **A check in code (e1).** The form of the earlier publish rules
  (`assert_publishable_table()`, Decision 20).
- **Alt text (f2).** The figures carry their text in the image (P1, S1).

**Judgement values:** 60 rows (`SITE_TABLE_MAX_ROWS`; point 2; the
reserve tables have 56–58 rows).

**Rejected:**
- *a1* (the check of Week 17 as a section of the Connectivity page; the
  chat's recommendation), *a2* (a section of the Habitat page).
- *t2* (each table in full on its page), *t3* (no table on a page).
- *m2* (links to the docs only), *m3* (placeholders until Week 20).
- *b1* (the text in the PNG files on the site, with no page text), *b2*
  (page text in Week 18, with a change of four scripts).
- *P2* (PNG files with no drawn text). *S2* (no image in the place of a
  map in the skeleton).
- *n1* (the script writes the whole caption, words and numbers), *n3* (R
  code in the page).
- *c2* (R code in the pages, with `knitr` and `_freeze/`).
- *d2* (a deploy by hand only until Week 21; the chat's recommendation),
  *d3* (a release branch or a tag).
- *e2* (a written checklist only).
- *f1* (a placeholder), *f3* (the caption as the alt text).

**Limitations:**
- With d1 the skeleton is public at the first push that changes
  `site/**`, with the draft text of the PNG stand-ins.
- A copy in `site/` is a second copy of a committed file. The site script
  must run again when an output changes.
- A figure whose layer the rule of "Published layers" does not allow stays
  a PNG on the site, with its caption in the image.
- A link to a CSV file points to the branch `main`: a later commit
  changes what the link shows.
- Week 19 now has more work than its 3–4 h: up to eight interactive
  figures (`fig_01`–`fig_08`) and the rule of "Published layers". The
  Week-19 plan (task 18.7) gives its size; Stage 4 can move by one week.

**Consequences:**
- Task 18.4: the process choices (the site script and its function file;
  the names of the copies and of the table files; the file name, the
  title draft and the navbar place of the new page; the allow-list; the
  form and the rounding of a table on a page; the check of `_site/`; the
  render command; a hand-made case first).
- Task 18.5: the site script, the seven pages (the skeleton) and a local
  render. Task 18.6: the site QA with the check of point 8.
- `R/00_config.R`: a block `SITE_*`. `site/_quarto.yml`: the seventh page
  in the navbar.
- Week 19: the pending item "Published layers" first; then the
  interactive maps and the chart (the tool, the files of R8, the check of
  R9, the captions of point 5, the alt text).
- Week 20: the author's text, the captions (point 5), the alt text (point
  9) and the reference list (point 3).
- `publish.yml` does not change (d1). No analysis output changes.
- `references.md`: a new section "Story site (Decision 28) and the open
  items of Week 18".

### Decision 29 — Published layers: what a map may hold, the form of each layer, the hatch, the labels, the zoom, the download, the check of the coordinates
**Date:** 2026-11-26 (fixed **before** any map file, any map script and any
change of the site checks — see "What was seen before this Decision")
**Choice:** Fork codes as raised and chosen on 2026-11-26 (task 19.1): A1;
B1; P4 with P4a; N1; S3 with Sf1; G2; C2; Q2; H3; T2; Z2; D1; K1. The
readings R11 and R13 confirmed; R12 does not apply with P4 (the author:
"R12 and R13 as read"). Not the chat's recommendation: B1 (the chat: B2),
P4 with P4a (the chat: P2; of the two forms of P4, P4b) and H3 (H1).
*(Codes of task 19.1; other tasks use the same letters. Write the Decision
with the code, for example "Decision 29 P4a".)* This Decision closes the
pending item "Published layers". Settings: a block in `R/00_config.R`
(task 19.2).

**Aim.** The rule of the pending item "Published layers" (raised
2026-10-10 with Decision 20), before any map file: for each figure
`fig_02`–`fig_08` and for the layers of Decision 27, no layer or a layer in
a stated form — the geometry in the map file, the class only or the class
and the value, the zoom, a download or none; the hatch and the labels in a
map; the check of the coordinates inside a map file (Decision 28 R9). The
tool, the basemap, the script, the names and the values of the zoom, the
hatch step, the rounding and the size limit are process choices of task
19.2.

**Fixed by earlier Decisions (not forks; stated here so that the record is
complete):**
- The tiger Gi\* (`tiger_obscured`, `tiger_5km`): never published, in no
  form (Decision 26 point 7).
- No map file holds a tiger record (the clean set or the obscured set), a
  tiger density surface, a presence or background field, or the model
  file (Decision 22 point 9; Decision 23 point 9; Decision 25 point 4).
- `fig_01` is a chart: the values of `tbl_01_reserve_growth.csv` only, and
  no geometry (Decision 28 R7).
- `fig_02` (the reserve outlines and the census values; tier T0) is not
  under the pending item (Decision 28 R7); it passes the check of Decision
  28 point 8. Its geometry is point 2.
- Each published path or crossing is labelled as modelled, not observed
  (sensitive-data policy §3).
- The `effort_all` Gi\* is a table only (Decision 26, the reading of
  C1-2). It has no figure, so it has no map.
- Decision 28 R8: each interactive map is a self-contained HTML file that a
  script writes into `site/`, in a frame of its page.

**Facts given with the forks** (the sources are in the new section of
`references.md`):
- Leaflet takes point, line and polygon data in longitude and latitude
  (WGS 84) and shows them in EPSG:3857.
- An htmlwidget writes its data as JSON in a `<script
  type="application/json">` element of the page, and the serializer of
  `htmlwidgets` keeps up to 16 significant digits. Thus a map file holds
  each coordinate of each feature. A zoom limit does not remove one.
- `addRasterImage()` projects a raster to EPSG:3857 and writes a PNG image
  of the colours of the cells (no value); the limit is 4 MB by default.
- The Douglas–Peucker simplification keeps a subset of the original
  points: each kept vertex is an original vertex.
- From the code of the project:
  - A Stage-2 path is a line through the centres of 1 km cells
    (`lcp_path_line()`).
  - An SDM-based path of Decision 27 is a line through the centres of
    0.2° cells, (i + 0.5) × 0.2° (`circ_path_line()`).
  - The corners of a 0.2° cell are whole multiples of 0.2°
    (`sdm_cell_polygons()`). The grid file on disk is in EPSG:7755, with
    21 points on each edge.
  - A node mark of `fig_03` is the centroid of the union of the reserve
    polygons of the node (`pinch_node_points()`); it can be outside the
    polygons.
  - The 10 km cell of a pinch point is the cell of the mean position of
    the crossings of its site (`pinch_grid_cell_xy()` on `mean_x` and
    `mean_y`). Thus it is not always a cell that its path goes through.
- The reason of the 10 km position (Decision 20 p1) is false precision: a
  1 km modelled crossing on a public map can be read as an observed place.
  It is not a rule for the safety of the species.
- With a 1 km path line and the public OpenStreetMap roads, a reader can
  find each road crossing of the path to about 1 km.

1. **What a map may hold (A1).** An interactive map holds only the layers
   of the static figure that it replaces (Decision 28 R7), each in the
   form of points 2–9, and, as context, the reserve outlines, the state
   lines and a basemap (task 19.2).
   - No layer that no figure shows: no resistance surface of Stage 2 or of
     Decision 27, no density surface of Decision 22, no layer of a variant
     surface (`noghm`, `road15`, `road50`, `negexp8`), no phase-2 path or
     current, no `effort_all` Gi\*.
   - A figure with a layer that this Decision does not allow stays its PNG
     file on the site. With the choices of points 2–9, each of
     `fig_02`–`fig_08` can be a map.
2. **Reserve outlines and state lines (B1).** Tier T0.
   - In each map: the reserve polygons of `boundary_reserves_all_7755.gpkg`
     as built (the core protected-area outlines, Decision 4) and the state
     lines of `boundary_states_7755.gpkg` as built, in longitude and
     latitude. No simplification.
   - The rounding of the coordinates in the file is a process choice (task
     19.2); the check of point 13 uses the same rounding.
   - The two reserves with no polygon (Pilibhit, Dholpur-Karauli) are
     named in the map or on the page, as in `fig_02`, and are never drawn.
     *(2026-11-26, mb1 of task 19.3: on the page — the caption of `fig_02`
     names them from `site/_variables.yml` (`fig02.not_drawn`, from
     `tbl_07_census_join_check.csv`).)*
   - The size of each map file is a check of point 13. If a file is too
     large for the site, the author decides again; the chat does not
     simplify the outlines.
     *(2026-11-27: `fig_02` is 4,026,202 bytes with the outlines once
     (fs2 of task 19.3); it was 9,660,415 bytes with one copy of the
     outlines for each round.)*
     *(2026-11-28, ro1 of task 20.1: the maps of `fig_03`–`fig_08` read
     this file. `fig_02` reads `stats_reserve_census_7755.gpkg`, the left
     join of the census onto this file; the QA of task 20.2 compares the
     vertices of the two files.)*
     *(2026-11-28, task 20.2: the QA compared them — the same vertices for
     56 of 56 reserves (ro1). cf2 and fo1 of task 20.2: in the map of
     `fig_03` the reserves have the fill of the PNG file
     (`FIG_RESERVE_FILL` of `scripts/07`) at 0.9 opacity, with the INK
     outline of `fig_02`; the vertices are the same (B1). oh2: the hover of
     a reserve of `fig_03` is on its whole area. The map of `fig_03` is
     4,565,569 bytes.)*
3. **The Stage-2 paths (P4 with P4a).** The 73 baseline edge paths of
   `fig_03` and the 97 baseline paths of `fig_07` and `fig_08`.
   - The lines as built: each vertex is a centre of a 1 km cell of the
     analysis grid, in longitude and latitude. Each map has a maximum zoom
     (point 11).
   - **P4a, stated plainly.** The map file holds each 1 km vertex, and a
     zoom limit does not remove it. With the roads of a basemap, or of any
     public road layer, a reader can find where a path crosses a road, to
     about 1 km. The tables (`tbl_03b_pinch_points.csv`, `tbl_14_*`) and
     the hover text of a pinch point still give the 10 km cell (Decision
     20 p1), and the layer of the 1 km crossings
     (`lcp_road_crossings_7755.gpkg`) stays under `data/` and is never
     published. On the site, a map thus shows more than the tables: the
     10 km cell does not hide the position of a crossing from a reader of
     the map. The crossings are modelled places, not records of tigers on
     a road.
   - The label of point 10 ("modelled, not observed") goes with each path
     line, in the map file.
   - **Amendment of `docs/sensitive-data-policy.md` §3 (2026-11-26).** The
     rule "Modelled least-cost paths and road crossings are published at a
     generalised position" stays for the road crossings and the pinch
     points. For the paths, this point replaces "Path lines are drawn in
     static figures at national scale only": the Stage-2 paths are also in
     the interactive maps of this Decision, as built (1 km), with a
     maximum zoom.
   - The text of Decision 20 does not change. Its point 7 left a path layer
     that a reader can zoom or download to "its own rule first", and the
     pending item named a zoom limit as one option.
   - The line of `handoff.md` "A modelled path or road crossing is given as
     a 10 km grid cell in every committed table, figure and caption" (the
     ways of working and a gotcha) gets a dated note.
4. **The nodes and the pinch points of `fig_03` (N1; readings R12 and
   R13).**
   - Nodes: a mark at the position of `pinch_node_points()` (as in
     `fig_03`), by flag. The hover text holds the reserve names of the node
     and the values of `tbl_03_reserve_network.csv`.
   - Pinch points: a mark at the centre of the 10 km cell of
     `tbl_03b_pinch_points.csv`, by tier, and the outline of that 10 km
     cell. The hover text holds columns of `tbl_03b` only (no 1 km field).
   - **R13 (as read for P4):** a pinch-point mark is at the centre of its
     10 km cell, and that centre can be off the 1 km line of its path. The
     QA (task 19.4) counts these marks; no mark is moved.
     *(2026-11-29, task 20.5: counted — STEP 20.4 of `scripts/12` (r1 and
     ro1 of task 20.5): the distance in EPSG:7755 from the centre of the
     10 km cell of each pinch point to the nearest drawn edge path of its
     links. 170 of the 200 pinch points are more than 0.5 km from the line:
     30 at 0.5 km or less, 50 at 0.5–2 km, 115 at 2–5 km, 5 above 5 km;
     the maximum 6.52 km. No mark moves. The mark shows the 10 km cell, not
     the crossing (N1).)*
   - **R12** (raised for P2) does not apply: with P4 the map lines are the
     lines of the PNG files.
5. **Suitability (S3 with Sf1; `fig_04`, `fig_05`; tier T1).**
   - The 6,969 model cells as polygons, each with its 4 corners in
     longitude and latitude (whole multiples of 0.2°), built again from
     the cell indices and not from the grid file in EPSG:7755 (Sf1). No
     raster image.
   - The class of Decision 25 point 3 (by rank; no value in the legend) and
     the cloglog value of Decision 25 point 1. The value is in the hover
     text, with the label of Decision 25 point 6 (`SDM_PUB_VALUE_LABEL`).
     The rounding of the value, and one map with two layers or two maps,
     are process choices (task 19.2).
   - No cell id, no rank number, no covariate value, no presence or
     background field and no record count in the file. A cell that is not
     a model cell is not drawn (blank, as in the figures).
   - Tier T1: the labels of point 10 say that the presences are obscured
     records.
   *(2026-11-29, task 20.3: built — STEP 20.2 of `scripts/12`; two maps
   (lv1). 6,969 polygons, each with the 4 corners of its cell and no other
   point (7,403 corner points in all); the class colours and the
   continuous colours of the PNG files at 0.9 opacity (cc1; co1 of task
   20.3); no layer id and no text with a cell id (STEP 20.4). The value is
   in the hover text to 2 decimals with `SDM_PUB_VALUE_LABEL`; the line of
   the obscured presences is in the legend. `fig_04` 7,097,501 bytes,
   `fig_05` 7,100,701 bytes.)*
6. **The effort Gi\* (G2; `fig_06`).** The model cells as in point 5, with
   the class of Decision 26 point 6 (`hot`, `cold`, `not_significant`,
   `few_neighbours`). No Gi\* value, no p-value and no neighbour count in
   the file. No tiger layer.
   *(2026-11-29, task 20.3: built — the map reads the columns `id` and
   `class` of `hot_effort_inat_cell02.csv` only; 654 hot, 0 cold, 6,275 not
   significant, 40 with too few neighbours, as `tbl_18_gistar.csv`; the
   legend gives each count. 5,731,813 bytes.)*
7. **The current (C2; `fig_07`).** The model cells as in point 5, with the
   class of Decision 27 points 9 and 10 (five classes of equal count by
   rank; no value), and the 97 Stage-2 baseline paths of point 3.
   *(2026-11-29, task 20.4: built — STEP 20.3 of `scripts/12`. 6,969
   polygons with the corners of their cells, as in point 5; the class of
   `sdm_rank_class()` on the column `current` of
   `circ_current_main_phase1_cell02.csv` (classes 5 to 1: 1,394, 1,394,
   1,394, 1,394, 1,393) in the colours of the PNG file at 0.9 opacity
   (co1); no current value, no layer id and no text with a cell id (STEP
   20.4). The 13 cells with no current are in class 1 (nz1: STEP 18.1
   reads the count from `tbl_19_sdmres_qa.csv`; STEP 20.3 counts them in
   the current file and stops if the two differ). The 97 paths of the
   baseline layer at their 1 km vertices (P4a; 8,432 vertices after the
   rounding), in the colour of the PNG file on a dark casing; the hover
   text gives the pair, `top_current_share` of the main rows of
   `tbl_19_sdmres_compare.csv`, and the label. A check box shows or hides
   the paths (lc2). 6,469,605 bytes.)*
8. **The SDM-based paths (Q2; `fig_08`).** The 94 phase-1 paths of the
   `main` surface as built: each vertex is the centre of a 0.2° cell. The
   hover text holds the names of the pair and the values of
   `tbl_19_sdmres_compare.csv` for the pair. With the 97 Stage-2 baseline
   paths of point 3. The 3 pairs that are contiguous at 0.2° have no
   SDM-based path (as in `fig_08`). No `negexp8` path and no phase-2 path.
   *(2026-11-29, task 20.4: built — the 94 rows of the layer `main_phase1`
   of `lcp_sdm_network_7755.gpkg` with the status "path"; STEP 20.3 stops
   if they are not the compared pairs of the main rows of
   `tbl_19_sdmres_compare.csv`. Each vertex is a cell centre, an odd
   multiple of 0.1° (Q2; 451 vertices after the rounding); STEP 20.3 stops
   if a vertex is farther from a centre than `MAP_FIG08_CENTRE_TOL_DEG`.
   The hover text gives the pair, `route_overlap`, `material_route`,
   `material_rank`, `material_pair` and `path_length_ratio`, and the label.
   The 97 Stage-2 paths are grey dashes; their hover text says if the pair
   is compared. Two check boxes, one for each set of paths (lc2). 4,375,441
   bytes.)*
9. **The hatch (H3; reading R11).** In the maps of `fig_04`, `fig_05`,
   `fig_07` and `fig_08`, each of the 32 cells outside the training range
   (Decision 25 point 2) gets both: a heavy outline (the cell corners) and
   hatch lines inside the cell, with their ends on the cell edges at a
   fixed step (task 19.2). The hover text of the cell says "outside the
   training range of one or more covariates"; the legend gives the count.
   **R11:** in a map, the "hatch" of Decision 25 point 2 and of Decision
   27 point 10 is this form.
   *(2026-11-29, task 20.3: built for `fig_04` and `fig_05` — 32 heavy
   outlines and 96 hatch lines (3 for each cell, white below the ink), no
   hover; STEP 20.4 checks each end against the corners and the midpoints
   of the edges of the 32 cells.)*
   *(2026-11-29, task 20.4: built for `fig_07` and `fig_08` as for
   `fig_04` — 32 heavy outlines and 96 hatch lines. In `fig_07` the line of
   the hatch is in the hover text of the cell. `fig_08` has no cell layer:
   there the outline of a hatched cell has the hover text of the hatch
   (hf1); the hatch lines have no hover.)*
10. **Labels and caption items (T2).**
    - The caption items (Decision 20 point 7, Decision 25 point 5,
      Decision 26 point 7, Decision 27 point 10) are page text below the
      map, with each number from `site/_variables.yml` (Decision 28 point
      5).
    - A map file can be opened alone (R8), so it also holds: a title (a
      draft); the legend; the labels that the rules need — "modelled, not
      observed" for each path and pinch point (policy §3), "relative
      suitability; not a probability of presence" and the label of
      Decision 25 point 6 for the value, and that the presences are
      obscured records (T1); and an attribution line with the data sources
      and the basemap.
    - A number in a map file is a value of a legend or of a hover text of
      points 4–9, from the same run.
    *(2026-11-26, t2a of task 19.3: in the map of `fig_02` the title is the
    heading of the legend, and the data sources follow the credit of the
    basemap in the attribution line; the map has no other text box (mb1).
    STEP 19.1 checks the legend heading and the sources line (the guards
    "fig_02 page text (mb1)").)*
    *(2026-11-28, tx1 and ec1 of task 20.1: the maps of `fig_03`–`fig_08`
    have the form of t2a, and each label is also in each hover text of a
    path, a pinch point and a value. The legend of each map of
    `fig_04`–`fig_08` holds a short line of the effort caveat (proposal
    §7), and the map of `fig_02` gets the line of its census caveat (task
    20.2).)*
    *(2026-11-28, task 20.2: built — the legend heading of `fig_02` holds
    the line of the census caveat (`MAP_FIG02_CAVEAT`; cv1: the chat's
    draft stays), checked in STEP 19.2. The map of `fig_03` has the title,
    the label "modelled, not observed" and the sources line of the PNG
    file in the attribution (so1: WorldCover and the gHM are not named, as
    in the PNG file); STEPs 20.1 and 20.4 check them.)*
11. **Zoom (Z2).** Each map has a maximum zoom; the value is a process
    choice (task 19.2). It is a limit of the display, not a protection:
    the file holds the coordinates (point 3).
12. **Download (D1).** No download file: no GeoJSON, CSV or other layer
    file in `site/`. A map file is the only file on the site with a
    geometry. The banned file types of Decision 28 point 8
    (`SITE_BANNED_EXT`) do not change; the tables stay links to their CSV
    files in the repository.
13. **The check of the coordinates in a map file (K1; Decision 28 R9).**
    - Two paths: (i) before the save, on the widget object in R; (ii)
      after the save, on the JSON in the file (a second path, as STEP
      18.2).
    - Each coordinate must be a point of a kind that is allowed for that
      map: a vertex of the reserve outlines or of the state lines of point
      2; a vertex of a Stage-2 path of point 3 (a centre of a 1 km cell of
      the analysis grid); a corner of a 0.2° cell (points 5–7 and 9); a
      point of a hatch line of point 9; a centre of a 0.2° cell (point 8);
      a centre or a corner of a 10 km cell of Decision 20 p1 (point 4); a
      node mark of point 4; the bounds of the map. Any other coordinate
      stops the script.
    - Also: the number of features of each layer against its source; the
      fields of the hover text of each layer against a list; no text with
      a decimal degree (as check h of STEP 18.2); the size of each map file
      against a limit.
    - The tolerance of the comparison and the size limit: task 19.2.
    *(2026-11-27: built — (i) in STEP 19.1 of `scripts/12`
    (`map_check_leaflet()`, task 19.3); (ii) in STEP 19.2 (the `map_qa_*`
    functions; `tbl_21_map_qa.csv`; task 19.4). The check of the file also
    counts the features of each layer and compares each hover text, class
    and colour of `fig_02` with the source; check l of STEP 18.2 compares
    the MD5 of each map file on the site with the row of `tbl_21`.)*
    *(2026-11-28, kp1 of task 20.1: each `leaflet` call of a map has its
    own list of allowed kinds of points. `leaflet` writes the points of
    `addCircleMarkers()` as two plain arrays (`lat`, `lng`), which the
    functions of Week 19 do not read; task 20.2 adds this path to K1 (i)
    and K1 (ii). `fig_02` has no marker, so its result stands.)*
    *(2026-11-28, task 20.2: built — `map_call_points()` reads the
    lng/lat objects and the marker arrays of each call with its pane; K1
    (i) in STEP 20.1 and K1 (ii) in STEP 20.4 check each point against the
    list of its pane. `fig_03`: 175,666 points, 0 not allowed. A planted
    marker point that is allowed only in another pane is found (the
    hand-made cases).)*
    *(2026-11-29, task 20.3: K1 (i) and K1 (ii) for `fig_04`–`fig_06`: the
    cell corners in the pane of the cells; the corners and the midpoints of
    the edges of the 32 hatched cells in the pane of the hatch. `fig_04` and
    `fig_05`: 199,778 points; `fig_06`: 199,234 points; 0 not allowed.)*
    *(2026-11-29, task 20.4: K1 (i) and K1 (ii) for `fig_07` and `fig_08`:
    the 1 km vertices of the Stage-2 paths in the pane of the Stage-2
    paths; the cell centres of the paths of main in their own pane
    (`tn_paths_sdm`); the cell corners and the hatch points as in task
    20.3. A point of a path of main in the pane of the Stage-2 paths is
    found (a hand-made case). `fig_07`: 227,250 points; `fig_08`: 179,440
    points; 0 not allowed.)*
    *(2026-11-29, pz1 of task 20.5: STEP 18.2 also gives the bytes of the
    map files of each page, raw and as gzip (report only), and checks that
    `_site/` holds at most 1 GB (the limit of a published GitHub Pages
    site). The limit of each file (sz1, 10 MB) stays in STEPs 19.2 and
    20.4.)*
14. **Summary by figure.**

    | Figure | Form on the site | In the map file | Not in the map file |
    |---|---|---|---|
    | `fig_01` | chart (R7) | the values of `tbl_01` | a geometry |
    | `fig_02` | map (R7) | the reserve outlines as built (B1); the census values by round | — |
    | `fig_03` | map | the Stage-2 edge paths at 1 km (P4a); the node marks; the pinch points at the centre of the 10 km cell, with the cell outline (N1) | the 1 km crossings |
    | `fig_04`, `fig_05` | map | the 0.2° model cells (corners); the class and the value (S3); the hatch (H3) | cell id, rank, covariates, presence or background |
    | `fig_06` | map | the 0.2° model cells; the Gi\* class (G2) | Gi\* value, p, counts; each tiger Gi\* |
    | `fig_07` | map | the 0.2° model cells; the current class (C2); the Stage-2 paths at 1 km; the hatch | the current value |
    | `fig_08` | map | the SDM-based paths at 0.2° (Q2); the Stage-2 paths at 1 km; the hatch | `negexp8` and phase-2 paths |

**What was seen before this Decision (pre-registration, stated plainly):**
- **By the author** (stated on 2026-11-26): the eight figures and the live
  site; no layer was seen.
- **By the chat:** the docs; the site code (`R/00_functions_site.R`,
  `scripts/11_build_site.R`, the blocks `SITE_*` and `SITE_QA_*` of
  `R/00_config.R`), `R/00_functions_sensitive.R`, `R/00_functions_io.R`,
  `scripts/05_growth_analysis.R`, and the functions that build the 0.2°
  cells, the paths, the 10 km cell and the node marks; the names, the
  sizes and the column names of the committed outputs; the web sources of
  `references.md`. No data file, no figure image, no map file and no row
  of a table.
- No map file and no map script existed.
- **The check of combinations** (the gotcha "two outputs that are safe
  alone"): the reserve names in a hover text with the class, the value and
  the hatch of the cells give no new link of a reserve name to a presence
  state (the z1 count of Decision 25 point 9 is 0, STEP 15.3), and no layer
  holds a tiger record. With P4a a map gives the road crossings to about
  1 km (point 3): the author's choice, stated in point 3.

**Reason and sources:**
- **A1.** Decision 28 R7 puts a map in place of a static figure. A layer
  that no figure shows is a new output that no earlier Decision planned,
  and each layer adds to the check.
- **B1.** The author's choice. The outlines are T0 (NTCA; Natural Earth),
  and no rule of the sensitive-data policy applies to them. The cost is
  the file size (point 13).
- **P4, P4a.** The author's choice, after the chat raised the conflict
  with the reason of Decision 20 p1 (the change log of task 19.1). The
  reader sees the modelled route at the grain of the analysis, and the
  label "modelled, not observed" stays with each line. The chat
  recommended P2 (the paths on the 10 km grid), which keeps the reason of
  Decision 20 p1 on the site.
- **N1.** The outline of the cell shows that a pinch point is a 10 km cell,
  not a point.
- **S3, Sf1.** The value is public as the colour of `fig_05` (Decision 25
  f3), and the label goes with each number. With Sf1 each corner is a
  whole multiple of 0.2°, so the check of point 13 is exact, and a reader
  sees the value on hover. A raster image is resampled to EPSG:3857 and
  holds no value.
- **G2, C2.** Decision 26 point 7 and Decision 27 point 10 publish the
  classes and the counts, not a value for each cell.
- **Q2.** Each vertex is at 0.2°, coarser than the 10 km grid; Decision 27
  defines no road crossing.
- **H3.** The author's choice: the hatch lines keep the look of the
  figures, and the outline shows at each zoom.
- **T2.** A map file has its own URL (R8) and can be opened without its
  page; the label of the policy must stay with each path line.
- **Z2.** A reading aid: a 0.2° cell or a 10 km cell on a basemap at street
  zoom can be read as a place.
- **D1.** A download is one more copy to check; the code can build the
  layers again from the public sources.
- **K1.** The check reads what the reader gets (the file), by a second
  path, as STEP 18.2 does for the pages.

**Judgement values:** none here. The maximum zoom, the step of the hatch
lines, the rounding of the coordinates and of the value, the tolerance of
the check and the size limit of a map file are process choices of task
19.2.

**Rejected:**
- *A2* (more layers than the figures show).
- *B2* (the outlines simplified for the file size; the chat's
  recommendation).
- *P1* (no Stage-2 path; `fig_03`, `fig_07` and `fig_08` stay PNG files);
  *P2* (the paths on the 10 km grid; the chat's recommendation); *P3*
  (Douglas–Peucker lines: each kept vertex is a 1 km cell centre); *P4b*
  (P4 with no road on the basemap of the three maps; a limit of the
  display only).
- *N2* (the pinch-point mark only).
- *S1* (no layer), *S2* (the class only); *Sf2* (a raster image).
- *G1* (no layer), *G3* (the class and the values); *C1* (no layer), *C3*
  (the class and the value); *Q1* (no layer).
- *H1* (the outline only; the chat's recommendation), *H2* (the hatch lines
  only).
- *T1* (the legend only in the file), *T3* (all caption items in the file).
- *Z1* (no zoom limit). *D2* (a GeoJSON download).
- *K2* (the check of the widget object only), *K3* (the check of the input
  layers only).

**Limitations:**
- With P4a a reader of a map can find a modelled road crossing to about
  1 km; on the site, the 10 km cell of the tables does not hide it. The
  crossing is modelled, not a record of a tiger on a road.
- A zoom limit is a limit of the display. The coordinates in a map file
  can be read from the page source at their full precision.
- A pinch-point mark at the centre of its 10 km cell can be off the 1 km
  line of its path (R13).
  *(2026-11-29, task 20.5: 170 of 200 marks are more than 0.5 km from
  the line, 120 more than 2 km; the maximum 6.52 km.)*
- With B1 the map files can be large; the size is not known before the
  build.
  *(2026-11-29, task 20.5: measured — the map files of a page are 4.2–19.9
  MB raw and about 1.1–3.2 MB as gzip; see the change log of task
  20.5.)*
- The hover text of point 5 gives a number for each cell. The value is
  relative, and the label says so; a reader can still read it as a
  probability.
- The basemap (task 19.2) comes from a third party: its content and its
  terms are not under this Decision.

**Consequences:**
- `docs/sensitive-data-policy.md` §3: the dated amendment of point 3.
- `handoff.md`: the dated note of point 3 on the line of the ways of
  working and on the gotcha; row 29 of "Fixed Decisions"; the pending item
  closed.
- Dated notes on Decision 20 point 7, Decision 25 point 4, Decision 26
  point 7 and Decision 27 point 10: the rule is this Decision.
- Task 19.2: the process choices — the tool (`leaflet`,
  `htmlwidgets::saveWidget()`), the chart of `fig_01`, the basemap, the
  script, the names, the values of points 9, 11 and 13, the rounding; the
  changes of each site check that now refuses a widget or expects a PNG
  file: `site_check_config()` (`SITE_ALLOW_WIDGETS`), the scan of STEP 18.1
  (`site_scan_files()`), the page guards of the figures, and the checks b,
  c, f, g and i of STEP 18.2; `renv.lock` and the `scripts/00a` list (rule
  S1).
- Task 19.3: the interactive `fig_01` and `fig_02`. Week 20: the maps of
  `fig_03`–`fig_08` by this Decision.
- `assert_publishable_rast()` does not change: no raster goes on the site
  (Sf1).

### Decisions pending (raised, not yet made)

These forks are open. Each is decided in the week noted in the project plan,
before the relevant code is written.

*(2026-11-26: no item is open. The last item, "Published layers", is
closed by Decision 29 (task 19.1); its text stays below as a record.)*

- **[Week 19] Published layers (was "[Week 18]" until 2026-11-07; raised
  2026-10-10 with Decision 20 as
  "Published path layer"; widened 2026-10-31 by Decision 25 point 4; decide
  before a path layer or a suitability layer goes on the site).** Decision
  20 point 7 allows the path lines in a static figure at national scale
  only. An interactive or downloadable path layer (the Stage-4 Leaflet maps)
  lets a reader zoom to 1 km and find a crossing position that the tables
  give at 10 km. Decide: no path layer on the site, lines simplified to a
  fixed tolerance, or a zoom limit.
  *(2026-10-31, Decision 25 point 4: the item also covers the suitability
  surface at 0.2°, which Week 15 does not publish as a layer. Decide: no
  layer, the class only, or the class and the value; the publish check of
  a layer of 0.2° cells (`assert_publishable_rast()` refuses a raster of
  0.2° in EPSG:4326); how the hatch of Decision 25 point 2 and the caption
  items of point 5 appear in an interactive map.)*
  *(2026-11-07, Decision 26 point 7: the Gi\* layers are not published;
  `fig_06` is a static figure. A Gi\* layer on the site would wait for this
  rule too.)*
  *(2026-11-07, task 16.6: Stage 4 moves by one week (the author's choice
  R4); the Leaflet maps, and this item, are in Week 19.)*
  *(2026-11-14, Decision 27 point 10: a layer of the SDM-based surfaces,
  their currents or their paths waits for this rule too.)*
  *(2026-11-21, Decision 28 point 4 (reading R7): the site shows an
  interactive map in place of each static figure where this rule allows
  its layer, and `fig_01` is an interactive chart. A Leaflet map keeps
  the coordinates of each feature in the page source, so this rule
  decides which geometry goes into each map file (for example
  simplified lines or 10 km cells), not only a zoom limit. The growth
  map (`fig_02`; the reserve outlines and the census values, T0) is not
  under this item; it passes the check of Decision 28 point 8.)*
  *(2026-11-21, W19a of task 18.7: decided in Week 19, task 19.1, as
  Decision 29, before any map file.)*
  *(2026-11-26: closed — Decision 29, task 19.1.)*

---

## Change log

*(Records as-built changes to data, code, or scope during execution.)*

### 2026-12-05 (6) — Week 22, tasks 22.1 and 22.2: the process choices (fr1, dl1, fw1, rd1, lc2, le1, ci1); `SITE_QA_FINAL` = `TRUE`

- **No Decision, no rule of a Decision, no data layer and no table changed;
  the run is the author's.** Changed: `R/00_config.R` (`SITE_QA_FINAL`),
  `.gitattributes`. The author adds `.github/workflows/check-site.yml` (the
  chat cannot write in `.github/workflows/`). The map files of
  `site/widgets/` are added again to git (the same files, now with their
  line ends).
- **Before (2026-12-05):** the commit of task 21.9, `76299a2`, pushed. Week
  21 complete.
- **The author's answers to task 22.1 (2026-12-05): "fr1, dl1, fw1, rd1,
  lc2"**, then "le1, ci1":
  - fr1: the final report is a doc, `docs/final-report.md`, with a link from
    the Story page; each number names its table.
  - dl1: a status table of Decisions 1–29 at the top of the decision log;
    the change-log entries from before Week 18 move to
    `methodology-changelog-archive.md`; no pending item.
  - fw1: the future work is a section of the final report.
  - rd1: a short README for a new reader; the long weekly status goes (the
    weekly log of `handoff.md` holds it).
  - lc2: MIT for the code; CC BY-NC 4.0 for the text, the tables and the
    figures (the license of the two GBIF downloads). The data keep their own
    licenses. The chat is not a lawyer; the choice is the author's.
  - The check from a clean clone: the author asked whether a GitHub Action
    can do it. The chat's answer: yes for the site part (the R packages of
    `renv.lock`, STEP 18.1 from the committed tables, the render, STEP
    18.2); not for scripts/07, 09, 10 and 12, which need `data/`. ci1 (the
    chat's recommendation): a manual Action (`workflow_dispatch`),
    `check-site.yml`.
- **A finding (the chat's read-only check, 2026-12-05): the line ends of the
  map files.** scripts/12 writes the map files on Windows with CR LF.
  `.gitattributes` holds `* text=auto`, so git stored them with LF. `tbl_21`
  holds the MD5 of the local files (CR LF). The chart file
  `fig_01_growth_ranking.html`: the local file `c8981a40…` (the MD5 of
  `tbl_21`), 1,136 CR; the file in git `4b052e37…`, 0 CR. So since Week 19
  the map files on GitHub Pages (rendered from git) were not the same bytes
  as the files that the QA checked; only the line ends differ, and the maps
  are not changed by it. On GitHub, check l of STEP 18.2 would fail. The
  author's answer: **le1** (the chat's recommendation) — `.gitattributes`
  gets `site/widgets/*.html -text`, and the map files are added to git again
  with their line ends. Not chosen: le2 (an MD5 without CR in the QA).
- **`check-site.yml` (ci1; the chat's draft, given to the author):** Ubuntu
  24.04; Quarto 1.10.18; R of `renv.lock` (`r-lib/actions/setup-r`,
  `setup-renv`, the binaries of the Posit package server); the system
  libraries of `sf`, `terra` and the others; STEP 18.1 from the committed
  tables; a step that fails if a file of `site/` changes; the render; STEP
  18.2, which must print "STEP 18.2 done: the QA passes.". `actionlint`
  passes on the file. Not tested by the chat: a run on GitHub.
- **Task 22.2:** `SITE_QA_FINAL` is `TRUE` (dn1): check o of STEP 18.2 now
  fails on a "Placeholder" or "Draft (chat)" note.
- **Next (the author):** the run (scripts/11, `quarto render site`,
  scripts/11); the commits, with `git add --renormalize site/widgets` for
  le1, and the workflow file; the run of the Action from the Actions tab.
  Then tasks 22.3–22.5 (the final report, the decision log, the README and
  the license files).

### 2026-12-05 (5) — Week 21, task 21.8: the docs close of Week 21 and the Week-22 plan

- **No Decision, no code, no data layer and no table changed.** Changed:
  `docs/methodology.md`, `docs/handoff.md` (the current state, the Week-22
  entry point, the weekly log of Week 21, a note under "Open items
  (carried)"), `docs/project-plan.md` (tasks 21.7 and 21.8 ticked; the
  Week-22 plan; the progress table), `README.md` (the status and the row of
  the story site).
- **The Week-22 plan** is a draft of the chat: it makes no Decision. The
  process choices come first (task 22.1): the form and the place of the
  final report, the close of the decision log, the list of the future work,
  the README, a license for the repository (the repository has no license
  file now), and a check from a clean clone. Then `SITE_QA_FINAL` = `TRUE`
  (dn1) with the full run, the final report, the close of the decision log,
  the README, the last deploy, the docs close and the commit.
- **Next:** task 21.9, the commit of these docs by the author (no file of
  `site/` changes, so no deploy); then Week 22, task 22.1.

### 2026-12-05 (4) — Week 21, task 21.7: the accessibility check and the QC; sk1, ft1, hv1, kb2, fv1

- **No Decision, no rule of a Decision, no data layer and no table changed;
  the run is the author's.** Changed: `R/00_config.R` (`MAP_FOCUS_OUTLINE`,
  `MAP_FOCUS_OFFSET`), `R/00_functions_map.R` (`map_fit_js()`,
  `map_check_config()`), `site/_quarto.yml`, `site/index.qmd`,
  `site/methods.qmd`. The map files of `fig_02`–`fig_08` change in the run.
- **Before (2026-12-05):** the commits `cdee491` (`analysis:`), `6749599`
  (`site:`) and `4495eb6` (`docs:`) of tasks 21.2–21.4, pushed by the
  author. The author's look at the deployed site: "Looks good. Proceed."
- **The chat's read-only check of the rendered pages (`site/_site/`, not the
  map files):**
  - Each page: `lang="en"`, a title of its own, one h1, no skipped heading
    level, the landmarks header, nav and main. Each of the 8 frames: a title
    and a visible description (`aria-describedby`). No empty or vague link
    text. 228 links of the Data page show the URL as their text (the DOIs
    and the web links of the references; no change). The tables have header
    cells and a heading "Table: …" before them; no caption element (no
    change).
  - Text contrast (WCAG AA, 4.5:1), from the CSS of the theme: the body text
    11.5:1, the links 5.4:1, the code 7.9:1, the menu bar 7.1:1 (4.5:1 for a
    link under the pointer), the secondary text 5.4:1. The legends and the
    hover texts of the maps: dark text on white.
  - Color is not the only cue in `fig_01` (the direction of a bar), `fig_03`
    (the size of a mark) and `fig_08` (solid and dashed lines); the maps of
    cells have a legend and a hover text.
  - A spell check of the text of the pages (US): no error; the words that
    the dictionary does not know are terms (for example "basemap", "maxnet",
    "cloglog", "betweenness"). No repeated word.
- **The points and the author's answers (2026-12-05): "sk1, ft1, hv1, kb2"**
  (each the chat's recommendation):
  - sk1: a link "Skip to the content" (no page had one; the Tab key stopped
    13 to 16 times before the content).
  - ft1: the frame titles stay as the author wrote them (no prefix
    "Interactive map:").
  - hv1: one sentence in "How to read the site" (Story page) and one
    Limitations item ("A hover text needs a pointer or a tap."): with the
    keyboard only, a reader can move and zoom a map and use its controls,
    but no hover text shows; the tables give the values for each reserve,
    each path and each pinch point; the class of a 0.2° cell shows only on
    its map. Not chosen: hv3, each feature in the Tab order (about 7,000
    stops on the maps of the cells).
  - kb2: the chat did the check with the keyboard only.
- **The check with the keyboard only (kb2; the chat, the built-in browser,
  the deployed site):**
  - Each page: the site name, the search, the 7 links of the menu bar and
    the list "On this page" come before the content. Each heading has a link
    "Anchor" of Quarto in the Tab order (no change).
  - Each of the 7 maps is in the Tab order: the map, the zoom buttons, the
    controls of the layers, the button "Legend" and the credit link of
    Leaflet. The arrow keys move a map; the zoom buttons work with Enter;
    the arrow keys change the round of `fig_02`; the check boxes of
    `fig_03`, `fig_07` and `fig_08` have their names; the button "Legend"
    works with Enter and Space and sets `aria-expanded`. The keys + and −
    zoom a map in a test with a keyboard event of the page; the key press of
    the chat's tool did not reach the map, so the author checks the two
    keys.
  - The frame of the chart `fig_01` takes one Tab stop and has no control
    (its values are in the table below it; no change).
  - A visible outline of the focus on the zoom buttons, the controls of the
    layers and the button "Legend". **No outline on a map that has the
    focus** (all 7 maps; WCAG 2.4.7).
- **The finding and the author's answer (2026-12-05): "fv1"** (the chat's
  recommendation): `map_fit_js()` adds one style rule to the page of each
  map file: a map with the keyboard focus has an outline of
  `MAP_FOCUS_OUTLINE` ("2px solid #2761e3", the link color of the pages)
  inside its edge (`MAP_FOCUS_OFFSET`, "-2px"). `map_check_config()` has one
  check more (16 checks). Not chosen: fv2 (no change and a Limitations
  item).
- **The chat's test:** `map_check_config()` 16 of 16; the self-test of STEP
  18.1 26 of 26; the JavaScript of `map_fit_js()` parses (Node 22);
  `site/_quarto.yml` reads as YAML; pandoc reads the changed pages. In the
  built-in browser, on the deployed pages, the chat added the same rule and
  the same link by a script (not saved): the map then shows the blue outline
  after a Tab; the first Tab shows "Skip to the content", Enter goes to the
  content, and the next Tab is in the content. Not tested by the chat: the
  render, the full STEP 18.2 and the map files.
- **The run (the author, 2026-12-05):** scripts/11 (STEP 18.2 not run: 3
  files newer than the render, as expected), scripts/12, `quarto render
  site`, scripts/11. STEP 19.1: the MAP_* settings 16 of 16; `fig_01` the
  same; `fig_02` written again (4,027,556 bytes). STEPs 20.1–20.3: the map
  files of `fig_03`–`fig_08` written again (286 bytes more each: the style
  rule). STEP 19.2 57 of 57; STEP 20.4 201 of 201; `tbl_21` 258 of 258. STEP
  18.2 80 of 80 (check l: MD5 8 of 8; check o: 0 and 0 on each page);
  `_site/` 42,336,574 bytes.
- **The commits (the author, 2026-12-05):** `bd7ba0d` (`analysis:`),
  `f6937f9` (`site:`), `89652fc` (`docs:`), pushed. The chat's read of the
  deployed Connectivity page: the link "Skip to the content" is the first
  element of the page, and the map page holds the style rule of fv1.
- **The author's keyboard check after the deploy (2026-12-05): "Everything
  works as expected."** Task 21.7 is done.

### 2026-12-05 (3) — Week 21, tasks 21.2–21.4: the author's texts on the pages; the notes deleted; the A8 keys; f1, s3, sp3, dr2, dd1; the US spelling

- **No Decision, no rule of a Decision, no data layer and no table changed;
  the run is the author's.** Changed: `R/00_config.R`,
  `R/00_functions_site.R`, `R/00_functions_pinch.R`,
  `scripts/07_connectivity.R`, `scripts/09_model_suitability.R`,
  `scripts/10_check_sdm_connectivity.R`, `scripts/11_build_site.R`,
  `scripts/12_build_maps.R`; the seven pages; one line of
  `docs/references.md`. The map files, six PNG files and the note file
  `tbl_03_notes.md` change in the run (s3, sp3 and the US spelling below).
- **The author's edit (2026-12-05):** the author edited parts A and B of
  `docs/week21-text-drafts.md`, and the texts of `index.qmd`, `growth.qmd`
  and `connectivity.qmd` on the pages. The author's request: put the edits
  on the pages, delete the "Draft (chat)" notes, and keep all the sentences
  of A8.
- **The transfer:** the chat replaced each old block on the pages (A4–A6,
  B1–B8) with the block of the author. A script of the chat checked that
  each block of the drafts file is now on its page. The frame titles have no
  prefix "Interactive map:" or "Interactive chart:" now (the author's edit;
  task 21.7 looks at the frame titles).
- **The notes:** 23 "Draft (chat)" notes before; the author deleted 3, the
  chat deleted 18 and made 2 into plain sentences with their links: the
  Limitations of the Methods page (the section "Limitations" of
  `methodology.md`) and the data sources of the Data page
  (`docs/data-sources.md`). Check o of STEP 18.2 (dn1) must now give 0 notes
  on each page.
- **A8 (the author: keep all):** a new function `site_vars_text()` writes 17
  keys into `site/_variables.yml` from 4 committed tables. Two new names in
  `SITE_VARS_TABLES`: `t15c` (`tbl_15_occ_cleaning`) and `t19ps`
  (`tbl_19_sdmres_phase2_summary`). Two new settings: `SITE_VARS_REGIONS`
  (the four landscape complexes of the text) and `SITE_VARS_P2_SURFACE`
  ("main").
  - The keys: `growth.change_total`, `growth.n_change`; `growth.ci_abs`,
    `_pct` and the same for `sg`, `wg` and `ne`; `fig03.n_sets`,
    `fig03.n_pendant`; `fig04.n_raw`, `fig04.n_clean`; `fig07.p2_label`,
    `fig07.p2_n_in`, `fig07.p2_n_pairs`.
  - The values (the chat's test on the committed tables): a gain of 651
    tigers in 49 reserves; Central India and Eastern Ghats 282 (59.7 %),
    Shivalik-Gangetic 239 (58.9 %), Western Ghats 108 (19.8 %), North-East
    Hills 22 (13.2 %); 3 sets of joined nodes, 6 pendant nodes; 300 of 4,606
    tiger records; the pair rule "differs" (51 of 106).
  - The guards (the function stops): the landscape rows and the state rows
    of `tbl_02` give other sums of change_abs or n_change_abs, or the sum is
    not above 0; a region of `SITE_VARS_REGIONS` has no row, or a change
    that is not above 0 (the text says "gained" and "grew"); a landscape
    complex with a value is not in `SITE_VARS_REGIONS` (the text names each
    complex with a value); a node has two values of set_id or pendant; the
    clean count is above the raw count; the label is not "agrees" or
    "differs", or does not agree with label_agrees; the number of the lowest
    pairs is not the number of the pairs of Decision 17.
  - The self-test of STEP 18.1 has one check more (26 of 26 in the cloud).
  - The sentences are the chat's words, for the author's edit: the Story
    page (the item Growth); the Growth page (a new paragraph: the gain and
    the four complexes); the Connectivity page (the sets and the pendant
    nodes); the Habitat page (the cleaning count); the Check page (the pair
    rule). The names of the complexes are the panel names of `fig_01`
    (scripts/05). The Growth text says that a percent uses only the reserves
    with an estimate above 0 in their first round: for Shivalik-Gangetic,
    n_change_abs is 8 and n_ratio is 7 (Decision 9).
- **The points for the author, and the author's answers (2026-12-05): "f1,
  s3, dr2, dd1"**:
  - f1: the grammar slip of A5 ("not published due to sensitivity reasons
    record in the sensitive-data policy") is now "not published, for
    sensitivity reasons (the sensitive-data policy)".
  - s3: the US spelling "modeled" in the published texts of the pages (30
    words, the frame titles included) and of the map files:
    `MAP_LABEL_MODELLED` is "modeled, not observed"; `MAP_FIG03_TITLE`,
    `MAP_FIG03_GROUPS`, `MAP_FIG45_TITLE`, `MAP_FIG07_TITLE`,
    `MAP_FIG08_TITLE`, `MAP_FIG07_HEADINGS`, `MAP_FIG08_HEADING`; the name
    of one check of STEP 20.4. The names in the code, the comments and the
    docs keep "modelled". The label rule of the Decisions ("modelled, not
    observed" with each path, current and pinch point) is the same rule;
    only the spelling of the published label changes. The map files are
    written again: scripts/12 is in the run.
  - dr2: "(Decision 4)" deleted from the item "Outlines" of `fig_04`, as in
    `fig_06` and `fig_07`. The other three references stay (`fig_01`:
    Decision 6; `fig_03`: Decisions 17 to 20, Decision 20).
  - dd1: the author deleted `docs/week21-text-drafts.md` (it was not
    committed). The texts are on the pages and in `R/00_config.R`.
  - An error of the chat: when it offered s3, it did not name the outputs of
    the analysis scripts that hold "modelled" and are on the site: the
    static PNG files of `fig_03` (scripts/07), `fig_04` and `fig_05`
    (scripts/09), `fig_07` and `fig_08` (scripts/10), and the note file
    `tbl_03_notes.md` (scripts/07 STEP 12.6; two words on the Connectivity
    page). The chat then offered sp1 ("modelled" everywhere again), sp2
    (keep s3 as it is) and sp3 (the US spelling also in the analysis
    outputs), and recommended sp1.
  - The author's answer (2026-12-05): **sp3**. The chat changed the
    published strings: scripts/07 STEP 12.7 (the title, the subtitle, two
    caption parts and the legend title of `fig_03`), scripts/09 STEP 16.2
    (the title of `fig_04` and `fig_05`), scripts/10 STEP 17.3 (the legend
    titles of `fig_07` and `fig_08`, the caption part "modelled" and the
    title of `fig_07`), and `pinch_table_note()` (two lines of
    `tbl_03_notes.md`). The names in the code (for example
    `fig_txt$modelled`), the comments, an error message of
    `R/00_functions_sensitive.R` and the docs keep "modelled". The other UK
    spellings of the site (for example "colour", "grey", "licence",
    "neighbour") stay; the titles of the works in the reference list keep
    their own spelling.
  - The run of sp3: scripts/07, 09 and 10 run again with their run switches
    as they are (scripts/07: `RUN_RESISTANCE`, `RUN_LCP_SMOKE` and
    `RUN_ROAD_CELLS` FALSE; scripts/09: `RUN_GRID`, `RUN_COVARIATES` and
    `RUN_FIT` FALSE; scripts/10: `RUN_PHASE2` TRUE). STEPs 12.6 and 12.7 of
    scripts/07 use the objects of the steps before them, so scripts/07 runs
    in full (the paths, the network and the pinch points again). The chat
    does not know the run time of scripts/07 (no record in the docs). The
    expected change in git: the five PNG files and `tbl_03_notes.md`, and
    perhaps a QA table that holds the size of a figure; any other changed
    table is a finding to check before a commit.
- **The US spelling (the author, 2026-12-05: "Yes, I want all US spellings
  please"):** the chat searched the published texts for the UK forms (-our,
  -re, -ise, -ogue, the double l, "grey", "licence", "judgement" and others)
  and changed them to the US forms:
  - The pages: 51 words ("color", "gray", "neighbor", "center", "judgment",
    "license", "normalized", "summarized", "relabeling"); not in code spans,
    links or shortcodes.
  - The map texts: the label "Fewer than N neighbors" of `fig_06`
    (`MAP_FIG06_LABELS`). The reference list: the group label "Papers,
    reports, books and pages of organizations" (`SITE_REFS_GROUPS`) and
    "Gray literature" in one entry of `docs/references.md` (the only UK form
    of the list that is not in the title or the name of a work).
  - The texts of the figures: `fig_03` (scripts/07: "neighbor", "center",
    "judgment"), `fig_04`–`fig_06` (scripts/09: "Color", "Neighbors",
    "centers", "neighbors", "relabeling", the legend label of `fig_06`),
    `fig_07` and `fig_08` (scripts/10: "neighbors", "neighbor", "Color",
    "centers", "Gray dashes", "gray dashes"). So the PNG file of `fig_06`
    changes too (six PNG files).
  - The variable `fig06.qa_shares` ("the queen neighbors",
    `R/00_functions_site.R`, with its self-test value) and `tbl_03_notes.md`
    ("neighbor", "judgment").
  - Not changed: the titles and the names of the works in the reference
    list, and the names of organizations; the names in the code (for example
    `few_neighbours`, `scale_colour_manual`), the keys of the tables (for
    example the item "neighbours" of `tbl_18_gistar.csv`), the comments, the
    console text, the error messages and the names of the QA checks; the
    reading notes of `tbl_18_gistar.csv`; the docs (except the one line of
    `references.md`).
  - The chat's test in the cloud: the self-test of STEP 18.1 26 of 26;
    `map_check_config()` 15 of 15; the scripts parse; the note file is ASCII
    with no UK form; the reference list: 214 entries, 205 listed, the guards
    11 of 11, "Gray literature" 1 time; pandoc reads each page; no UK form
    on the pages.
- **The chat's test in the cloud (R 4.3.3, pandoc 3.1.3):** the R files
  parse; the self-test 26 of 26; `site_vars_text()` gives the 17 keys from
  the committed tables; each `{{< var >}}` key of the pages is a key of the
  file or a new key; pandoc reads each page; no shortcode in an HTML
  comment; no CR; 0 "Draft (chat)" and 0 "Placeholder" on the pages; no word
  of the AI-word list in the added lines. Not tested by the chat: the full
  STEP 18.1 and STEP 18.2, and the render. After f1, s3 and dr2: the
  self-test 26 of 26; `map_check_config()` 15 of 15; `scripts/12` parses;
  pandoc reads each page; no "modelled" on the pages. Not tested by the
  chat: the map files. After sp3: scripts/07, 09 and 10 and
  `R/00_functions_pinch.R` parse; `pinch_table_note()` gives 32 ASCII lines
  with "modeled" 2 times and "modelled" 0 times. Not tested by the chat:
  the runs of scripts/07, 09 and 10 (they need the files under `data/`).
- **The run (the author, 2026-12-05):** scripts/07, 09 and 10, each in a new
  R session; then scripts/11, scripts/12, `quarto render site`, scripts/11.
  The first run of scripts/11 stopped before STEP 18.2 as it must (16 files
  of site/ newer than the render).
  - STEP 18.1: the self-test 26 of 26; the settings 13 of 13; the guards 11
    of 11; the variables 84 keys (67 and the 17 of A8), each used by a page;
    the reference list 205 works (the guards 11 of 11); the six PNG files
    copied; the note file written.
  - STEP 19.1 `fig_01` and `fig_02` the same (not written); STEP 19.2 57 of
    57; STEPs 20.1–20.3 the maps of `fig_03`–`fig_08` written again (the
    check boxes of `fig_03`: "Modeled paths, Nodes, Road pinch points"; the
    class "few_neighbours" of `fig_06`: 40 cells); STEP 20.4 201 of 201;
    `tbl_21` 258 of 258 (86 hand-made).
  - STEP 18.2: 80 of 80 (one row more than before: the A8 row of the
    self-test). Check e: 79 of 79 links (the new link to
    `docs/data-sources.md`). Check o: 0 "Placeholder" and 0 "Draft (chat)"
    on each page. Check l: MD5 8 of 8. `_site/` 42,329,866 bytes.
  - git (the chat's read-only `git diff`): only the expected files changed.
    The six PNG files (`fig_03`–`fig_08`); `tbl_03_notes.md` (4 lines); the
    map files of `fig_03`–`fig_08`; `tbl_20` and `tbl_21`; and five QA
    tables of scripts/09 and 10 (`tbl_16_sdm_qa`, `tbl_16_sdm_pred_qa`,
    `tbl_18_gistar_qa`, `tbl_19_sdmres_qa`, `tbl_19_sdmres_phase2_qa`), in
    each of which only the count of the files under `outputs/` changed ("0
    of 84 files"; before 71, 79 or 81). No table of results changed:
    scripts/07, 09 and 10 give the same results on a new run.
- Tasks 21.2, 21.3 and 21.4 are done (their "Done when" items pass).
- **Next (the author):** the commits (`analysis:`, `site:`, `docs:`) and one
  push, which deploys the site; the author's look at the deployed pages.
  Then tasks 21.7, 21.8 and 21.9.

### 2026-12-05 (2) — Week 21, tasks 21.2–21.4 and 21.6: the look on a phone; the legend button (nw1 (iii)); the chart text (ft1); the cells; the draft texts on the pages

- **No Decision, no rule of a Decision, no data layer and no table changed;
  the run is the author's.** Changed: `R/00_config.R`,
  `R/00_functions_map.R`; the seven pages and `site/_quarto.yml`;
  `docs/week21-text-drafts.md` (not committed).
- **The author's look (2026-12-05, a phone and a wide screen) and
  requests:** the text of the `fig_01` chart is too small ("needs
  significant increase in size"); the legend of `fig_02` is too narrow, so
  the map goes out over the sea and is twice as long on a phone ("Increase
  the legend width (by 2 seems reasonable)"; no change on a wide screen);
  the legends of `fig_03`–`fig_08` cover about 2/3 of the map on a phone
  (India shows); thin vertical lines like a grid on a phone in `fig_04`,
  `fig_05` and `fig_07` (not on a wide screen); "One idea: Turn off legend
  by default but allow user to make it visible"; "Please include the draft
  text. I will read it as required after publishing and make changes."
- **The changes** (the chat's choices inside the requests; each can be
  changed by one value):
  - nw1 (iii), the legend button: `map_fit_js()` (the hook of each Leaflet
    map) adds a button "Legend" (`MAP_LEGEND_BUTTON`) below the legend of
    each map (the control of the class `legend`: `fig_02`–`fig_08`). The
    legend shows at the load only in a frame of `MAP_LEGEND_OPEN_MIN_PX`
    (600) px or wider, so a wide screen does not change; on a phone it is
    hidden until the reader taps the button. The button runs before the fit,
    so the fit leaves room only for a legend that shows. A large value hides
    the legend at the load on each screen (the author's idea in full). The
    QA reads the data of the hook, not its code, so no check changes. The
    last item of the Limitations (the legend on a narrow screen) is deleted,
    as lm1 said.
  - The frame of a map on a narrow screen is 560 px high (was 780 px;
    `_quarto.yml`), because the legend is hidden at the load.
  - `fig_02`: `MAP_FIG02_LEGEND_WIDTH_PX` 300 (was 150).
  - ft1, the chart `fig_01` (the interactive chart only; the PNG of
    `scripts/05` does not change, P1): drawn at 5.5 in wide (was 9 in), with
    larger text (`MAP_FIG01_TEXT_PT`: the reserve names 9 pt, was 7; the
    title 13; the legend 9.5; the caption 8.5) and the panels in proportion
    to their bars (`facet_wrap(space = "free_y")`, ggplot2 4.0.0 or later;
    with equal panels, the 22 bars of Central India did not fit); the
    subtitle and the caveat wrap (`MAP_FIG01_WRAP`); the height 2.0 + 0.17
    in for each bar + 0.25 in for each panel (11.16 in). Its frame on the
    Growth page: at most 640 px wide, `aspect-ratio` 0.49 (was 900 px and
    0.75). The chat's estimate of the text on a screen: the reserve names
    about 8 px on a phone of 360 px (were about 4 px) and about 15 px in a
    frame of 640 px (were about 10 px in 900 px). The chat's test: a PNG of
    the same plot (ggplot2 3.4.4, with `facet_grid` for the free space) at
    360 px and 640 px wide.
  - The lines on a phone, the chat's reading (not seen by the chat): the
    cells had a fill opacity of 0.9 and a line of 0.5 px in the colour of
    the fill, also at 0.9; on each shared edge the two lines overlap, so the
    edges are darker than the cells, and where a cell is only about 2 px
    wide (a phone, the zoom 3.5) the edges show as a grid. The light cells
    of `fig_06` hide it. `MAP_CELL_OPACITY` = 1 for the cells of
    `fig_04`–`fig_07`; the QA of the cells checks it (was
    `MAP_FILL_OPACITY`, which stays for the reserves of `fig_03`). The
    author's look on a phone confirms it.
  - Task 21.4, the texts of the map files: the drafts of part C of
    `docs/week21-text-drafts.md` in `R/00_config.R` (the titles of `fig_01`,
    `fig_02`, `fig_03`, `fig_06`, `fig_07` and `fig_08`, the subtitle of
    `fig_01`, one legend label of `fig_03`, one path label of `fig_08`).
  - Tasks 21.2 and 21.3, the draft texts on the pages: the Story page and
    the text of each page (part A; each "Placeholder" note becomes a "Draft
    (chat)" note); the captions as a short paragraph and a list, and the
    frame titles (part B); a short HTML comment on each page (B9, with no
    shortcode). Each number is a key of `_variables.yml` (67 keys; each used
    key is in the file). The notes now: 0 "Placeholder", 23 "Draft (chat)".
- **The chat's test:** the R files parse; `map_check_config()` 15 of 15
  (with a new guard of the values above); the JavaScript of the hook parses
  (Node 22); the ggplot of the chart builds (ggplot2 3.4.4, so without the
  free space); each page converts with pandoc (the frames, the descriptions
  and the PNG links as before). Not tested by the chat: Leaflet in a
  browser, ggiraph, and the full hand-made cases.
- **The run (the author, 2026-12-05):** STEP 19.1 — the `MAP_*` settings 15
  of 15, the guards 7 of 7, `fig_01` 6 of 6 (the SVG 5.5 x 11.16 in; 210,278
  bytes); STEP 19.2, 57 of 57; STEPs 20.1–20.3, each map file written again;
  STEP 20.4, 201 of 201; `tbl_21`, 258 of 258 (86 of them hand-made checks);
  STEP 18.2, 79 of 79 (check l, MD5 8 of 8; check n, 205 items; check o: 0
  "Placeholder" and 23 "Draft (chat)", as the count of the chat). The map
  files of the frames of each page, raw: Growth 4,237,548 bytes,
  Connectivity 4,640,680, Habitat 19,932,788, Check 10,868,379; `_site/`
  42,340,677 bytes.
- **The commits (the author, 2026-12-05):** `1965763` (`analysis:`),
  `090c28b` (`docs:`), `edd4ff8` (`site:`), pushed (the branch `main` and
  its remote branch are at the same commit: a read-only `git status` of the
  chat, with no fetch).
- **The author's look after the deploy (2026-12-05): "Yes, looks good
  now."** — on a phone and on a wide screen, after the checks that the chat
  named (the button "Legend", the frame of 560 px, no lines between the
  cells, the chart text). Task 21.6 is done: tc2, nw1 (i)–(iii), dn1, the
  mark of the Story line, the author's look on a phone, the QA.
- **Next:** the author reads the published draft texts and edits them (tasks
  21.2–21.4; 23 "Draft (chat)" notes); the six sentences of A8 need new
  keys, if the author wants them. Then tasks 21.7 (accessibility and QC),
  21.8 (docs, the Week-22 plan) and 21.9.

### 2026-12-05 — Week 21, tasks 21.2–21.4 (preparation): the layout (dc1, tb1), the hover labels (hl2), `MAP_MIN_ZOOM` 3.5, and the draft texts

- **No Decision, no rule of a Decision, no data layer and no table changed;
  the run is the author's (below).** Changed: `site/_quarto.yml` and
  `site/methods.qmd` (dc1, tb1);
  `R/00_config.R`, `R/00_functions_map.R` and `scripts/12_build_maps.R`
  (hl2; nw1 (ii)). New, not committed: the working file
  `docs/week21-text-drafts.md`.
- **The author's look at the deployed site (2026-12-05, two screenshots of
  the Methods and Data pages): "Something is wrong with the formatting."**
  The chat's reading:
  - the column "D" of the table of the Decisions takes half the width. When
    a row of a pipe table is longer than 72 characters, Quarto (pandoc) sets
    the widths of the columns from the dashes of the line below the header;
    `|---|---|` gives 50 % and 50 %. The rows were long since Week 18;
  - tc2 (task 21.6) limits the paragraphs and the list items to 60ch, but
    the notes (callouts), the headings with their rules and the tables keep
    the body width of ly1 (1200 px). The text of a note is smaller, so its
    60ch is narrower. The text column and the boxes do not align. An error
    of the chat: the rule was written as the words of tc2, with no look at
    the other elements (the chat has no Quarto render).
- **The questions, and the author's answer (2026-12-05): "dc1, tb1, hl2"** —
  each the chat's recommendation.
  - **dc1:** the column "D" narrow (10 % and 90 %, from the dashes
    `|-----|---…|`), and the table at the width of the text (a div of the
    class `tn-text`). (Other options: dc2, the narrow column at the full
    width; dc0, no change.)
  - **tb1:** one width for each block of text — `main p, main ul, main ol,
    main .callout, main h2, main h3, main h4, main .tn-text { max-width:
    38rem; }` — about 60ch of the body text (about 646 px with a root size
    of 17 px; the chat's estimate, not measured); the frames and the data
    tables keep the width of ly1. It replaces the rule `main p, main li` of
    tc2. (Other options: tb2, the notes and the headings at the full width
    with long lines in the notes; tb3, the body at 800 px for each page,
    which undoes ly1; tb0, no change.)
  - **hl2:** readable labels in the hover texts of the maps, from a list in
    `R/00_config.R`. (Other option: hl1, the column names.)
- **hl2, the code.** `MAP_HOVER_LABELS` (33 labels, drafts; the author's
  edit is in task 21.4); `map_field_label()`; `map_hover_html()` and
  `map_pinch_tip()` write the label of a field that has one (an argument
  `labels`); `map_qa_tip_fields()` names a label by its field, so the QA of
  STEPs 19.2 and 20.4 keeps its checks by field (a wrong label fails them);
  `map_labels_ok()` and a guard of `map_check_config()` (unique labels; no
  ":" and no HTML character; no label is a field name or a fixed label of a
  cell). Two tests of the hand-made cases of `fig_07` and `fig_08` and the
  guard of the hover texts of `fig_01` in `scripts/12` use the labels now; a
  new check of `map_self_test()`. The chat's test (the cloud workspace, R
  4.3.3 with htmltools; no `leaflet` and no `sf` there, so not the full
  hand-made cases): the 33 labels pass the guard; a label, a field with no
  label and the escape are as expected; each hover list of `fig_01`,
  `fig_03`, `fig_07` and `fig_08` is read back as its fields; four bad label
  lists are refused.
- **nw1 (ii):** `MAP_MIN_ZOOM` is 3.5 (was 4), for the full run of task 21.4
  (the maps use `zoomSnap` 0.1). A browser check of a frame at 320 px
  confirms the value or changes it.
- **The draft texts** (the author's request, 2026-12-04):
  `docs/week21-text-drafts.md` — the text of the seven pages (task 21.2),
  the captions and the frame titles (task 21.3; each item of Decisions 20,
  25, 26 and 27 stays), the texts of the map files (task 21.4). Each number
  is a key of `_variables.yml` (65 keys, all in the file); six sentences
  that need a new key are a separate list. The author: "Draft looks good for
  now"; the author edits and pastes them.
- **Error of the chat (found in the author's run, 2026-12-05):** the
  hand-made case of STEP 19.2 failed ("read and check: a made-up map file
  passes each check"). Its two made-up maps had a literal `minZoom = 4`, and
  the check "zoom" of `map_qa_leaflet()` compares the file with
  `MAP_MIN_ZOOM`, now 3.5. The chat did not search the tests for the old
  value. Fix: the made-up maps use `MAP_MIN_ZOOM`. The other hand-made cases
  build their maps with the real functions, which use `MAP_MIN_ZOOM`. STEP
  19.1 had passed (the maps of `fig_01` and `fig_02` were written again);
  the run stopped before the other maps.
- **AI-word check:** the new text of the code, the pages and this entry has
  no hit of the fallback pattern of 62 words and stems.
- **The run (the author, 2026-12-05, after the fix; a new R session):**
  `scripts/11` (STEP 18.1, no file written; STEP 18.2 not run, two map files
  newer than the render), `scripts/12`, the render, `scripts/11`. STEP 19.1:
  the hand-made case 18 of 18 (with the new check of hl2); `MAP_*` settings
  14 of 14 (with the guard of the labels); the guards 7 of 7; `fig_01` and
  `fig_02` the same as in the first run. STEP 19.2: 57 of 57. STEPs
  20.1–20.3: the six other map files written. STEP 20.4: 201 of 201;
  `tbl_21`, 258 of 258 (86 of them hand-made checks). Each map file has the
  minimum zoom 3.5 (check "zoom"). R13 as before (170 of 200 pinch points
  more than 0.5 km from the line; the maximum 6.52 km). STEP 18.2: 79 of 79;
  check l, MD5 8 of 8; the notes as before (the author's texts are not in
  yet). The map files of the frames of each page, raw: Growth 4,236,247
  bytes, Connectivity 4,639,765, Habitat 19,930,021, Check 10,866,642 (the
  labels add about 74 kB to `fig_03` and about 22 kB to the Check page);
  `_site/` 42,322,056 bytes.
- **Next:** the commits of this run (`analysis:`, `docs:`, `site:`; the push
  deploys the layout of dc1 and tb1, the labels and the zoom). Then the
  author's look at the deployed pages, also on a phone (task 21.6: a map
  frame at 320 px with the zoom 3.5; the legend, nw1 (iii)). Then the
  author's texts (tasks 21.2–21.4) and one more full run.

### 2026-12-04 — Week 21, tasks 21.5 and 21.6: lm1 and rl2; the site edits of task 21.5 and the site part of task 21.6 (the code and the pages; no run)

- **No Decision, no rule of a Decision, no data layer and no table changed;
  no run on the project machine.** Changed: `R/00_config.R`,
  `R/00_functions_site.R` and `scripts/11_build_site.R` (rl2; dn1);
  `docs/references.md` (the tags of rl2; the citation of Lei et al. 2023);
  the pages `index.qmd`, `growth.qmd`, `connectivity.qmd`,
  `suitability.qmd`, `check.qmd`, `methods.qmd` and `data.qmd`, and
  `site/_quarto.yml`.
- **The questions, and the author's answer (2026-12-04): "lm1, rl2"** — each
  the chat's recommendation. The other options are in the chat's message of
  the questions; this entry does not repeat them.
  - **lm1:** the Limitations section of li1 is a list of about 15 items in
    words, a "Draft (chat)" section after the table of the Decisions (lp1),
    with only the keys that `_variables.yml` has already, and a link to the
    full list.
  - **rl2:** `scripts/11_build_site.R` builds the list of the Data page from
    `references.md`: the verified entries only (uv1), the citation only,
    each work once, in the groups of rg1, from a type tag on each entry. The
    count of the entries that are not verified is a key of `_variables.yml`.
    Guards stop the run if an entry has no tag, or if an entry that is not
    verified is in the list.
- **rl2, the code.**
  - `R/00_config.R`: a block `SITE_REFS_*` (the file, the include file
    `_references.md`, the page, the id of the section, the form of a tag,
    the tag `dup`, the labels of the groups, the letters of the sort);
    `SITE_QA_NOTE_LABELS` and `SITE_QA_FINAL` (dn1).
  - `R/00_functions_site.R`: `site_refs_parse()`, `site_refs_select()`,
    `site_refs_sort_key()`, `site_refs_autolink()`, `site_refs_lines()`,
    `site_vars_refs()` and `site_refs_check()` (11 guards); for STEP 18.2,
    `site_qa_section_items()`, `site_qa_yml_value()` and
    `site_qa_note_count()`. `site_qa_page()` gives the text of the bold
    elements of a page. The header of `_variables.yml` names
    `references.md`.
  - STEP 18.1: a guard that the reference file is `docs/references.md`; the
    list goes to `site/tables/_references.md`, an include of the Data page,
    so the guards of the includes and the scan of `site/` know it; the keys
    `refs.n_listed` and `refs.n_not_verified`.
  - STEP 18.2: check n — the items of the section "References" of the
    rendered Data page against the key `refs.n_listed`, and no note text in
    an item (a second path: the HTML and the YAML file); check o (dn1) — the
    notes "Placeholder" and "Draft (chat)" on each page: a count with
    `SITE_QA_FINAL` = `FALSE`, a fail for a count above 0 with `TRUE`.
  - The hand-made cases: three new checks in STEP 18.1 (a made-up reference
    file: the parse, the list, the guards, and four faults that the guards
    find) and two in STEP 18.2 (a made-up page and a made-up YAML file).
  - An entry is a paragraph that does not start with "#" or "*(" and that
    holds a note "Verified <date>" or "Not verified". The citation is the
    text before the first note "*(" (and before a middle dot just before
    it). The sort key has no marks of Markdown, the letters with a mark
    folded (`SITE_REFS_FOLD`), lower case, ASCII only; the sort is in byte
    order, so the order is the same in each locale. A web address becomes a
    link of Markdown, `<address>`.
- **The tags (rl2).** The first line of each of the 214 entries of
  `references.md` is a tag `<!-- ref: <type> -->`; a dated legend note at
  the top of the file gives the types. The counts: paper 109 (1 of them not
  verified), software 51, news 25, data 13, forum 8, dup 8. The chat's
  choices:
  - a work is one document: the same DOI, or the same title from the same
    source. The 8 dup entries: Jhala et al. 2015 (the entry with the address
    of the report stays); Yumnam et al. 2014 (the entry with all the authors
    stays); the short entry of Qureshi et al. 2014 that points to the full
    entry; the second entries of Times of India 2015 and of Variyar 2023;
    the `maxnet` source entry that the longer source entry covers; the
    second entry of the `maxnet` 0.1.4 manual; and the note on the option
    `grid: body-width` (its record is the Quarto page "Page Layout", which
    is in the list);
  - works of their own: the chapter "Materials and Methods" of Qureshi et
    al. 2014 (a document of its own), the help pages, the vignette and the
    NEWS file of one package, and each page of the Quarto documentation;
  - two labels of rg1 are longer: "Papers, reports, books and pages of
    organisations" (it holds the brief notes of NTCA, a page of a forest
    department, the MEE portal of WII and a CEPF project page) and "News and
    web articles" (it holds two articles of the Wildlife Conservation
    Trust). The label of the forum group is the text of rf1;
  - 6 forum entries keep their notes "not to be cited on the site" (or the
    same words); rf1 (the author, 2026-12-01) puts the forum posts and the
    user answers on the site as a group of their own, so the list holds
    them;
  - Lei et al. 2023: the note of rc1 asks to cite the published version on
    the site. The citation now gives the arXiv preprint and the published
    version (*IEEE Transactions on Visualization and Computer Graphics*,
    30(2), 1592–1607, 2024), with a dated note.
- **The pages.**
  - Methods: rows 28 and 29 of the table are the rows of the table "Fixed
    Decisions" of `handoff.md`, word for word (problem 2 of task 21.1; the
    two rows have the same MD5 in the two files); the HTML comment says so.
    A section "Limitations" (lm1): 16 items in five groups (Growth 2,
    Connectivity 4, Habitat 4, Check 1, The site 5), with the keys
    `fig02.not_drawn`, `fig04.n_hatch`, `fig04.n_model_cells`, `fig07.n_mat`
    and `fig07.n_cmp`, and a link to `methodology.md`. The last item (the
    legend on a narrow screen) stays only if nw1 (iii) gives no button that
    closes the legend.
  - Data: the results of the check of the data sources (2026-12-03) — the
    GBIF licence, CC BY-NC 4.0, the licence of the download (two lines); the
    terrain tiles: the attribution page, its example credit line, and that
    the sources of the tiles of India are not checked; the year of the gHM
    paper (2025); the DataMeet credit and its address; Chapter 4 of ISFR
    2021. The section "References": a "Draft (chat)" note; a sentence with
    `refs.n_listed` and `refs.n_not_verified` and a link to `references.md`
    (uv1); the include.
  - Task 21.6, the site part. tc2 and nw1 (i): three CSS rules in the style
    block of `_quarto.yml` — `main p, main li { max-width: 60ch; }`, and the
    test rule of task 21.1 for code and links. Check b of STEP 18.2 compares
    the whole block with the style of each page, so the check follows the
    change. hd1: words for the headings of the figure and table sections of
    the Growth, Connectivity, Habitat and Check pages, from the frame titles
    and the tables; the link line of each figure now names its file; a
    "Draft (chat)" note on each of the four pages (the author's edit: task
    21.3). dn1: a "Draft (chat)" note above the line of the Story page.
  - The notes on the pages now: 8 "Placeholder" and 16 "Draft (chat)" (Story
    1, Growth 2, Connectivity 2, Habitat 4, Check 3, Methods 2, Data 2).
- **The test of the chat** (the cloud workspace, R 4.3.3 in a UTF-8 locale,
  with xml2; the staged code, `references.md` and the pages; no other file
  of the project machine): the hand-made case of STEP 18.1, 25 of 25; of
  STEP 18.2, 15 of 15. On the tagged `references.md`: 214 entries (213
  verified, 1 not verified), 205 works in the list (paper 108, data 13,
  software 51, news 25, forum 8); the 11 guards pass; a tag left out and a
  dup tag changed to `paper` each stop the guards, as they must. Pandoc
  3.1.3 (not Quarto) on the Data page with the include: 205 items in the
  section "References", no item with a note. Checks n and o on a made-up
  `_site/`: n passes; o gives the counts, and fails with `SITE_QA_FINAL` =
  `TRUE`. Quarto and the full run are the author's.
- **Errors of the chat** (found by its own tests, before the files went to
  the project machine): the edit tool wrote some new string literals of the
  R code with non-ASCII characters in place of `\u` escapes; each new string
  literal of R code is now ASCII with `\u` escapes, as in the other code.
  The first fold list had 35 plain letters for 34 letters with a mark
  (`chartr()` stopped).
- **AI-word check:** the added lines of `docs/`, `site/`, `R/` and
  `scripts/` have no hit of a fallback pattern of 62 words and stems, built
  again by this chat ("robust" and "landscape" are not in it). The stem
  "elevat" matches only the data term "elevation".
- **The run (the author, 2026-12-04).** STEP 18.1: the hand-made case 25 of
  25; the `SITE_*` settings 13 of 13; the guards 11 of 11; the rl2 guards 11
  of 11; 214 entries (213 verified, 1 not verified, 8 dup), 205 works in the
  list (paper 108, data 13, software 51, news 25, forum 8), the same counts
  as the chat's test; `_references.md` and `_variables.yml` written (67
  keys, each used by a page); the scan 5 of 5. Then `quarto render site`.
  The second run: STEP 18.1 wrote no file; STEP 18.2, 79 of 79 (40 of them
  hand-made checks): check n, 205 items and `refs.n_listed` 205, no item
  with a note; check o (the notes "Placeholder" + "Draft (chat)"): Story
  1+1, Growth 1+2, Connectivity 1+2, Habitat 2+4, Check 1+3, Methods 1+2,
  Data 1+2; check e, 78 of 78 links to the repository; `_site/` 42,222,813
  bytes.

- **The commits (the author, 2026-12-04):** `0297ca0` (`analysis:`, the code
  and `tbl_20_site_qa.csv`), `4e33b1b` (`docs:`), `69865d7` (`site:`),
  pushed: the branch `main` and its remote branch are at the same commit (a
  read-only `git status` of the chat, with no fetch). The push deploys the
  site; the chat did not see the result of the Action. Task 21.5 is done:
  each entry on the site is verified, and the render passes. Task 21.6 stays
  open (nw1 (ii) in the full run of task 21.4; the author's look on a
  phone).

- **Next:** the author checks that the Action is green and looks at the
  deployed Methods and Data pages; then tasks 21.2–21.4 (or2): the author's
  text and edits of the drafts, with one full run of the maps at the end of
  task 21.4 (nw1 (ii), `MAP_MIN_ZOOM` 3.5).

### 2026-12-01 — Week 21, task 21.5 (in progress): the answers pd1, uv1, rf1, rg1, li1; the policy sentence; the reference check, batches 1–11 (complete); rc1 (done); the check of the data sources

- **No Decision, no data layer, no table, no script and no site file
  changed; no run.** Changed: `docs/sensitive-data-policy.md` (pd1),
  `docs/references.md` (batches 1–11 of the check) and
  `docs/data-sources.md` (the licence lines, 2026-12-03).
- **The reading of the author's message (2026-12-01):** "Start 12.5" is
  read as task 21.5, and "List all entries in references.md" as the answer
  to the question of the scope: the Data page lists all entries of
  `references.md`. The chat stated this reading in its reply (the gotcha
  "a short answer can be read in two ways").
- **The check of the policy sentence (problem 5 of task 21.1).** The
  sentence of §3: "Bobcat-style finer publication is allowed for tigers at
  reserve scale, because reserve boundaries are public. The publish floor
  still applies to any sub-reserve continuous surface." The chat's result:
  it adds no rule.
  - Its first part allows values at reserve level; the second rule of §3
    ("aggregated … to reserve level or grid cell") allows them already.
    The published reserve tables (`tbl_01`, `tbl_03`,
    `tbl_15_occ_by_reserve`, `tbl_17`) follow that rule and their own
    Decisions.
  - Read alone, the first part allows a tiger count of 1 or 2 for a
    reserve; the rule "Watch small-n" and Decision 22 point 9 suppress it.
  - Its second part repeats the first rule of §3, which holds for each
    published continuous surface, not only one inside a reserve.
  - "Bobcat-style" is a term of the Bay Area project; this repository does
    not define it.
  - No conflict with the rule for the modelled paths and crossings (that
    rule is about positions between reserves).
  - No Decision, script, page or table refers to the sentence (a search of
    the repository).
- **The scope of the reference list (the chat's count).** 212 entries in
  29 sections, about 186 works (17 works are in two or more sections). By
  type: 52 papers or reports with a DOI, 46 papers, reports or books with
  no DOI on the entry, 29 data sets, pages of an organisation or entries
  with no year, 27 documentation or reference web pages, 26 software,
  package pages or source code, 24 news or press items, 8 forum posts or
  user answers. 53 entries have a DOI; 5 carry the note "not to be cited
  on the site"; about 70 say that only a summary, a snippet, an abstract or
  an extract was read. The Crossref API is not open from the chat's
  workspace (one request, refused), so each check is a web search, a page
  fetch or a PDF of the project.
- **The questions, and the author's answer (2026-12-01): "pd1, uv1, rf1,
  rg1, li1"** — each the chat's recommendation.
  - **pd1:** delete the sentence, with a dated note in §3. (Other options:
    pd2, the sentence in plain words with the small-n rule; pd3, keep it.)
  - **uv1:** an entry that the check cannot confirm is not on the site;
    `references.md` keeps it with the reason; the Data page gives the count
    of such entries and links `references.md`. This agrees with Decision 28
    point 3. (Other option: uv2, listed with "(not verified)", which needs
    an amendment of Decision 28 point 3.)
  - **rf1:** the 8 forum posts and user answers are a group of their own on
    the site, "Forum posts and user answers (read for a process choice; not
    a source of a result)". (Other option: rf2, not on the site.)
  - **rg1:** groups by type (papers, reports and books; data sets; software
    and documentation; news; forum posts), each in alphabetical order, each
    work one time. (Other option: rg2, one alphabetical list.)
  - **li1:** a short Limitations section for a reader of the site (about
    12–15 items: the main items of each stage and the items of the site —
    P4a, the zoom limit, the sizes of the pages, R13, the value of a cell
    on hover, and the narrow screen if nw1 (iii) stays), with a link to the
    full list of 76 items in `methodology.md`. (Other option: li2, all
    items.)
- **pd1, done:** the sentence is deleted from §3 of
  `sensitive-data-policy.md`, with a dated note that gives the reason. The
  open item of `handoff.md` is closed.
- **The check of the references, batch 1** (the sections "Tiger population
  and landscape", "Tiger ranging and connectivity (Decision 11)" and
  "Connectivity methods (Decision 17)": 13 entries, 16 after a split). Each
  entry is verified, and four had errors, now corrected:
  1. the 2022 census report: the editors (Qureshi, Jhala, Yadav and
     Mallick) and the title ("Status of tigers, co-predators and prey in
     India, 2022"); the entry gave "Jhala, Qureshi, Nayak, et al." and "All
     India Tiger Estimation Report 2022";
  2. one entry for four census rounds ("2008–2019"): now four entries, with
     the editors, the titles, the years and the report numbers of the
     citation pages of the PDFs under `data/raw/ntca/`;
  3. Singh & Sen 2015: the subtitle, the journal name ("American Research
     Thoughts"), the issue (8) and a DOI (figshare), from the PDF of the
     project;
  4. Harihar et al. 2017: two co-authors were wrong (the authors are
     Harihar, Chanchani, Pariwakam, Noon and Goodrich).

  Also added: two DOIs (Harihar et al. 2017; Wikramanayake et al. 2011), an
  issue (Sarkar et al. 2016) and the full author list (Hussain et al.
  2022). McRae & Kavanagh 2011: the title of the old entry was not seen on a
  record; the entry now gives the name of the software. `references.md`
  has a note under its title on the form of the new notes.
- **The records read:** the citation pages of the five census PDFs and the
  first page of the Singh & Sen PDF under `data/raw/ntca/` (with
  `pdftotext` on the project machine; public reports, no position); the
  other records through a search tool (snippets).
- **What it means:** 4 of the 13 entries of batch 1 had an error, so the
  check of the other 196 entries is needed before the list goes on the
  site. The census reports are also named in `docs/data-sources.md` and on
  the Data page ("All India Tiger Estimation reports, 2006–2022"); the
  check of the data sources (task 21.5) uses the corrected entries.
- **The check of the references, batch 2 (2026-12-01)** (the sections
  "Week-10 path extremes — literature check (2026-10-03)", "Path comparison
  (Decision 18)" and "Reserve network (Decision 19)": 23 entries). Each
  entry is verified, and four had errors, now corrected:
  1. Sharma et al. 2009: the pages are 909–914 (the entry gave 909–912);
  2. the transboundary TAL report: the authors are Yadav, Jhala, Qureshi,
     Vattakaven and Borah (2014), as the citation line of the report gives
     them; the entry gave the two agencies (NTCA and the Nepal department)
     as the authors, WII as the publisher and no year. The report names
     the Global Tiger Forum as the publisher;
  3. Down To Earth: the author (Moushumi Basu) and the date (3 March 2020)
     are on the page; the entry gave "n.d.";
  4. Jan et al.: the year is 2000 (Transportation Research Record 1725);
     the entry gave 1999. The citation in Decision 18 ("Rejected") is
     corrected, with a dated mark.

  Also added: the full author lists of Sharma et al. 2009 and 2011,
  Johnsingh et al. 2004 (eight authors; the report number RR-04/001) and
  Sarkar et al. 2021; the six authors of the 2026 bioRxiv preprint (Sagar
  et al.); eight DOIs (Sarkar et al. 2021, Goodchild & Hunter 1997, Jan et
  al. 2000, Rayfield et al. 2010, Savary et al. 2022, Brandes 2001, Brooks
  2003, Freeman 1977); the issues of four entries and the volume and pages
  of Savary et al. 2022; two PMIDs (Carroll et al. 2012, Joshi et al.
  2013). The seven web pages (two NTCA brief notes, the Down To Earth item,
  the India Environment Portal clipping, the `grainscape`, `igraph` and
  NetworkX pages) open, and their titles and the statements of the notes
  agree. Brooks 2003: the record shows no author name, and the statement of
  the note is still from the `grainscape` page only. Carroll et al. 2012
  and Urban & Keitt 2001: no DOI was seen in a record.
- **No check for a retraction or a correction notice.** Such a check reads
  the notices at Crossref or PubMed. Both refuse the chat's tools: Crossref
  (batch 1) and the PubMed E-utilities (`robots_disallowed`, one request,
  2026-12-01). The chat did not try another route. No record that was read
  shows a notice. A note under the title of `references.md` says this for
  all entries.
- **Count after batch 2:** 6 of the 29 sections; 39 entries verified, 8 of
  them corrected (4 of 23 in batch 2); about 173 entries to go.
- **rc1 (the author's answer, 2026-12-02):** a check for retraction and
  correction notices at Crossref, at the end of the reference check. The
  chat writes a short script that asks Crossref about each DOI of
  `references.md`; the author runs it once and gives its output to the
  chat (the DOIs, the titles and the notices only; no positions, rule d1).
  (Other option: rc2, no check and a line in the Limitations.)
- **The check of the references, batch 3 (2026-12-02)** (the sections
  "Week-11 network — literature check (2026-10-04)" and "Road pinch points
  (Decision 20)": 16 entries, 17 after a split). Each entry is verified.
  Three had errors, now corrected:
  1. Johnsingh et al. 2009: the authors are Johnsingh, Pillay, Raghunath,
     Osuri and Madhusudan (the record of the Nature Conservation
     Foundation); the entry gave "M., Anand" and did not name Madhusudan.
     The name of the proceedings was not found;
  2. the chapters of Qureshi et al. 2014: the north-east chapter gives
     agriculture on the north bank of the Brahmaputra as the reason why
     Kaziranga lost its connection to Pakke; the note and the table row
     "Pakke + Nameri" said "because of the river". No Decision, table or
     page uses this statement (a search of `docs/` and `site/`);
  3. News On Air 2025: the article is of the morning of the inauguration
     and says that a male and a female tiger will be released; the note
     said "were released".

  Also: the two web articles of the Wildlife Conservation Trust are now two
  entries, with their authors and dates (Mithawala 2021; Variyar 2023); the
  note of the first now follows the words of the article (the corridor is
  the only way for a dispersing tiger to colonise Sahyadri). Added: the
  authors and the days of the Down To Earth (Zumbish) and Outlook Traveller
  (Cheema) items; the full author lists of Singh et al. 2015 (eight) and
  Pariwakam et al. 2018 (four); the full title of WHCWG 2013 and the
  authors of its Chapter 1; the DOI of Singh et al. 2015; four PMIDs; the
  issue of Cushman et al. 2013; the web address of McRae 2012; the report
  number of Jhala et al. 2015 (the same work as the census entry of batch
  1). Three cross-references were out of date and are corrected: the
  "2008–2019 series entry" (now four entries), "Jhala et al. 2023" (now
  Qureshi et al. 2023) and "NTCA & DNPWC" in the table (now Yadav et al.
  2014).
- **Records read in batch 3:** a PubMed connector of the chat (5 records,
  with the publication types); page fetches of 14 web pages; search
  snippets for the rest. The central-India chapter of Qureshi et al. 2014
  did not open with a page fetch (client error); a search snippet of the
  same address shows its title and the section "Ranthambore-Kuno-Madhav".
- **PubMed connector:** for the five papers with a PMID so far (Carter et
  al. 2020, Cushman et al. 2013, Singh et al. 2015, Joshi et al. 2013,
  Carroll et al. 2012) it shows no "Retracted Publication" type. It does
  not show the links to errata, so rc1 stays. It also gave the DOI of
  Carroll et al. 2012 (added to that entry of batch 2).
- **Count after batch 3:** 8 of the 29 sections; 56 entries verified, 11
  of them corrected (3 of 17 in batch 3); about 157 entries to go.
- **The check of the references, batch 4 (2026-12-02)** (the section
  "Week-12 pinch points — literature check (2026-10-10)": 22 entries, most
  of them news items). 21 entries are verified and 1 is not verified. Two
  had errors, now corrected:
  1. Kulkarni 2023 (Deccan Herald): the note and the table row
     "Bhadra–Nagarhole" said that the article names no district and that
     the 26 km stretch is widened to four lanes. The article names
     Dakshina Kannada, but only as the constituency of an MP, and it
     reports the four-lane tenders and the 26 km tender without joining
     them. The result of the row does not change: no source names tigers
     or gives the place of the road;
  2. Variyar 2023: the entry gave "n.d." and "no date on the page"; the
     page gives 20 August 2023 (the same work as in batch 3).

  **Not verified:** Saxena & Habib 2022. The DOI exists (the handle record
  of doi.org) and resolves to a page of Transportation Research Part D;
  the authors and the study are in the Mongabay India report. The title and
  the volume were not seen. The rc1 run (Crossref) will give them.

  Added: the authors and the days of news items (Kulkarni, Karmakar,
  Chandra, Jain and James are now the first element of their entries); the
  title of Patil 2020 (the entry had a description in brackets); the source
  that the KP IAS page names (Telangana Today, not read); the date of the
  WWF-India report on the portal (31 May 2014). The labels in the tables of
  the Week-11 and Week-12 sections follow the new first elements (for
  example "Cheema (2024, Outlook Traveller)").
- **Menon 2019 and Srivastava 2019 (Mongabay India):** a page fetch goes
  to a redirect loop (https to http); search snippets give the data. The
  author of Menon 2019 is from a reprint of the same text (The Bastion,
  Arathi Menon); its day, the night-ban hours and the figures of the
  2004–2007 study were not seen again. The note of the entry says this.
- **Count after batch 4:** 9 of the 29 sections; 77 entries verified, 13
  of them corrected; 1 not verified; about 135 entries to go.
- **The check of the references, batch 5 (2026-12-02)** (the sections
  "Occurrence cleaning (Decision 21)" and "Effort surfaces (Decision 22)":
  23 entries). Each entry is verified. No entry had an error.
  Added: the volume, the issue and the pages of Ranc et al. 2017 (40(9),
  1076–1087); the place, the series and its number for Silverman 1986
  (Monographs on Statistics and Applied Probability 26); the licence of the
  Rajaji dataset (CC BY-NC 4.0); three PMIDs (Phillips et al. 2009,
  Fourcade et al. 2014, Warton et al. 2013); the users and the dates of the
  three forum posts. Updated: the note of the `maxnet` source file said
  that the package was not in `renv.lock`; it is now (0.1.4), and the
  source file of version 0.1.4 (the CRAN mirror on GitHub) gives the same
  default feature classes (`l` below 10, `lq` below 15, `lqh` below 80,
  `lqph` from 80), so the value 80 of Decision 21 point 8 holds for the
  locked version.
- **Records read in batch 5:** the PubMed connector (3 records); the GBIF
  registry API (4 datasets); page fetches of 11 web pages, documentation
  pages and source files; the handle record of doi.org for Diggle 1985;
  search snippets of repository records for the other papers. PubMed
  shows no retraction type for the three papers with a PMID.
- **Count after batch 5:** 11 of the 29 sections; 100 entries verified, 13
  of them corrected; 1 not verified; about 112 entries to go.
- **The check of the references, batch 6 (2026-12-02)** (the sections
  "Model at a coarser grain (Decision 23)" and "Model settings (Decision
  24)": 16 entries). Each entry is verified. No entry had an error in its
  record. Added: five DOIs (Botella et al. 2020, Guisan et al. 2007, Hirzel
  et al. 2006, Radosavljevic & Anderson 2014, Roberts et al. 2017; the
  entries of Botella et al. and Roberts et al. said that the DOI was not on
  the record that was read), the DOI of Warren & Seifert 2011, three issue
  numbers, two PMIDs. Updated: the note of the `maxnet` 0.1.4 manual said
  that the locked version was still to be set; it is 0.1.4. The note of the
  forum thread "Replicating geoprivacy polygons in GIS" now says that the
  user gives the random point as a belief; the iNaturalist source file
  (the entry before it) gives the rule. The `maxnet` source files of
  version 0.1.4 agree with the note of Decision 24 (background weight 100;
  the fields of the object). Radosavljevic & Anderson 2014 and Warren &
  Seifert 2011 are still "not read"; their records are verified.
- **Records read in batch 6:** the PubMed connector (2 records and one
  ID conversion); the handle record of doi.org for Guisan et al. 2007;
  page fetches of 9 help pages, web pages, forum posts and source files;
  search snippets of repository records for the other papers. PubMed shows
  no retraction type for Botella et al. 2020 and Warren & Seifert 2011.
- **Count after batch 6:** 13 of the 29 sections; 116 entries verified, 13
  of them corrected; 1 not verified; about 96 entries to go.
- **The check of the references, batch 7 (2026-12-02)** (the sections
  "Prediction and publication (Decision 25)" and "Gi\* settings (Decision
  26)": 22 entries). Each entry is verified. Two had errors, now
  corrected:
  1. Bivand 2024 (R-sig-Geo): the entry gave the address 029450 and said
     that it was the first message of the thread. 029450 is a reply of 8
     July 2024 by another user that quotes the message of Bivand; the
     message of Bivand (4 July 2024) is 029449, and the thread starts at
     029447. The address is corrected; the four statements of the note are
     in the message of Bivand;
  2. Elith et al. 2010: the note gave the reading of a negative MESS value
     as words of the paper; they are words of the GRASS manual page, which
     quotes the paper only for the first part of the definition. The
     wording of Decision 25 b2 does not depend on who wrote the words.

  Also: the statement of Benjamini & Yekutieli 2001 on positive dependence
  (a "verify" item of the entry) is in the abstract of the paper. The
  records of Elith et al. 2010 and Phillips & Elith 2013 (two other
  "verify" items) are verified. Added: the series, the issue and the DOI of
  Benjamini & Hochberg 1995; the DOI of Benjamini & Yekutieli 2001; the
  full author list of Lei et al. 2023 and the DOI that the arXiv page
  gives; the title, the author and the dates of the Maxent user-group
  thread; three PMIDs. The 0.63 statement is in the Maxent tutorial itself
  (it was first read as a user-group post quotes it).
- **Records read in batch 7:** the PubMed connector (3 records and two ID
  conversions); the handle records of doi.org for three DOIs; page fetches
  of 14 web pages, manual pages, mailing-list messages and PDFs; search
  snippets of records for the other papers. PubMed shows no retraction
  type for Hastie & Fithian 2013, Anselin & Li 2019 and Phillips & Elith
  2013.
- **Count after batch 7:** 15 of the 29 sections; 138 entries verified, 15
  of them corrected; 1 not verified; about 74 entries to go.
- **The check of the references, batch 8 (2026-12-02)** (the sections
  "Figures (task 16.4)", "SDM-based resistance and circuit theory
  (Decision 27)" and "Story site (Decision 28) and the open items of Week
  18": 22 entries). 21 entries are verified, 4 of them with errors, now
  corrected:
  1. Dickson et al. 2019 (the entry "Review: Circuit-theory applications
     to connectivity science and conservation"): the note said that the
     review gives the redundancy ratio (the least-cost distance divided by
     the effective resistance) after McRae et al. 2008. The review gives
     the ratio with no source (page 3) and refers to Koen et al. 2012 and
     Marrotte & Bowman 2017 for the topic. The entry now has the 17
     authors, the journal, 33(2), 239–249, and the DOI, and it is in its
     place under the first author;
  2. McRae et al. 2008: the note said that the review cites this paper for
     the ratio. It does not; the note is corrected;
  3. `circuitscaper`: the entry gave version 0.1.0 from a CRAN mirror that
     was out of date. CRAN gives version 0.2.0 (2026-11-06), which needs
     Julia 1.10 or later. The package is not used (Decision 27 t1);
  4. The Posit forum thread: the title lacked the word "I".

  Decision 27 cited McRae et al. 2008 for the ratio in two places (point
  4, "Redundancy", and the reason d3). Both now cite Dickson et al. 2019,
  with a dated mark. The value, its formula and its use do not change.

  Not verified: the USDA Forest Service record 60335. Its page refuses
  fetch tools and four searches did not find it, so the title, the authors
  and the year are still not known. The reason of Decision 27 b3 also
  cites Wright et al. 2021, which gives the same form R = 100 − 99 × (1 −
  exp(−c × h)) / (1 − exp(−c)) (verified), so the reason stands. The
  record is not to be cited on the site until it is verified.

  Also: Wright et al. 2021 states that the negative linear transforms had
  the poorest fit, and the formula in the entry (a reconstruction) is
  correct; the volume and the pages are added. Added: the five authors,
  the volume and the article number (e01125) of Carroll et al. 2020; the
  DOIs of Machado et al. 2009, Chandra et al. 1996 and Fouss et al. 2007.
  `viridisLite` 0.4.3 and `gdistance` 1.6.5 are still the current CRAN
  versions. The Circuitscape.jl pages were built again on 2026-11-21; the
  facts of the note are the same.
- **Records read in batch 8:** the PubMed connector (3 records and one ID
  conversion); the handle records of doi.org for 3 DOIs; page fetches of
  14 web pages, documentation pages and PDFs; search snippets of records
  and of CRAN pages (the CRAN host and the Treesearch host refuse the fetch
  tool; they were not tried by another route). PubMed shows no retraction
  type for Dickson et al. 2019, McRae et al. 2008 and Machado et al. 2009.
- **Count after batch 8:** 18 of the 29 sections; 159 entries verified, 19
  of them corrected; 2 not verified; about 52 entries to go.
- **The check of the references, batch 9 (2026-12-02)** (the sections of
  Decision 29, task 19.2, task 20.1, tasks 20.5–20.6 and task 21.1: 21
  entries). Each entry is verified. One had an error, now corrected:
  1. The Leaflet API reference: the address without a version
     (`reference.html`) now shows the reference of the prerelease Leaflet
     2.0.0-beta.5, which has the option `renderer` in place of
     `preferCanvas`. The address is now the page of version 1.9.4, where
     the statement of the note is. Choice rn1 of task 20.1 does not
     change; the Leaflet version inside `leaflet` 2.2.3 is still not
     recorded.

  Also: the titles of the two `leaflet` articles are added; the year, the
  publisher and the chapter number of Sievert 2020; the version of the
  `htmlwidgets` NEWS item (1.6.0). The Debian page of the `htmlwidgets`
  source now shows only a browser check; the current source on GitHub
  has the same comment. The defaults of the serializer are in `toJSON2()`,
  not in the text of the vignette source. `ggiraph` 0.9.8 is now on CRAN
  (2026-12-01); it imports `gdtools` 0.5.0 or later, and the project has
  0.6.0. The note of the `leaflet` 2.2.3 source is made exact: the `<i>`
  swatch is for a legend of classes. The Hugo thread shows the gzip header
  for SVG files. The option `grid: body-width` now has a source, the
  Quarto page "Page Layout".
- **Records read in batch 9:** page fetches of 25 web pages, source files
  and documentation pages (two of them twice: after a rate limit, and for
  a second question); search snippets for the book record and the
  `leaflet` NEWS. These sections have no paper and no DOI, so no PubMed or
  doi.org record.
- **Count after batch 9:** 23 of the 29 sections; 180 entries verified, 20
  of them corrected; 2 not verified; 32 entries to go.
- **The check of the references, batch 10 (2026-12-03)** (the sections
  "Tiger movement and landscape resistance (Decision 14)", "Roads
  (Decision 15)" and "Policy (Decision 11)": 13 entries). Each entry is
  verified. One had an error, now corrected:
  1. Dutta T. et al. 2016: the issue is Supplement 1 of volume 16, not
     issue 1.

  Decision 15 ("Mortality and structures") gave the 21 mammal species with
  Habib et al. 2020 and Saxena & Habib 2022. The 2020 report gives 18
  species of wild animals for March–December 2019; the 21 species are from
  the two-year study of Saxena and Habib that the news report describes
  (the entry in *Transportation Research Part D*, not yet verified). The
  text now says this, with a dated mark. No value and no rule change.

  Also: the fourth author (Rajvanshi) and the report number of Habib et
  al. 2020; the author (byline Gana Kedlaya) and the day of the
  Mongabay-India report, which now starts with the author; the word
  "eco-fragile" of the Wildlife Conservation Strategy 2002 and its
  address; the reference number of the ESZ guidelines of 2011 and the
  address of a copy. The note of Dutta & Krishnamurthy 2024 now says
  VHF/GPS collars. The c values of Keeley et al. 2016 are still not read.
- **Records read in batch 10:** the PubMed connector (one citation lookup
  and one record); page fetches of 8 pages (publisher pages, the report,
  the news report, two wiki pages, a PDF of a paper); search snippets of
  library records, the WII preface, the Ministry copy of the strategy, Lok
  Sabha answers, an affidavit and news reports. PubMed shows no retraction
  type for Dutta & Krishnamurthy 2024.
- **Count after batch 10:** 26 of the 29 sections; 193 entries verified,
  21 of them corrected; 2 not verified; 19 entries to go.
- **The check of the references, batch 11 (2026-12-03)** (the sections
  "Forest and environment", "Spatial data" and "Methods (R)": 19
  entries). Each entry is verified. Two had errors, now corrected:
  1. Pebesma 2018: the title is "Simple Features for R: Standardized
     Support for Spatial Vector Data", not "Simple Features for R: sf";
     the DOI is added;
  2. DataMeet: the entry gave 2011 as the year of publication; 2011 is the
     census year of the districts, so the year is now "n.d.".

  Also: the title of Chapter 4 of ISFR 2021; a correction notice to
  Theobald et al. 2025 (Fig. 2 replaced; it concerns only that figure);
  the date, the counts, the licence (CC BY-NC 4.0) and the filters of the
  two GBIF downloads (a bounding box, no country filter); the exact title
  of the SRTM entry; the versions of `terra`, `osmextract` and `elevatr`
  from `renv.lock`; the issue and the DOI of Phillips et al. 2006. The
  pipeline does not use SRTM (AWS Terrain Tiles replaced it in Phase 1)
  or the KBA layer (assessed, not selected), and no Decision cites
  Phillips et al. 2006. These entries stay in `references.md`.
- **Records read in batch 11:** the PubMed connector (one ID conversion,
  two records and one full text); the handle records of doi.org for 6
  DOIs; page fetches of 16 pages (Zenodo, OpenTopography, the GBIF API,
  the AWS registry, the KBA, Geofabrik, Natural Earth and OSM sites, the
  DataMeet README, the r-universe API, package sites); search snippets of
  records and citation files. PubMed shows no retraction type for
  Theobald et al. 2025.
- **Count after batch 11 (the check is complete):** 29 of the 29
  sections; 212 entries verified, 23 of them corrected; 2 not verified
  (Saxena & Habib 2022 in *Transportation Research Part D*, which rc1
  checks; the USDA Treesearch record 60335). Next: rc1.
- **rc1, the script (cr1, the author's answer, 2026-12-03):**
  `scripts/check_dois.R`, not a pipeline stage. It reads
  `docs/references.md` only and writes no file. For each DOI (89 found; a
  match inside a URL that only extends a DOI found elsewhere, such as
  `.full.pdf`, is dropped) it asks Crossref, then DataCite, then the
  doi.org handle service, and prints one line: the lines in
  `references.md`, the registry, the year, the first author, the title,
  the journal or publisher, volume(issue) and pages, the type and each
  notice (`updated-by`, `update-to`, a relation that names a retraction,
  correction, expression of concern or withdrawal, `is-preprint-of`, or a
  title that starts with such a word). Packages: `here`, `curl` and
  `jsonlite` (all in `renv.lock`); 0.5 s between requests; an optional
  `CROSSREF_MAILTO`. The chat tested the parsing and the output with mock
  answers in its own workspace (no network to the registries there); the
  real run is the author's. (Other option: cr2, the same script outside
  the repository.)
- **rc1, the run (the author, 2026-12-03) and sc1:** the author ran
  `main()` of `scripts/check_dois.R` and gave the output to the chat. 89
  DOIs: 79 at Crossref, 8 at DataCite, 2 not found. For each of the 87,
  the title and the first author agree with the entry; in 14 entries the
  year of the record is one year before the year of the entry (online
  before the issue; the entries give the year of the issue). Results:
  1. Saxena & Habib 2022 (*Transportation Research Part D*) is now
     verified: the title, the two authors, volume 109, article 103380;
  2. two correction notices, both for figures only: Singh et al. 2015
     (Figs. 1–4 replaced on 28 May 2015) and Theobald et al. 2025 (Fig. 2;
     10.1038/s41597-025-05710-5). No retraction and no expression of
     concern;
  3. not found: 10.2307/2346101, which the note of Benjamini & Hochberg
     1995 called a JSTOR DOI (the note is corrected), and a Taylor &
     Francis address in the Sievert entry that is not a DOI;
  4. Lei et al. 2023 (arXiv) has a published version, IEEE TVCG 30(2),
     1592–1607 (2024); the note says to cite it on the site. Wright et al.
     2021: the issue 12 is added.

  sc1 (the author's answer, 2026-12-03): `source()` now also starts the
  check, and the script stops with a clear message when
  `docs/references.md` is not found. The author's e-mail address is not
  in the script; `CROSSREF_MAILTO` goes in the user `~/.Renviron`.
- **Count after rc1:** 213 entries verified, 24 of them corrected; 1 not
  verified (the USDA Treesearch record 60335).
- **The check of the data sources (2026-12-03).** The list "Data
  sources" of `site/data.qmd` (a draft of the chat) against
  `docs/data-sources.md` and the verified entries of `references.md`:
  1. the two GBIF downloads: the licence of each download is CC BY-NC 4.0
     (the GBIF API); the page and `data-sources.md` said "CC BY or CC0 for
     each record". `data-sources.md` is corrected, with a dated note; the
     page follows with the site edits of task 21.5;
  2. AWS Terrain Tiles: the attribution page of the tiles asks for a
     credit line for each source (for example "SRTM data courtesy of the
     U.S. Geological Survey"); the page has none. Which sources the zoom-7
     tiles of India use is not checked. `data-sources.md` has a dated note;
  3. the page can name Chapter 4 of ISFR 2021, the DataMeet credit in the
     form that its README asks, and the year of the gHM paper (2025);
  4. the other lines agree with `data-sources.md` and `references.md`
     (WorldCover, OSM, Natural Earth, the NTCA KML, the census reports).
- **Errors of the chat:** the first version of `scripts/check_dois.R`
  started the check only under `Rscript`; with `source()` it printed
  nothing. sc1 corrects it.
- **AI-word check:** the new text of this entry, the dated notes and the
  new text of `references.md` and `sensitive-data-policy.md` have no hit of
  the fallback pattern of 60 common AI words and phrases of task 21.1.
- **Next:** the other parts of task 21.5 (the table of the
  Decisions, the Limitations of li1, the page edits of the data sources,
  the list of rg1) and
  the site part of task 21.6, in one render.

### 2026-12-01 — Week 21, task 21.1: process choices before the text (no code, no run)

- **No Decision, no rule of a Decision, no data layer, no table, no script
  and no site file changed; no run.** These are process choices of the
  work of Week 21. *(Codes of task 21.1 have two letters, as those of tasks
  19.2 and 20.1. Write "tc2 of task 21.1".)*
- **Entry state:** task 20.8 is done. The author committed the docs of
  task 20.7 (`ebd5f24`, 2026-11-29, "docs: close Week 20 and write the
  Week-21 plan (task 20.7)") and pushed them; no file of `site/` changed,
  so no deploy. The working tree was clean on 2026-12-01 (`git status
  --short`, a read-only command of the chat). The docs of task 20.7 said
  "task 20.8 open"; this entry and the dated notes of this task close it.
- **The chat's read of the folder (2026-12-01) found five problems.** The
  author's answer: "fix the problems in the appropriate Week 21 tasks".
  1. The docs said that task 20.8 was open. Task 21.1: the entry state
     above and the dated notes.
  2. `site/methods.qmd`: the table of the Decisions has rows 1–28 (the
     table "Fixed Decisions" of `handoff.md` of 2026-11-21). It has no row
     29, and its row 28 is shorter than row 28 of `handoff.md` now. Task
     21.5.
  3. The table "Fixed Decisions" of `handoff.md`: row 29 ended with "the
     tiger Gi\* never" (the last words were missing), and rows 26–29 had
     no indent of two spaces, so GitHub can show them as plain text after
     the list item. Task 21.1: row 29 now ends with "the tiger Gi\* in no
     map file (Decision 26 point 7)" (Decision 29, "Fixed by earlier
     Decisions"), and rows 26–29 have the indent of rows 1–25. Task 21.5
     then copies a correct table.
  4. The Story page holds a line of the first commit (`a06eb4b`,
     2026-09-06: "This project joins two earlier efforts: …") with no
     draft mark. A check of the notes "Placeholder" and "Draft (chat)"
     cannot find it. Task 21.1: dn1 and the list below; the mark in task
     21.6; task 21.7.
  5. `docs/sensitive-data-policy.md`: the sentence "Bobcat-style finer
     publication…" is not checked against the rule for the modelled paths
     and crossings (an open item of `handoff.md`). Task 21.5: a question
     to the author there.
- **The chat's measures before the questions.** Input: the render of
  task 20.6 on the project machine — the 7 pages and `site_libs/`, copied
  into the chat's workspace. No map file was copied (rule d1: a map file
  holds the 1 km paths). Tool: Chrome with Playwright; a test rule or a
  test text goes into the page in the browser only. The fonts are those of
  the chat's workspace (Linux), so a count on Windows can differ by a few
  characters.
  - **Line length.** The text of the pages is 17 px. The median number
    of characters in a line of a long paragraph, now:

    | Window | Story page (made-up test text) | A caption of the Growth page |
    |---|---|---|
    | 1280 px | 146 | 118–121 |
    | 1440 px | 171 | 136–144 |
    | 1920 px | 188 | 157–158 |

    With a fixed width, a line holds the same count in each window of
    1280 px or more: 800 px, 95–97 characters, and 75ch (804 px), 96–97
    (both measured at 1280, 1440 and 1920 px); 60ch (643 px), 77–78, the
    longest line 81–83 (measured at 1440 px). At 390 px a line holds 38–40
    characters, and no width rule changes it.
  - **The narrow screen.** The width of a page above the width of the
    screen:

    | Screen | Growth | Connectivity | Habitat | Check | Data |
    |---|---|---|---|---|---|
    | 390 px | 0 | 0 | 0 | 34 px | 52 px |
    | 360 px | 0 | 0 | 25 px | 62 px | 82 px |
    | 320 px | 25 px | 13 px | 62 px | 99 px | 122 px |

    The Story and Methods pages fit. The causes: the headings and the file
    names in code font (the CSS of Quarto gives inline code `white-space:
    pre`, so it does not wrap), the DOI and web addresses of the Data
    page, and the anchors of the headings. With the test rule `main code {
    white-space: pre-wrap; overflow-wrap: anywhere; } main a {
    overflow-wrap: anywhere; }`, each page fits at 360 and 390 px; at 320
    px one heading anchor of the Connectivity page is 11 px too wide. A
    first test rule with `overflow-wrap` only did not change the widths.
  - **India in a map frame at 320 px** (an estimate from the projection,
    not measured in a browser). Each map has `minZoom` 4 (`MAP_MIN_ZOOM`).
    At zoom 4, India (about 29.2° of longitude) is about 333 px wide; at
    zoom 3.5, about 235 px. A frame at 320 px gives about 253 px (a body of
    about 269 px, less the fit pad of 8 px on each side).
- **The questions, and the author's answer (2026-12-01): "or2, lp1, hd1,
  tc2, nw1, dn1, wk1"** — each the chat's recommendation.
  - **or2 (the order of the work):** the chat's preparation first: task
    21.5 (the check of the references, the table of the Decisions of the
    Methods page with rows 28 and 29, a draft of the Limitations section,
    the data sources, the question on the sentence of the policy) and the
    site part of task 21.6 (tc2, nw1 (i), the headings of hd1, dn1 with
    the mark of the Story line), in one render. Then the author's text
    and edits (tasks 21.2–21.4), with one full run of the maps at the end
    of task 21.4 (with nw1 (ii)). Then tasks 21.7, 21.8 and 21.9. The
    numbers of the tasks do not change. Reason: the author writes with the
    checked references, the final text width and the Limitations in view,
    and the map files change one time only. (Other option: or1, the order
    of the plan.)
  - **lp1 (the place of the Limitations):** a section "Limitations" on
    the Methods page, after the table of the Decisions. (Other options:
    lp2, a page of its own, which needs an amendment of Decision 28 point
    1, "seven pages", first; lp3, a section on each stage page.)
  - **hd1 (the headings):** words for the headings of the figure and the
    table sections. The chat writes the drafts (from the titles of the
    maps and from the tables) with the site part of task 21.6 and marks
    them; the author's edit is in task 21.3. The file name stays in the
    link line below each figure and table. (Other options: hd2, words for
    the figures only; hd0, no change.)
  - **tc2 (the text width):** one CSS rule in `site/_quarto.yml` for all
    pages: a paragraph and a list item of the page content are at most
    60ch wide (about 78 characters at the 17 px text). The frames and the
    tables keep the width of ly1. Task 21.6. The plan named the Story page
    only; since ly1, each page has long lines. (Other options: tc1,
    `page-layout: article` and `grid: body-width: 800px` for the Story
    page only, about 97 characters; tc0, no change.)
  - **nw1 (the narrow screen; nl0 of task 20.6):**
    - (i) the CSS rule for the code and the links of the measure above:
      task 21.6;
    - (ii) `MAP_MIN_ZOOM` 3.5 (the value of the estimate above) in the
      full run of task 21.4. Each of the 8 map files changes (its MD5 and
      its rows of `tbl_21`); a browser check of a frame at 320 px then
      confirms the value or changes it;
    - (iii) a legend that the reader can close (a button), in the 6 maps
      with a legend of own HTML (lg2): Week 22, after the author's look at
      the maps on a phone, or a line in the Limitations.

    (Other options: nw2, all three in Week 21; nw3, (i) only; nw0, no
    change.)
  - **dn1 (the check of the draft notes):** a new check of STEP 18.2
    counts the notes "Placeholder" and "Draft (chat)" on each rendered
    page. With `SITE_QA_FINAL` = `FALSE` it gives the count and passes;
    with `TRUE` a count above 0 fails. The author sets `TRUE` in Week 22,
    before the last deploy. The code is in task 21.6, with a "Draft
    (chat)" note above the line of the Story page (problem 4), in the same
    render. On 2026-12-01 the 7 pages hold 8 "Placeholder" notes and 9
    "Draft (chat)" notes. (Other options: dn2, a fail at once; dn3, a
    written list only.)
  - **wk1 (the size of the week):** all tasks stay in Week 21 (about 5–7
    hours, estimates; the Stage-4 table gives 3–4 hours). The author
    decides again after task 21.4 if task 21.7 moves to Week 22. (Other
    option: wk2, tasks 21.6 and 21.7 to Week 22 now.)
- **The drafts of the chat with no visible mark** (dn1; the check of the
  notes cannot find them; task 21.7 ticks each item):
  1. the line of the Story page from `a06eb4b` (dn1 puts a mark on it in
     task 21.6);
  2. the titles of the seven pages (for example "A check from the
     suitability"), the subtitle of the Story page and the labels of the
     navbar (`site/_quarto.yml`);
  3. the headings of the figure and the table sections (hd1);
  4. the frame titles (the attribute `title` of each frame) and the link
     texts "Static version (PNG)" and "Animated version (GIF)" (task
     21.3);
  5. the line of the Data page "The reference list follows in Week 21, …"
     (task 21.5);
  6. the texts in the map files: the titles, the legend lines, the labels
     and the hover labels (`MAP_FIG0*_*`, `MAP_FIG45_*`, `MAP_FIG78_*` and
     the labels of the `MAP_*` blocks in `R/00_config.R`; task 21.4);
  7. the column lists of the tables on the pages (`SITE_TABLES_PAGE`, w2
     of task 18.4);
  8. the HTML comments at the top of each page: they are public in the
     rendered HTML (a pitfall of Week 21; tasks 21.2 and 21.7).
- **Facts given with the questions** (the sources are in the new section
  of `references.md`): the default width of the body column of the page
  grid of Quarto is 800 px, and `page-layout` and `grid` are options of
  the HTML format (tc1). WCAG 2.2, success criterion 1.4.8 (Level AAA):
  a mechanism is available so that a block of text is no more than 80
  characters wide (tc2). Level AAA is a guide here, not a rule of the
  site.
- **Errors of the chat:** none found in the questions as sent. Found by
  the chat's own tests before the questions were sent: a width of 75ch
  gives about 97 characters, not about 75 (a `ch` is the width of "0",
  and an average character of the text is narrower), so the questions
  give 60ch; the first test rule of the narrow screen (`overflow-wrap`
  only) did not wrap the code (inline code has `white-space: pre`).
- **`project-plan.md`:** tasks 20.8 and 21.1 ticked; a dated note on the
  Week-21 plan (or2, lp1, nw1, dn1, wk1); the progress row.
  **`handoff.md`:** the current state; the Week-21 entry point; the table
  "Fixed Decisions" (problem 3); dated notes on task 20.8, on the open item
  of the narrow screen and on the open item of the policy sentence; one
  gotcha (inline code and the unit `ch`). **`references.md`:** a new
  section "Process choices of Week 21 (task 21.1)".
- **AI-word check:** the new text of task 21.1 (this entry, the dated
  notes, the lines of `project-plan.md` and `handoff.md`, and the new
  section of `references.md`) has no hit of a fallback pattern of 60
  common AI words and phrases, built again by this chat (the project terms
  "robust" and "landscape" are not in it; the patterns of earlier chats
  can differ).
- **Next:** task 21.5 (or2) — the chat's part first: the check of the
  references (the list "References still to verify" of `handoff.md`, and
  each entry that a page will cite), the table of the Decisions (rows 28
  and 29), a draft of the Limitations section (lp1), the data sources, and
  the question on the sentence of the policy (problem 5). With it, the
  site part of task 21.6 (tc2; nw1 (i); the headings of hd1; dn1 and the
  mark of the Story line). Then one render and STEP 18.2.

### 2026-11-29 — Week 20, task 20.7: docs close; the Week-21 plan

- **No rule, value, data layer, table, script or site file changed; no
  run.** The docs of tasks 20.1–20.6 were checked against the code and the
  runs of 2026-11-28 and 2026-11-29. Tasks 20.1–20.6 are committed and
  pushed (the last commits `7d1655b`, `0d81d33`, `89519fc`; the push of
  task 20.6 deployed the site). The commit of these docs is task 20.8 (no
  file of `site/` changes, so no deploy).
- **`methodology.md`:** the status lines; this entry.
- **`project-plan.md`:** task 20.7 ticked; the progress row of Weeks
  19–22; the Week-21 plan ("Week 21 — task breakdown"; a draft plan; it
  makes no Decision). Its size (about 5–7 hours, estimates) is above the
  3–4 hours of the Stage-4 table; the author decides in task 21.1 which
  items move to Week 22.
- **`handoff.md`:** the Week-20 state; the Week-21 entry point (in place
  of the Week-20 entry point, which is in git history); the Week-20 entry
  of "Results by stage"; the Week-20 log entry.
- **`naming-conventions.md`:** a dated note on the `tbl_20` row (72 rows);
  a dated note on the site files (`site/figures/` holds the files of the
  PNG links of the frames).
- **`data-dictionary.md`:** a dated note on `site/figures/`: since task
  20.4 no page shows a figure as an image; each copy is the file of the
  link "Static version (PNG)" after the frame of its figure.
- **`references.md`:** a new section for tasks 20.5–20.6 — the page
  "GitHub Pages limits" (pz1), and a forum thread on the compression of
  GitHub Pages (not to be cited on the site). The option `grid:
  body-width` of ly1 was not read in the Quarto docs: its effect was
  measured in the chat's render (task 20.6).
- **`README.md`:** the status, the story-site row, the repository tree
  (`site/widgets/`), and the run steps of the site (STEPs 19.1–20.4 of
  `scripts/12`).
- **`sensitive-data-policy.md`:** no change. §3 has the note on P4a and
  names Decision 29 point 13 for the check of a map file; the maps of
  Week 20 follow it.
- **AI-word check:** the new text of task 20.7 in the docs has no hit of
  the fallback pattern of 59 common AI words and phrases of task 20.1.
- **Next:** task 20.8 — the commit of the docs of task 20.7 and the push,
  by the author; then Week 21, task 21.1 (the process choices before the
  text).

### 2026-11-29 — Week 20, task 20.6 complete: the layout in a wide window and the placeholder notes

- **No Decision, no rule of a Decision, no data layer, no analysis table,
  no map file and no R code changed.** Changed: `site/_quarto.yml`, the
  seven pages, and `tbl_20_site_qa.csv` (the bytes of `_site/`).
- **Entry state:** the commits of task 20.5 are pushed (`9c12e6d`,
  `7bd7bd4`, by the author); the working tree was clean before this task.
- **The chat's test before the questions:** the made-up site of the chat
  rendered with Quarto 1.10.18 in four more settings (the TOC at the left;
  `page-layout: article`; `grid: body-width: 1200px`; `article` with a body
  of 1,100 px), and one page with its frames in the class
  `.column-page-left`. A headless browser measured the body and the frames
  at 390, 800, 1280, 1440 and 1920 px. In the full layout,
  `.column-page-left` gave no wider frame (the page grid changed to that
  of `article`), so it was not offered.
- **The questions, and the author's answers (2026-11-29; each the chat's
  recommendation):**
  - **ly1 (the layout item of Week 18):** `grid: body-width: 1200px` in
    `site/_quarto.yml`. The body and the map frames grow with a wide
    window; the text lines are longer too. (The other options: ly2, the
    TOC at the left; ly0, no change.)
  - **ph1:** the notes that give the week of the author's text say Week 21
    (W19a). The notes that say what Week 20 built stay.
  - **nl0:** no change of the maps for a narrow screen in Week 20; the
    author looks at the live maps on a phone, and the Week-21 plan (task
    20.7) gets the item.
  - **cw1 (asked after ly1; a side effect that the chat found):** the
    frame of `fig_01` has the style `width:100%; aspect-ratio:0.75`, so
    with ly1 the chart would grow to 1,295 × 1,727 px in a 1920 px window.
    The frame now has `max-width:900px`: the chart is at most 900 × 1,200
    px, about its size before.
- **The changes (written by the chat to the repository folder):**
  - `site/_quarto.yml`: `grid: body-width: 1200px`, with a comment (ly1).
  - `site/growth.qmd`: `max-width:900px` in the style of the frame of
    `fig_01`, and a line in the comment at the top (cw1).
  - The eight notes "**Placeholder** — the author's text (Week 20)." of
    the seven pages, the two notes of `data.qmd` and the one of
    `methods.qmd` on the author's edit, and the note of `data.qmd` on the
    reference list now say Week 21 (ph1).
- **The measures of ly1 (the chat's render; made-up maps):**

  | Window | Body before | Body now | Empty area at the left now |
  |---|---|---|---|
  | 1280 px | 895 px | 989 px | 26 px (was 73 px) |
  | 1440 px | 895 px | 1,149 px | 26 px (was 153 px) |
  | 1920 px | 895 px | 1,295 px | 193 px (was 393 px) |

  At 800 px and 390 px nothing changes. The map frames have the width of
  the body and the height of the CSS rule (620 px; 780 px below 768 px).
- **The run on the project machine (2026-11-29; `scripts/11`, the render,
  `scripts/11`):** the first run: `site_self_test` 22 of 22; `SITE_*
  settings` 13 of 13; 65 keys, the same; 0 files written; "STEP 18.2 is
  not run: 8 file(s) of site/ are newer than the render". The second run:
  STEP 18.2 72 of 72 (35 hand-made); check b 7 of 7, 1 of 1, 4 of 4 pages,
  0 files; check l `tbl_21` 257 of 257 and MD5 8 of 8; check m the same
  bytes of the map files as in task 20.5; `_site/` 42,083,747 bytes (156
  bytes more than in task 20.5: the pages). As the chat forecast.
- **Facts found in this task:**
  - The Story page has no heading, so it has no TOC, and with ly1 its text
    column is 1,389 px wide at 1440 px and 1,535 px at 1920 px (it was
    1,135 px). These are long lines for the narrative of Week 21; a
    narrower column for that page (for example `page-layout: article` in
    its front matter) is the author's choice then.
  - At 390 px the Check page and the Data page are wider than the screen
    by up to about 50 px: long names in code font (headings such as
    `tbl_19_sdmres_compare_summary`, file names of the list of tables) and
    one URL. The old layout has the same; ly1 does not cause it. An item
    of the narrow screen (Week 21).
  - The author's view of the pages in a browser is not recorded here.
- **Errors of the chat:** none found.
- **Dated notes:** the limitation "The layout in a wide window" of
  Decision 28.
- **`project-plan.md`:** task 20.6 ticked; a dated note on the open items
  of Week 20; the progress row. **`handoff.md`:** the Week-20 state; the
  open items of the site.
- **Not committed at the time of this entry:** the site files, `tbl_20`
  and these docs. A push that changes `site/**` deploys the site
  (Decision 28 d1).
- **AI-word check:** the new text of task 20.6 (the page notes, the
  comments, this entry and the lines of the other docs) has no hit of the
  fallback pattern of 59 common AI words and phrases of task 20.1.
- **Next:** task 20.7 — the docs of Week 20 and the Week-21 plan (with the
  items above: the narrow screen, nl0; the column of the Story page; the
  sizes of hs1 and the count of R13 for the Limitations; the drafts of the
  captions and the maps). Then task 20.8, the commits.

### 2026-11-29 — Week 20, task 20.5 complete: the checks across the map files (R13, the sizes, the frames)

- **No Decision, no rule of a Decision, no data layer, no analysis table
  and no site file changed.** New: the count of R13 (one row of `tbl_21`),
  four rows of check b and a new check m of STEP 18.2, the code and its
  hand-made cases. Changed: the two QA tables, and three lines of the code
  of task 20.4 (the en dash as an escape; the same bytes).
- **Entry state:** the commits of task 20.4 are pushed (`9bd9b8d`,
  `e221c21`, `51ecc50`, by the author); the working tree was clean before
  the code of this task.
- **The questions before the code, and the author's answers (2026-11-29;
  each the chat's recommendation):**
  - **r1 (the count of R13):** for each of the 200 pinch points of
    `tbl_03b`, the distance in EPSG:7755 from the centre of its 10 km
    cell (the mark of `fig_03`) to the nearest drawn edge path of its
    links. A link of `tbl_03b` is "<from_name> - <to_name>"; the map draws
    the edge links only (a parallel link has no line). "Off the line" is
    more than 0.5 km (half a 1 km cell, the grain of a path;
    `MAP_R13_OFF_KM`); the bands are 0.5, 2 and 5 km (`MAP_R13_BANDS_KM`).
  - **ro1:** one row of `tbl_21` (file `fig_03`, group `pinch points`)
    with the count, the bands and the maximum. It passes when each pinch
    point has its `n_edges` drawn edge paths, each link name is a link of
    `tbl_13` once, the layer is in EPSG:7755 and each distance is a number.
    No caption key now; Week 21 adds one if the text needs it.
  - **pz1:** STEP 18.2 gives the bytes of the map files of each page with
    frames, raw and as gzip (`memCompress()`; an estimate of the download;
    report only, no limit for a page; hs1 of task 20.1), and checks that
    `_site/` holds at most 1 GB (`SITE_QA_MAX_SITE_BYTES`).
  - **fa1:** check b of STEP 18.2 also checks that each map frame has the
    class `tn-map` and `loading="lazy"`; that the chart frame of `fig_01`
    has `loading="lazy"` and its own height in its style, not the class;
    that each page with a map frame holds the CSS rule of
    `site/_quarto.yml` once; and that no `.qmd` file holds a rule of the
    class. The chat also tests the legends in a browser.
- **The chat's test first (ts1):** each hand-made case; STEPs 19.1–20.4
  of `scripts/12` on a made-up project; STEP 18.2 on a made-up render with
  Quarto 1.10.18 (72 of 72); a browser test of the legends (see below).
- **The code (written by the chat to the repository folder):**
  - `R/00_config.R`: a new block for task 20.5 — `MAP_R13_OFF_KM`,
    `MAP_R13_BANDS_KM`, `SITE_QA_FRAME_CLASS`, `SITE_QA_FRAME_LOADING`,
    `SITE_QA_CHART_STYLE_RE`, `SITE_QA_RULE_RE`,
    `SITE_QA_MAX_SITE_BYTES`.
  - `R/00_functions_map.R`: a new section for task 20.5 —
    `map_r13_distances()`, `map_r13_row()` and the hand-made case
    `map_self_test_r13()`; one more row of `map_check_config()`. In the
    code of task 20.4, the en dash of the pair in `map_fig78_compare()`,
    in the hand-made case of STEP 20.3 and in `map_qa_fig78()` is now the
    escape `–` (the gotcha of task 20.4).
  - `R/00_functions_site.R`: `site_qa_page()` also reads the class, the
    loading and the style of each frame and the text of each `<style>`
    block; new `site_qa_norm_css()`, `site_qa_yml_css()`,
    `site_qa_qmd_rules()`, `site_qa_bytes()`, `site_qa_dir_bytes()`;
    three more hand-made checks of STEP 18.2; one more row of
    `site_check_config()`.
  - `scripts/12_build_maps.R`: STEP 20.4 runs the hand-made case of R13,
    then writes the row of R13 and prints it.
  - `scripts/11_build_site.R`: STEP 18.2 has the four new rows of check b
    and the new check m.
- **The run on the project machine (2026-11-29; `scripts/11`,
  `scripts/12`, `scripts/11`):**
  - **The first run of `scripts/11`:** `site_self_test` 22 of 22;
    `SITE_* settings` 13 of 13; 65 keys, the same; 0 files written. No
    site file was newer than the render, so STEP 18.2 ran at once: 72 of
    72, with `tbl_21` 252 of 252 (before `scripts/12`).
  - **STEPs 19.1–20.3:** `MAP_* settings` 13 of 13; the 8 map files are
    the same (not written). `fig_07` and `fig_08` are the same with the
    escape of the en dash, as in the chat's test. STEP 19.2 56 of 56.
  - **STEP 20.4:** the hand-made case of R13 4 of 4. R13 (`fig_03`): 200
    pinch points; 170 more than 0.5 km from the line (at most 0.5 km: 30;
    0.5 to 2 km: 50; 2 to 5 km: 115; above 5 km: 5); the maximum 6.52 km;
    0 with no drawn edge path; 0 link names not in `tbl_13`; 0 not
    `n_edges`. 201 of 201 (58 hand-made checks: 11 of STEP 20.1, 11 of
    STEP 20.2, 9 of STEP 20.3, 8, 8, 7 and 4 of STEP 20.4; 29 checks of
    `fig_03`, 1 of the sources, 22 of `fig_04`, 22 of `fig_05`, 21 of
    `fig_06`, 25 of `fig_07`, 23 of `fig_08`). `tbl_21_map_qa.csv`: 257
    rows, 257 pass (85 hand-made).
  - **STEP 18.2 (the second run of `scripts/11`):** 72 of 72 (35
    hand-made checks: 22 of STEP 18.1, 13 of STEP 18.2; 37 checks of the
    render). Check b: 7 of 7 map frames with the class and the lazy load;
    1 of 1 chart frame with its own height; the CSS rule on 4 of 4 pages;
    0 `.qmd` files with a rule. Check l: `tbl_21` 257 of 257 and the MD5
    of 8 of 8 map files. Check m: the table below.
- **The sizes (measured; check m):**

  | Page | Frames | Raw (bytes) | Gzip (bytes) | Gzip / raw |
  |---|---|---|---|---|
  | Growth | 2 | 4,233,413 | 1,057,700 | 25.0 % |
  | Connectivity | 1 | 4,565,569 | 1,088,908 | 23.9 % |
  | Habitat | 3 | 19,930,015 | 3,249,534 | 16.3 % |
  | Check | 2 | 10,845,046 | 2,291,108 | 21.1 % |

  `_site/`: 42,083,591 bytes (4.2 % of the limit of 1 GB). The gzip size
  is an estimate: the chat did not read the headers of the live site. The
  forecast of the raw sizes and of `_site/` (about 42 MB) was correct; the
  chat gave no forecast of the gzip sizes. hs1 of task 20.1: these sizes go
  into the Limitations in Week 21.
- **R13, read:** most marks (170 of 200) are more than 0.5 km from their
  line, and 120 are more than 2 km from it: the mark shows the 10 km cell
  of the pinch point (N1), not the place where the line meets the road.
  The maximum (6.52 km) is below the half diagonal of a 10 km cell (7.07
  km). A line for the caption of `fig_03` or the Limitations is the
  author's text in Week 21.
- **The browser test of the legends (fa1; the chat's workspace; made-up
  layers with the legends of `R/00_config.R`; no basemap tiles):** at 1100
  × 620, 900 × 620, 412 × 780, 360 × 780 and 320 × 780 pixels, the legend
  of each map of `fig_03`–`fig_08` is inside the frame and does not
  overlap the check boxes, the zoom buttons or the sources line. On a
  narrow screen the controls cover much of the map: at 360 px the legend
  and the sources line (116 px high) cover 43–49 % of `fig_04` and
  `fig_07`; at 320 px all controls cover 27–58 % of the six maps. On a
  wide screen, 12–26 %. Not changed in this task: an item for task 20.6 or
  Week 21; the author decides.
- **Facts found in this task:**
  - The 327 link names of the 200 pinch points are each a link of
    `tbl_13` (73 edge, 3 parallel, 9 block links; each name once); for each
    pinch point, its edge links are its `n_edges` (read-only counts on the
    project machine before the code).
  - The QA code of tasks 20.2–20.4 needs an R session that uses UTF-8: in
    a session with the C locale, several hand-made cases of STEP 20.4 fail
    (the chat did not look for the cause of each). The project machine
    uses UTF-8. The chat did not change this.
  - GitHub Pages (docs.github.com, read on 2026-11-29): a published site
    may be no larger than 1 GB; a source repository has a recommended
    limit of 1 GB; a soft bandwidth limit of 100 GB per month. The `.git`
    folder of the project holds about 28 MB; each new version of a map
    file adds one more compressed copy to the history.
- **Errors of the chat:**
  - In the made-up project of the chat's test (made in task 20.2), a row
    of `tbl_03b` had the links "B - C" with `n_edges` 2. The new guard of
    R13 found it; the chat corrected the made-up row. The real table has
    no such row.
  - The gotcha of task 20.4 says to write the escape in code that a test
    compares, but the chat had not done this for the en dash in its own
    code of task 20.4. Found by the chat's test in a session with the C
    locale; fixed in this task (the same bytes, as the run shows).
- **Dated notes:** Decision 29 point 4 (R13), point 13 and the
  Limitations of Decision 29.
- **`project-plan.md`:** task 20.5 ticked; a dated note; the progress row.
  **`handoff.md`:** the Week-20 state; the open items of the site; a dated
  note on one gotcha. **`data-dictionary.md`:** `tbl_21_map_qa.csv` and
  `tbl_20_site_qa.csv`. **`naming-conventions.md`:** the `tbl_21` row; the
  functions of task 20.5.
- **Not committed at the time of this entry:** the code, the two QA tables
  and these docs.
- **AI-word check:** the new text of task 20.5 (the code comments, this
  entry, the dated notes and the lines of the other docs) has no hit of the
  fallback pattern of 59 common AI words and phrases of task 20.1.
- **Next:** task 20.6 — the layout item of Week 18 (the empty area at the
  left in a wide window), the placeholder notes "(Week 20)", the CSS rule
  of the frames (in `_quarto.yml` since task 20.2; fh1), and, if the author
  wants it, the narrow screen of the browser test above.

### 2026-11-29 — Week 20, task 20.4 complete: STEP 20.3 (the maps of `fig_07` and `fig_08`) and their QA in STEP 20.4

- **No Decision, no rule of a Decision, no data layer and no analysis
  table changed.** New: two map files, the code that writes them and its
  QA, 9 new keys of the captions, and the frames of the Check page.
  Changed: two QA tables, `site/_variables.yml`, and one check of STEP
  18.2 (im1).
- **Entry state:** the commits of task 20.3 are pushed (`a11abf0`,
  `4ae8789`, `1292ba0`, by the author); the working tree was clean before
  the code of this task.
- **The question before the code, and the author's answer (2026-11-29;
  the chat's recommendation):**
  - **nz1:** the count of the cells with no current in the caption of
    `fig_07` comes from the row "fig_07: the cells with no current are in
    the lowest class" of `tbl_19_sdmres_qa.csv` (its value "13 cells";
    `MAP_FIG07_NO_CURRENT_ROW`). STEP 18.1 reads the number from this
    text, and a row with no count stops. STEP 20.3 counts the cells with
    no current in the current file and stops if the two differ. Reason: no
    other committed table holds the count, and `scripts/11` reads no data
    file.
- **The chat's readings (in the delivery message before the run; not
  asked):**
  - co1 and sr1 of task 20.3 hold for `fig_07` and `fig_08` too: the
    cells at `MAP_FILL_OPACITY`; the "Sources" line of the PNG file, then
    the reserve outlines and the state lines.
  - The reserves are outlines only, with the hover on the line, as in the
    PNG files (`fill = NA` in `fig_frame_paths()` of
    `R/00_functions_fig.R`).
  - The legend of each map holds the line of the suitability model and
    its obscured presences (T1; `MAP_FIG78_T1`) and the effort caveat
    (ec1; `MAP_FIG78_CAVEAT`).
  - The hover texts (hf1): the class of a cell of `fig_07` (no value);
    the pair and `top_current_share` of a Stage-2 path of `fig_07`; the
    pair and the five fields of the comparison of a path of main; the pair
    and `compared` (yes or no) of a Stage-2 path of `fig_08`; the line of
    the hatch. Each path also has the label "modelled, not observed"
    (tx1).
  - The captions take each result from `site/_variables.yml`; the fixed
    values of a Decision (0.2°, 1 A, R = 1 + 99 × (1 − x), c = 8, the 8
    neighbours) are page text. The caption of `fig_08` gives its own items
    and refers to the caption of `fig_07` for the items that the two maps
    share.
- **im1 (a change of the chat to a check of STEP 18.2; stated in the
  delivery message; the author ran it and named no other choice):** the
  first check of the group `b images` asked for more than 0 images. With
  `fig_07` and `fig_08` in frames, each figure is a map and no page has an
  image, so the check failed in the chat's render test. Now the count of
  the images must be the count of the figures of `SITE_FIGURES` that are
  not on `SITE_MAPS` (0 now), and each image must be a file in `_site/`.
  The other option was to remove the check.
- **The chat's test first (ts1):** each hand-made case; STEPs 20.1–20.4 of
  `scripts/12` on a made-up project (12 cells, 4 pairs, 2 paths of main
  through the cell centres); STEP 18.2 on a made-up render with Quarto
  1.10.18 (60 of 60). No browser test in this task.
- **The code (written by the chat to the repository folder):**
  - `R/00_config.R`: `fig_07` and `fig_08` in `SITE_MAPS` and in
    `MAP_QA_METHODS`; the keys `t19c`, `t19s`, `t19p` and `t19q` of
    `SITE_VARS_TABLES`; a new block for task 20.4: `MAP_FIG07_FILES` and
    `MAP_FIG08_FILES` (rg1); the layers and the rows
    (`MAP_FIG78_STAGE2_LAYER`, `MAP_FIG08_SDM_LAYER`,
    `MAP_FIG78_COMPARE_SURFACE`); `MAP_FIG07_NO_CURRENT_ROW` (nz1);
    `MAP_FIG08_CENTRE_TOL_DEG` (Q2); the titles (drafts from the titles of
    the PNG files); the lines of the legends (`MAP_FIG07_LINE`,
    `MAP_FIG08_LINE`, `MAP_FIG78_T1`, `MAP_FIG78_CAVEAT`; drafts); the
    headings, the labels and the groups of the check boxes; the hover
    fields; the widths of the lines and the dash of the Stage-2 paths of
    `fig_08`.
  - `R/00_functions_map.R`: a new section for task 20.4 — `map_yes_no()`,
    `map_fig78_compare()`, `map_fig78_stage2()`, `map_fig08_sdm()` (Q2),
    `map_no_current_count()` (nz1), `map_hatch_of_pred()`,
    `map_fig07_data()`, `map_fig07_colours()`, `map_fig08_data()`,
    `map_svg_cased_line()` (the symbol of a line on a casing),
    `map_fig78_map()`, the hand-made cases, and the second path
    `map_qa_fig78_expect()` and `map_qa_fig78()` with its hand-made cases.
  - `R/00_functions_site.R`: `site_vars_fig07()`; one more hand-made
    check.
  - `scripts/11_build_site.R`: STEP 18.1 writes the keys `fig07.*`; im1 in
    STEP 18.2.
  - `scripts/12_build_maps.R`: new STEP 20.3 (the two maps); STEP 20.4
    also checks them.
  - `site/check.qmd`: the two frames, each with a draft caption, a draft
    description and the link to its PNG file; the stand-in images are
    removed.
- **The run on the project machine (2026-11-29; `scripts/11`,
  `scripts/12`, the render, `scripts/11`):**
  - **STEP 18.1:** `site_self_test` 22 of 22; 65 keys in
    `_variables.yml` (9 new `fig07.*`); `site/widgets/` holds 8 of the 8
    files of `SITE_MAPS` after `scripts/12`.
  - **STEPs 19.1–20.2:** `MAP_* settings` 12 of 12; the files of
    `fig_01`–`fig_06` are the same (not written); STEP 19.2 56 of 56.
  - **STEP 20.3:** the hand-made case 9 of 9; the guards 7 of 7; `fig_07`:
    6,969 model cells, classes 5 to 1: 1,394, 1,394, 1,394, 1,394, 1,393;
    13 cells with no current; 32 hatched cells; 97 Stage-2 paths.
    `fig_08`: 94 paths of main, 97 Stage-2 paths, 32 hatched cells.
    Vertices after the rounding: Stage-2 paths 8,432, paths of main 451,
    cells 7,403. The checks against the cells of `fig_04`, the captions
    and the tables 9 of 9; K1 (i) 7 of 7 for each map. Written: `fig_07_sdm_current.html`
    6,469,605 bytes (MD5 `8e23ccbc93e015140a39b68632dcdf0b`),
    `fig_08_sdm_paths.html` 4,375,441 bytes (MD5
    `2044f69f98b4c35746cd0ddf4756e1fe`); the maximum zoom 9 (zm1).
  - **STEP 20.4:** 196 of 196 (54 hand-made checks: 11 of STEP 20.1, 11 of
    STEP 20.2, 9 of STEP 20.3, 8, 8 and 7 of STEP 20.4; 28 checks of
    `fig_03`, 1 of the sources, 22 of `fig_04`, 22 of `fig_05`, 21 of
    `fig_06`, 25 of `fig_07`, 23 of `fig_08`). K1 (ii): 227,250 points in
    `fig_07` and 179,440 in `fig_08`, 0 not allowed; each cell of
    `fig_07` against its corners, the colour of its class and its hover
    text; no cell id and no current value; the 32 outlines and the hatch
    lines; each Stage-2 path against the baseline layer and its hover text
    against `tbl_19_sdmres_compare.csv`; each path of main against its
    layer, the cell centres and `tbl_19`; the check boxes; the legends.
    `tbl_21_map_qa.csv`: 252 rows, 252 pass (81 hand-made).
  - **STEP 18.2:** 60 of 60 (32 hand-made checks: 22 of STEP 18.1, 10 of
    STEP 18.2; 28 checks of the render); the frames 8 of 8; the first
    check of `b images` "0 of 0; expected 0" (im1); check l: `tbl_21` 252
    of 252 and the MD5 of 8 of 8 map files.
- **The size (measured):** `fig_07` 6.47 MB, `fig_08` 4.38 MB. The Check
  page loads 10.8 MB in its two frames; a frame loads only when the reader
  comes to it (`loading="lazy"`). hs1 of task 20.1: this size goes into
  the Limitations in Week 21, with the 19.9 MB of the Habitat page.
- **Facts found in this task:**
  - In `leaflet`, a layer id must be unique in its kind of layer: a second
    shape with the same id takes the place of the first. The casing of a
    Stage-2 path of `fig_07` thus has no layer id; only the coloured line
    has `s2_<pair id>`.
  - `fig_07` is smaller than `fig_04` (6.47 against 7.10 MB) with 97 more
    paths: the hover text of a cell of `fig_07` holds the class only, and
    that of `fig_04` the value with its label.
  - Each map with the reserve outlines and the state lines starts at
    about 4 MB (`fig_02` 4.03 MB, `fig_08` 4.38 MB).
  - The author's view of the two maps in a browser is not recorded here
    (the tiles do not load in the chat's workspace).
- **Errors of the chat:**
  - **Size forecast:** `fig_07` "about 7.5–9 MB" (measured 6.47 MB) and
    `fig_08` "about 1–2.5 MB" (measured 4.38 MB). The forecast of `fig_08`
    did not count the reserve outlines and the state lines (about 150,000
    vertices), which the Week-20 pitfalls name. The forecast of `fig_07`
    took the size of a cell of `fig_04`, whose hover text is longer.
  - **Count forecast:** "QA of STEP 20.4: 251 of 251". That line counts
    the rows of STEP 20.4 only: 196 (252 − 56 rows of STEP 19.2), as in
    task 20.3 (132 = 188 − 56). The forecast of `tbl_21` (252 of 252; 81
    hand-made) was correct.
  - **In the chat's own tests before the delivery:** a hand-made check
    compared "°" as a character with "°" as an escape (`°`). In an R
    session that does not use UTF-8, the two are not identical. It was
    fixed before the delivery: `site_vars_fig07()` writes the escape. The
    project machine (R 4.5.2 on Windows) uses UTF-8; the output does not
    change.
- **Dated notes:** Decision 29 points 7, 8, 9 and 13.
- **`project-plan.md`:** task 20.4 ticked; a dated note; the progress row.
  **`handoff.md`:** the Week-20 state; the site row of "Files that later
  weeks read"; the open items of the site; three gotchas (the layer id
  of `leaflet`, the escape "\u00b0", the start size of a map).
  **`data-dictionary.md`:** `tbl_21_map_qa.csv`, `tbl_20_site_qa.csv`,
  `site/widgets/` and `site/_variables.yml`. **`naming-conventions.md`:**
  the `tbl_21` row; STEP 20.3 of `scripts/12`; the keys `fig07.*`.
- **Not committed at the time of this entry:** the code, the site files,
  the two QA tables and these docs.
- **AI-word check:** the new text of task 20.4 (the code comments, the
  page text, this entry, the dated notes and the lines of the other docs)
  has no hit of the fallback pattern of 59 common AI words and phrases of
  task 20.1.
- **Next:** task 20.5 — the checks across the map files (sp1 of task
  20.1): the count of R13 (the pinch-point marks off the line of their
  path; no mark moves), the size of each file and of each page (sz1;
  hs1), and the frames of all pages.

### 2026-11-29 — Week 20, task 20.3 complete: STEP 20.2 (the maps of `fig_04`, `fig_05` and `fig_06`) and their QA in STEP 20.4

- **No Decision, no rule of a Decision, no data layer and no analysis
  table changed.** New: three map files, the code that writes them and its
  QA, 30 new keys of the captions, and the frames of the Habitat page.
  Changed: two QA tables and `site/_variables.yml`.
- **Entry state:** the commits of task 20.2 are pushed (`ddef281`,
  `cf30d99`, `32c0697`, by the author); the working tree was clean before
  the code of this task.
- **The questions before the code, and the author's answers
  (2026-11-28; each the chat's recommendation):**
  - **co1:** the fill opacity of the model cells is `MAP_FILL_OPACITY`
    (0.9), the same as the fills of `fig_02` and `fig_03`. The line of a
    cell has the colour of its fill, as the PNG files.
  - **ca1:** the area range of the model cells (item 1 of Decision 25
    point 5) is a constant, `SDM_CELL_AREA_KM2 = c(404, 489)`. STEP 20.2
    computes it from the model cells in each run (`fig_quad_area_km2()`,
    as the PNG code) and stops if it differs; STEP 18.1 writes it into
    `site/_variables.yml`. Reason: no committed table holds it, and
    `scripts/11` reads no data file.
  - **sr1:** the attribution of each map is the "Sources" line of its PNG
    file, then "reserve outlines: NTCA DSS (2022); state lines: Natural
    Earth (approximate)", as in `fig_02` and `fig_03`.
- **The chat's readings (in the delivery message before the run; not
  asked):**
  - The reserves of `fig_04`–`fig_06` are outlines only, with the hover on
    the line (cc1, oh1): the PNG files draw no reserve fill (`fill = NA` in
    `scripts/09` STEP 16.2). cf2 of task 20.2 named `fig_03` only.
  - The hover text of a cell holds the label of Decision 25 point 6
    (hf1); the line of the obscured presences (T1) is in the legend only.
  - The captions take each result from `site/_variables.yml`; the fixed
    values of a Decision (0.2°, 50 %, the 2° blocks, 20 %, 2006–2022) are
    page text, as in the caption of `fig_03`.
  - The caption of `fig_05` gives its own items (the colour, the label)
    and refers to the caption of `fig_04` for the items that the two maps
    share. The PNG files repeat them.
- **The chat's test first (ts1):** each hand-made case; STEPs 20.1–20.4 of
  `scripts/12` on a made-up project; STEP 18.2 on a made-up render with
  Quarto 1.10.18 (59 of 59; the frames are 620 px high). A browser test
  with 6,969 made-up cells: the cells are drawn in about 0.75 s at 1280 px
  and at 412 px; the files with the cells and no real outlines are 3.6,
  3.6 and 2.2 MB.
- **The code (written by the chat to the repository folder):**
  - `R/00_config.R`: `fig_04`–`fig_06` in `SITE_MAPS` and in
    `MAP_QA_METHODS`; the keys `t00`, `t16c`, `t16v`, `t16s`, `t16p`,
    `t16r` and `t18` of `SITE_VARS_TABLES`; a new block for task 20.3:
    `MAP_FIG45_FILES` and `MAP_FIG06_FILES` (rg1), `SDM_CELL_AREA_KM2`
    (ca1), the titles (drafts from the titles of the PNG files), the lines
    of the legends (`MAP_FIG45_CAVEAT`, `MAP_FIG06_CAVEAT`, `MAP_FIG45_T1`,
    `MAP_LABEL_SUITABILITY`, `MAP_FIG06_NO_TIGER`; drafts), the sources
    lines (sr1), the headings and labels of the legends, the hover fields,
    the widths of the cells and of the hatch, the colour of the halo, and
    the ticks of the colour bar of `fig_05`.
  - `R/00_functions_map.R`: a new section for task 20.3 —
    `map_cell_index()` and `map_cell_polys()` (Sf1), `map_hatch_lines()`
    (ht1), `map_cell_area_range()` (ca1), `map_value_text()` (rd1),
    `map_class_colours()` and `map_value_colours()` (cc1),
    `map_doi()`, the symbols of the legends (a square, a hatched cell, a
    colour bar of 60 rectangles), `map_fig45_data()`, `map_fig06_data()`,
    `map_cells_map()`, `map_fig45_map()`, `map_fig06_map()`, the
    hand-made cases, and the second path `map_qa_cells_expect()` and
    `map_qa_cells()`; one more row of `map_check_config()`.
  - `R/00_functions_site.R`: `site_doi()` (a GBIF DOI from the notes of
    `tbl_00_data_audit.csv`), `site_vars_fig04()` and `site_vars_fig06()`;
    one more hand-made check.
  - `scripts/11_build_site.R`: STEP 18.1 writes the keys `fig04.*` and
    `fig06.*`.
  - `scripts/12_build_maps.R`: new STEP 20.2 (the three maps); STEP 20.4
    also checks them. The script now also sources `00_functions_fig.R`
    (`fig_class_labels()`, `fig_quad_area_km2()`) and `00_functions_sdm.R`
    (`SDM_ID_BASE`).
  - `site/suitability.qmd`: the three frames, each with a draft caption, a
    draft description and the link to its PNG file; the stand-in images
    are removed.
- **The run on the project machine (2026-11-29; `scripts/11`,
  `scripts/12`, the render, `scripts/11`):**
  - **STEP 18.1:** `site_self_test` 21 of 21; 56 keys in
    `_variables.yml` (30 new: 17 `fig04.*`, 13 `fig06.*`); `site/widgets/`
    holds 6 of the 6 files of `SITE_MAPS` after `scripts/12`.
  - **STEPs 19.1–20.1:** `MAP_* settings` 12 of 12; the files of `fig_01`,
    `fig_02` and `fig_03` are the same (not written); STEP 19.2 56 of 56.
  - **STEP 20.2:** the hand-made case 11 of 11; the guards 7 of 7; 6,969
    model cells; classes 5 to 1: 1,394, 1,394, 1,394, 1,394, 1,393; 32
    hatched cells, 96 hatch lines; the area of a cell 404–489 km² (the ca1
    guard passes); `fig_06`: 654 hot, 0 cold, 6,275 not significant, 40
    with too few neighbours; 7,403 corner points; the checks against the
    captions and the tables 8 of 8; K1 (i) 7 of 7 for each map. Written:
    `fig_04_suitability_classes.html` 7,097,501 bytes (MD5
    `e697125d8770c65e0a49323039f57792`), `fig_05_suitability_value.html`
    7,100,701 bytes (MD5 `dba30d080ea0bf3e49dc8bd9f8f5e55c`),
    `fig_06_effort_gistar.html` 5,731,813 bytes (MD5
    `cf2c3bd34aea25f6cc9453bb1cd627a7`); the maximum zoom 9 (zm1).
  - **STEP 20.4:** 132 of 132 (38 hand-made checks: 11 of STEP 20.1, 11 of
    STEP 20.2, 8 and 8 of STEP 20.4; 28 checks of `fig_03`, 1 of the
    sources, 22 of `fig_04`, 22 of `fig_05`, 21 of `fig_06`). K1 (ii):
    199,778 points in `fig_04` and in `fig_05`, 199,234 in `fig_06`, 0 not
    allowed; each cell against its corners, its colour (for `fig_05`, the
    colour of `ggplot2` itself) and its hover text; no cell id; the 32
    outlines and 96 lines of the hatch; the legends. `tbl_21_map_qa.csv`:
    188 rows, 188 pass (65 hand-made).
  - **STEP 18.2:** 59 of 59 (31 hand-made checks: 21 of STEP 18.1, 10 of
    STEP 18.2; 28 checks of the render); the frames 6 of 6; check l:
    `tbl_21` 188 of 188 and the MD5 of 6 of 6 map files.
- **The size (measured):** `fig_04` and `fig_05` 7.10 MB each, `fig_06`
  5.73 MB, as estimated in task 20.3 (about 7 MB and 5.5–6 MB). The
  Habitat page loads 19.9 MB in its three frames; a frame loads only when
  the reader comes to it (`loading="lazy"`). hs1 of task 20.1: this size
  goes into the Limitations in Week 21.
- **Facts found in this task:**
  - `SDM_ID_BASE` (the cell id = iy × `SDM_ID_BASE` + ix) is in
    `R/00_functions_sdm.R`, not in `R/00_config.R`; a first test of the
    chat stopped on it, and `scripts/12` now sources that file.
  - `viridisLite::viridis()` gives colours of 8 hex digits (with the
    alpha); the maps write 6 digits.
  - A colour bar with an SVG gradient needs `url(#id)`, which the check of
    the legends refuses (no address); the bar is 60 small rectangles.
  - The author's view of the three maps on the basemap is not recorded
    here (the tiles do not load in the chat's workspace).
- **wk1 of task 20.1 (the author, 2026-11-29, after the run; the chat's
  recommendation):** task 20.4 (`fig_07`, `fig_08`) stays in Week 20.
- **Errors of the chat:** none found in the delivered code or in the
  forecasts of the run. In the chat's own tests before the delivery: the
  constant `SDM_ID_BASE` (see above) and a made-up table with a wrong row
  count; both were fixed before the delivery.
- **Dated notes:** Decision 29 points 5, 6, 9 and 13.
- **`project-plan.md`:** task 20.3 ticked; a dated note (wk1); the
  progress row. **`handoff.md`:** the Week-20 state; the site row of
  "Files that later weeks read"; the open items of the site; one gotcha.
  **`data-dictionary.md`:** `tbl_21_map_qa.csv`, `tbl_20_site_qa.csv`,
  `site/widgets/` and `site/_variables.yml`. **`naming-conventions.md`:**
  the `tbl_21` row; STEP 20.2 of `scripts/12`; the keys `fig04.*` and
  `fig06.*`.
- **Not committed at the time of this entry:** the code, the site files,
  the two QA tables and these docs.
- **AI-word check:** the new text of task 20.3 (the code comments, the
  page text, this entry, the dated notes and the lines of the other docs)
  has no hit of the fallback pattern of 59 common AI words and phrases of
  task 20.1.
- **Next:** task 20.4 — STEP 20.3, the maps of `fig_07` and `fig_08`
  (Decision 29 points 7–9), with their checks in STEP 20.4; it can reuse
  the cells, the hatch and the paths of tasks 20.2–20.3.

### 2026-11-28 — Week 20, task 20.2 complete: STEP 20.1 (the map of `fig_03`), its QA in STEP 20.4, and the path of the markers in K1

- **No Decision, no rule of a Decision, no data layer and no analysis
  table changed.** New: the map file of `fig_03`, the code that writes it
  and its QA, and the path of the markers in K1 (i) and K1 (ii) (kp1 of
  task 20.1). Changed: the map file of `fig_02` (the line of the census
  caveat, ec1), `site/_variables.yml`, two QA tables and three site files.
- **Entry state:** the docs of task 20.1 are committed (`2c1e752`, by the
  author); the working tree was clean before the code of this task.
- **The chat's test first (ts1):** the code was tested on made-up layers
  in the chat's workspace (R, and a render with Quarto 1.10.18): each
  hand-made case; STEPs 20.1 and 20.4 of `scripts/12` on a made-up
  project; STEP 18.2 on the made-up render. The CSS rule of the frames
  (fh1) is in the head of each rendered page. A browser test of the
  made-up map: the `svg` element of each map pane has
  `pointer-events: none`, so a feature in a lower pane gets the pointer
  where no feature of a higher pane is (12 of 12 points on the lines of
  the reserves).
- **The code (written by the chat to the repository folder):**
  - `R/00_config.R`: the row of `fig_03` in `SITE_MAPS`; the keys `t03`,
    `t03b`, `t13` and `t14p` of `SITE_VARS_TABLES`; the calls of `fig_03`
    in `MAP_QA_METHODS`; new constants `MAP_MARKER_METHODS`,
    `MAP_FIG02_CAVEAT`, `MAP_LABEL_MODELLED`, `MAP_PANES` (pn1),
    `MAP_READ_REFUSED` (rg1), `MAP_LINE_WEIGHT`, `MAP_FILL_OPACITY` (fo1),
    `MAP_LEGEND_WIDTH_PX`, `MAP_LEGEND_SYMBOL_PX` (lg2),
    `MAP_CONNECT_SCRIPT` and `MAP_CONNECT_NAMES` (cc1; 9 names of
    `scripts/07` STEP 12.7), and the block `MAP_FIG03_*` (the files, the
    path layer, the title, the sources line, the groups, the styles of the
    paths and the marks, the labels, the headings, the hover fields, the
    reserve fill).
  - `R/00_functions_map.R`: `map_call_points()` reads the points of each
    call, the lng/lat objects and the two arrays of a marker (`lat`, then
    `lng`), with the pane of the call; `map_check_leaflet()` (K1 (i)) and
    `map_qa_leaflet()` (K1 (ii)) take a list of allowed points for each
    pane (kp1); the legend heading of `fig_02` holds the line of the
    census caveat (ec1) and `map_qa_fig02()` checks it; a new section for
    task 20.2: `map_reader()` (rg1), the legend helpers (lg2),
    `map_fig03_data()`, `map_fig03_map()`, `map_qa_fig03_expect()`,
    `map_qa_fig03()` and their hand-made cases.
  - `R/00_functions_site.R`: `site_vars_fig03()`, the values of the
    caption of `fig_03` (vy1).
  - `scripts/11_build_site.R`: STEP 18.1 writes the keys `fig03.*`.
  - `scripts/12_build_maps.R`: STEP 19.2 prints its rows and does not
    write `tbl_21` (sp1); new STEP 20.1 (the map of `fig_03`) and STEP
    20.4 (the QA of the new map files; it writes `tbl_21_map_qa.csv` with
    the rows of STEP 19.2, then stops if a check fails).
  - `site/connectivity.qmd`: the frame of `fig_03` (class `tn-map`), a
    draft caption with the values of `_variables.yml`, a draft
    description (`desc-fig_03_reserve_network`) and the link to the PNG
    file. `site/growth.qmd`: the CSS rule is removed. `site/_quarto.yml`:
    the CSS rule of the frames in `include-in-header` (fh1; a part of task
    20.6).
- **The questions after the first run, and the author's answers
  (2026-11-28):**
  - **so1** (the chat's recommendation): the sources line of the map is
    the "Sources" line of the PNG file (tx1). It does not name ESA
    WorldCover or the gHM, which the resistance surface uses.
  - **cf2** (not the chat's recommendation, cf1): the reserves of `fig_03`
    have a fill. Then **fo1** (the chat's recommendation): the fill is
    `FIG_RESERVE_FILL` of `scripts/07` (the fill of the PNG file) at the
    opacity of the fills of `fig_02`, 0.9 (`MAP_FILL_OPACITY`; `fig_02`
    reads the same constant, and its file does not change), with the INK
    outline of `fig_02`. This changes cc1 for the reserves of `fig_03`.
    The question named `fig_03` only.
  - **oh2** (the chat's recommendation): the hover and the popup of a
    reserve are on its whole area, as in `fig_02`. This changes oh1 for
    `fig_03` (oh1: the line only). The paths, the cells and the marks are
    in higher panes and keep their own hover. The browser test after the
    change: 205 of 243 test points inside the made-up reserves get the
    reserve (0 before; the other points are outside the outline or under
    a mark).
  - **cv1** (no recommendation): the line of the census caveat of the
    map of `fig_02` stays as the chat drafted it (`MAP_FIG02_CAVEAT`).
  - **rd1** (the chat's recommendation): rg1 is built as `map_reader()`
    in `R/00_functions_map.R`, in the form of `fig_reader()` (k1 of task
    16.2). `fig_reader()` cannot name a layer of a GeoPackage or read a
    CSV file as text; it does not change, so `scripts/05`, `07` and `09`
    need no new run.
- **The run on the project machine (2026-11-28; two runs).** The first
  run (`scripts/11`, `scripts/12`, the render, `scripts/11`) passed with
  the reserves as outlines (`fig_03` 4,565,570 bytes; `tbl_21` 103 of 103;
  STEP 18.2 58 of 58). After cf2, fo1 and oh2, the second run
  (`scripts/12`, the render, `scripts/11`) gave the results below.
  - **STEP 19.1:** `MAP_* settings` 11 of 11. `fig_01` the same. The map
    of `fig_02` was written again in the first run (the caveat line;
    4,026,351 bytes, MD5 `b5ea1bc6aba0fb502c855d256b03c555`) and was the
    same in the second run.
  - **STEP 19.2:** 56 of 56 (27 hand-made checks: 17 of STEP 19.1, 10 of
    STEP 19.2; 8 checks of `fig_01`; 21 of `fig_02`, with the new check
    of the caveat line).
  - **STEP 20.1:** the hand-made case 11 of 11; the guards 7 of 7; 9 of 9
    constants read from `scripts/07`. 56 reserves; 47 nodes, 12 of them
    cut nodes; 73 edge paths (13 bridge links); 200 pinch points in 194
    cells of 10 km (6 cells with two); tiers 1, 2 and 3: 3, 98 and 99. The
    node marks by class: 33 other, 6 pendant, 6 stable linchpin, 1 stable
    linchpin that is `cross_group_dependent` (dashed), 1 linchpin that is
    not stable. The vertices after the rounding: paths 7,727, reserves
    129,894, states 20,216. The counts are those of the caption (the
    guards of vy1). K1 (i) 7 of 7. `fig_03_reserve_network.html`:
    4,565,569 bytes, MD5 `558fc8c9451d9a48ecd76ca3179a5a19`.
  - **STEP 20.4:** 48 of 48 (19 hand-made checks: 11 of STEP 20.1, 8 of
    STEP 20.4; 28 checks of `fig_03`; 1 check of the sources). K1 (ii):
    175,666 points, 0 not allowed, each in its pane; 0 of 2,859 texts with
    a decimal degree; 7 panes; each path, node mark, ring, 10 km cell and
    pinch-point mark against the inputs read again; 12 labels in the
    legend. ro1: the reserve outlines of `boundary_reserves_all_7755.gpkg`
    and of `stats_reserve_census_7755.gpkg` have the same vertices (56 of
    56 reserves). This closes the item of task 19.3 "no run compared the
    two files". `tbl_21_map_qa.csv`: 104 rows, 104 pass (46 hand-made).
  - **STEP 18.1:** 26 keys in `_variables.yml` (14 new keys `fig03.*`);
    `site/widgets/` holds 3 of the 3 files of `SITE_MAPS`.
  - **STEP 18.2:** 58 of 58 (30 hand-made checks: 20 of STEP 18.1, 10 of
    STEP 18.2; 28 checks of the render); check l: `tbl_21` 104 of 104 and
    the MD5 of 3 of 3 map files.
  - The chat cannot see the basemap (the tiles do not load in its
    workspace). The author's view of the map is not recorded here.
- **The size (measured):** `fig_03` is 4,565,569 bytes, a little above
  the estimate of task 20.1 (about 4–4.5 MB). Task 20.3 measures the maps
  of `fig_04`–`fig_06` and the Habitat page.
- **Facts found in this task:**
  - The PNG file of `fig_03` fills the reserves with `FIG_RESERVE_FILL`
    (`fig_mix(PAPER, PAL_GROW, 0.35)`, `#ACBCA6`) and draws no outline
    (`scripts/07` STEP 12.7).
  - With `fill = FALSE`, `leaflet` still writes `fillColor` (the line
    colour) and `fillOpacity` (0.2) into the file.
  - The `svg` element of each map pane has `pointer-events: none` (the
    CSS of Leaflet), so a lower pane gets the pointer where a higher pane
    has no feature.
  - Not done in this task: the count of R13 (pinch-point marks off their
    path line) is task 20.5.
- **Errors of the chat:** (1) the question cf said "outlines only, no
  fill, the same as the PNG". This was wrong: the PNG file fills the
  reserves and has no outline. The chat had not read the drawing code of
  the reserves in `scripts/07` before the first build. Found when the
  chat read that code after the answer cf2; the fill of the map is now
  the fill of the PNG file. (2) Before the second run the chat said that
  `fig_03` would be "a few bytes larger"; it was 1 byte smaller
  (`"fill":true` is 1 byte shorter than `"fill":false`; the colour and
  the opacity have the same length as the defaults).
- **Dated notes:** Decision 29 points 2, 10 and 13.
- **`project-plan.md`:** task 20.2 ticked; a dated note on task 20.3; the
  progress row; one pitfall. **`handoff.md`:** the Week-20 state; the
  site row and the table row of "Files that later weeks read"; the open
  items of the site; three new gotchas. **`data-dictionary.md`:**
  `tbl_21_map_qa.csv`, `tbl_20_site_qa.csv`, `site/widgets/` and
  `site/_variables.yml`. **`naming-conventions.md`:** the `tbl_21` row;
  STEPs 20.1 and 20.4 of `scripts/12`; the keys `fig03.*`; the pane
  names `tn_*`.
- **Not committed at the time of this entry:** the code, the site files,
  the two QA tables and these docs (task 20.8, or earlier if the author
  chooses; a push that changes `site/**` deploys the map).
- **AI-word check:** the new text of task 20.2 (the code comments, the
  page text, this entry, the dated notes and the lines of the other docs)
  has no hit of the fallback pattern of 59 common AI words and phrases of
  task 20.1 (built again by this chat; the patterns can differ).
- **Next:** task 20.3 — STEP 20.2, the maps of `fig_04`, `fig_05` and
  `fig_06`, with their checks in STEP 20.4; the size of each file and of
  the Habitat page. In these maps the reserve outlines lie over the
  cells: cf2 named `fig_03` only, so cc1 (outlines, no fill) holds there
  unless the author decides otherwise. wk1: the author decides after task
  20.3 if task 20.4 moves to Week 21.

### 2026-11-28 — Week 20, task 20.1: process choices of the maps of `fig_03`–`fig_08` (no code, no run)

- **No rule, value, data layer, table or script changed; no run.** No
  Decision: Decision 29 fixes the layers of each map. These are process
  choices of their form. *(Codes of task 20.1 have two letters, as those of
  task 19.2. Write "kp1 of task 20.1".)*
- **Entry state:** Week 19 is committed and pushed. Task 19.6 (the author,
  2026-11-27) gave two commits, not the three of the plan:
  - `cf1bf3d` has a `docs:` message, but it holds only the analysis files
    of tasks 19.3–19.4 (`scripts/11`, `scripts/12`, `scripts/00a`,
    `R/00_config.R`, `R/00_functions_map.R`, `R/00_functions_site.R`,
    `renv.lock`, `tbl_20_site_qa.csv`, `tbl_21_map_qa.csv`);
  - `2717e71` ("Week 19") holds the docs and the site files together.
  - The two commits are pushed, so the history does not change; this
    entry is the record. The Action built `gh-pages` (`a038a41`,
    2026-11-28 00:55 UTC) with the two map files. The docs of task 19.5
    said "task 19.6 open"; this entry and the dated notes of this task
    close it.
- **The author's answer (2026-11-28):** "wk1, sp1, ro1, oh1, hf1, tx1, ec1,
  lg2, mk1, pm1, lc2, pn1, rn1, cc1, rg1, fh1, hs1", then "kp1" (a second
  answer: the first answer had no code for kp). Each is the chat's
  recommendation.
  - **wk1:** tasks 20.2–20.4 stay in Week 20. The author decides again
    after task 20.3.
  - **sp1 (the STEPs):** STEP 20.1 (task 20.2) writes the map of
    `fig_03`; STEP 20.2 (task 20.3) the maps of `fig_04`–`fig_06`; STEP
    20.3 (task 20.4) the maps of `fig_07` and `fig_08`; each with K1 (i).
    STEP 20.4 is the QA of the new map files by the second path; it gets
    the checks of each map in the task that writes the map. STEP 19.2
    keeps its checks of `fig_01` and `fig_02`, but it does not write
    `tbl_21_map_qa.csv`: STEP 20.4 writes it with the rows of both QA
    STEPs, then stops if a check fails. Task 20.5 adds the checks across
    the files (R13; the sizes; the frames). Thus each task runs the full
    run order with all checks, and no temporary guard (as qw1 of task
    19.3) is needed. The order in the script: STEPs 19.1, 19.2, 20.1,
    20.2, 20.3, 20.4.
  - **ro1:** the maps of `fig_03`–`fig_08` read the reserve outlines from
    `boundary_reserves_all_7755.gpkg` (Decision 29 point 2; the file that
    the PNG code of these figures reads). `fig_02` keeps
    `stats_reserve_census_7755.gpkg`. The QA compares the vertices of the
    two files one time; this closes the item "no run compared the two
    files" of task 19.3.
  - **oh1:** a reserve outline shows the name and the state of the reserve
    on hover. Only the line gets the pointer (no events of the fill), so
    the cells below stay readable.
  - **hf1:** the hover fields of the list below.
  - **tx1 (Decision 29 T2):** each map has the form of t2a of task 19.3.
    The title (a draft from the title of the PNG file) is the heading of
    the legend. The attribution line gives the "Sources" line of the PNG
    file after the credit of the basemap, with the GBIF DOIs from the two
    DOI files under `data/raw/` (as `scripts/09` and `scripts/10`). Each
    label of Decision 29 point 10 is in the legend and in each hover text
    of a path, a pinch point and a value. No other text box.
  - **ec1 (proposal §7):** the legend of each map of `fig_04`–`fig_08`
    holds a short line of the effort caveat. The map of `fig_02` gets the
    line of its census caveat: a change of a built file (its MD5 and its
    QA rows change; task 20.2). In `fig_03` the label "modelled, not
    observed" does this work (no record is an input of the Stage-2
    surface). Reason: proposal §7 asks that each published map states
    its effort caveat, and a map file has its own URL (Decision 28 R8);
    mb1 of task 19.3 put the caveat of `fig_02` in the page text only.
  - **lg2:** one legend for each map of `fig_03`–`fig_08`, written as its
    own HTML (`addControl`) with small SVG symbols: a solid or a dashed
    line, a circle, a ring, a square of 10 km, the hatch. Reason: the
    marks of `fig_03` and the line types of `fig_08` differ by shape,
    size or dash, not by colour only (the rule of the PNG file of
    `fig_03`), and `addLegend()` writes a square of one colour. The legend
    of `fig_02` stays `addLegend()`.
  - **mk1 (the marks of `fig_03`):** circle markers with the colours of
    the PNG file. A linchpin that is `cross_group_dependent` has a dashed
    outline (the PNG: a diamond). A cut node is a ring (a second circle
    with no fill). No linchpin number: the hover gives the names, and the
    key list of the PNG file is not in the map. A pinch point is a small
    circle at the centre of its 10 km cell, with the outline of the cell
    (N1).
  - **pm1:** one mark and one cell outline for each 10 km cell of
    `tbl_03b_pinch_points.csv` (194 cells for the 200 pinch points). The
    hover lists each pinch point of the cell. The colour is the highest
    tier in the cell (the PNG file draws tier 1 last).
  - **lc2:** check boxes (overlay groups) that hide a layer of lines or
    marks: the paths, the nodes and the pinch points in `fig_03`; the
    Stage-2 paths in `fig_07`; the SDM-based paths and the Stage-2 paths
    in `fig_08`. No button in `fig_04`–`fig_06`. The cells, the hatch,
    the reserve outlines and the state lines always show.
  - **pn1:** map panes in the draw order of the PNG files. The highlight
    then brings a feature to the front of its own pane only.
  - **rn1:** the SVG renderer, as in `fig_02`. The chat's browser test
    gives the time of the first draw at a width of 1280 px and 412 px; the
    author checks the maps on a phone.
  - **cc1 (start values):** the cells, the lines and the marks take the
    colours of the PNG files: `fig_04`–`fig_08` from `R/00_config.R`
    (`FIG_STAGE3_PALETTE`, `FIG_GISTAR_COLOURS`, `SDMRES_FIG07_*`,
    `SDMRES_FIG08_*`), and `fig_03` from the top-level constants of
    `scripts/07` STEP 12.7, read by `map_read_constants()` (parsed, not
    run; `scripts/07` does not change). The state lines and the reserve
    outlines are as in the map of `fig_02`: the frame colours of the PNG
    files are for a plain background, not for a basemap. The widths in
    pixels are in the `MAP_*` block.
  - **rg1:** a read list for each map (`fig_reader()` of
    `R/00_functions_fig.R`; k1 of task 16.2): a map reads only the files
    of its list. No tiger layer (`occ_tiger_*`, `kde_tiger_*`,
    `hot_tiger_*`) and no model file is on a list.
  - **kp1 (Decision 29 K1):** each `leaflet` call of a map has its own
    list of allowed kinds of points (the list below). K1 (i) and K1 (ii)
    read the arrays of the markers as well as the lng/lat objects. This
    agrees with ht1 of task 19.2 (the hatch points in the hatch layer
    only).
  - **fh1:** one frame for each map: `fig_03` on the Connectivity page;
    `fig_04`, `fig_05` and `fig_06` on the Habitat page; `fig_07` and
    `fig_08` on the Check page. Each has the class `tn-map` (620 px tall,
    780 px below a screen width of 768 px; mp1 of task 19.3), a draft
    caption, a draft description (`desc-<PNG stem>`) and the link to the
    copy of its figure (fr1). In task 20.2 the CSS rule of the frames
    moves from `growth.qmd` into `site/_quarto.yml` (`include-in-header`,
    `text`), so that one rule holds for each page: a part of task 20.6,
    done first. No new file goes into `_site/`, so check f does not
    change.
  - **hs1:** the hover texts as hv1 of task 19.2 (a label, and the same
    text in a popup) in each layer. The size of the files and of the
    Habitat page goes into the Limitations when it is measured (task
    20.3).
- **The hover fields (hf1).** Each value of a table with the numbers of d1
  of task 18.4; a field as "field: value" (hv1).
  - All maps, the reserve outlines: the name and the state (reserve
    layer).
  - `fig_03`, the edge paths: the pair, bridge link (yes or no),
    `cost_rkm`, `path_km`, `gap_km`, "modelled, not observed"
    (`tbl_13_network_links.csv`).
  - `fig_03`, the nodes: `node_name`; each reserve of the node with its
    state; `set_id`, `set_size`, `degree`, `betweenness_norm`,
    `linchpin`, `stable_linchpin`, `cross_group_dependent`, `cut_node`,
    `pendant`, `n_pinch_points` (`tbl_03_reserve_network.csv`; the values
    of a node are the same in each of its rows).
  - `fig_03`, the 10 km cells: "10 km cell; modelled, not observed";
    `state`, `district`; for each pinch point of the cell `pinch_tier`,
    `links`, `road_class_top`, `n_edges`, `n_bridges`, `n_variants_near`
    (`tbl_03b_pinch_points.csv`; no 1 km field and no unit id).
  - `fig_04` and `fig_05`, the cells: the class (by rank); the value to 2
    decimals ("< 0.01" below 0.005; rd1) with `SDM_PUB_VALUE_LABEL`; for
    a hatched cell, the line of Decision 29 point 9
    (`sdm_prediction_cell02.csv`).
  - `fig_06`, the cells: the Gi\* class (`hot_effort_inat_cell02.csv`
    only).
  - `fig_07`: the cells, the current class (by rank) and the line of
    point 9 for a hatched cell (`circ_current_main_phase1_cell02.csv`);
    the Stage-2 paths, the pair, `top_current_share` (the `main` rows of
    `tbl_19_sdmres_compare.csv`) and "modelled, not observed".
  - `fig_08`: the SDM-based paths, the pair, `route_overlap`,
    `material_route`, `material_rank`, `material_pair`,
    `path_length_ratio` (the `main` rows of `tbl_19_sdmres_compare.csv`
    only) and "modelled, not observed"; the Stage-2 paths, the pair,
    compared (yes or no) and "modelled, not observed"; the hatch outline,
    the line of point 9 (no cell layer in `fig_08`).
  - No hover: the state lines, the hatch lines, and the hatch outline of
    `fig_04`, `fig_05` and `fig_07` (not interactive; the cell below gives
    the line of point 9).
- **The allowed points (kp1).** Each coordinate rounded by rd1, with the
  same transform in the build and in the check.

  | Map | Layer | Allowed points |
  |---|---|---|
  | all | state lines; reserve outlines | the vertices of `boundary_states_7755.gpkg`; of `boundary_reserves_all_7755.gpkg` (56 reserves) |
  | all | `fitBounds` and the fit hook | the box of `map_bounds()` |
  | `fig_03` | edge paths | the vertices of the 73 baseline lines (centres of 1 km cells) |
  | `fig_03` | node marks | the 47 points of `pinch_node_points()` |
  | `fig_03` | 10 km cells; pinch-point marks | the corners of the 194 cells; their centres |
  | `fig_04`–`fig_07` | model cells | the 4 corners (multiples of 0.2°) of the 6,969 cells |
  | `fig_04`, `fig_05`, `fig_07`, `fig_08` | hatch outline; hatch lines | the corners of the 32 cells; their corners and the midpoints of their edges |
  | `fig_07`, `fig_08` | Stage-2 paths | the vertices of the 97 baseline lines |
  | `fig_08` | SDM-based paths | the cell centres, (i + 0.5) × 0.2°, of the 94 lines |

- **The calls of `MAP_QA_METHODS`.** Each map of `fig_03`–`fig_08`:
  `addProviderTiles`, `createMapPane`, `addPolygons`, `addControl`; also
  `addPolylines`, `addCircleMarkers` and `addLayersControl` (`fig_03`);
  `addPolylines` (`fig_04`, `fig_05`); none (`fig_06`); `addPolylines`
  and `addLayersControl` (`fig_07`, `fig_08`).
- **Facts given with the choices** (the sources are in the new section of
  `references.md`):
  - `leaflet` 2.2.3 (the tag v2.2.3): `addCircleMarkers()` writes its
    points as two plain arrays, `lat` first, then `lng`
    (`R/layers.R`). `map_widget_points()` and `map_qa_points()` of Week 19
    read only objects with the names `lng` and `lat`, so a marker layer
    would pass K1 (i) and K1 (ii) with no point checked. `fig_02` has no
    marker: its result stands. Task 20.2 adds the path of the markers to
    both functions, with a planted error in the two hand-made cases.
  - The highlight of `leaflet` brings a feature to the front on
    mouse-over and does not put it back on mouse-out
    (`javascript/src/methods.js`): the reason for pn1.
  - `addLegend()` writes each colour into the CSS `background` of a
    square (`javascript/src/methods.js`): the reason for lg2.
  - `addMapPane()` writes the call `createMapPane` (`R/mapPane.R`).
  - The Leaflet reference (1.9.4): the map option `preferCanvas` puts the
    paths on a Canvas renderer; all paths are SVG by default. The
    reference gives no speed figure (rn1).
  - Quarto: `include-in-header` with `text:` in `_quarto.yml` applies to
    each page of a website (a forum answer; not to be cited on the site;
    the render of task 20.2 checks it) (fh1).
  - From the files of the project: `tbl_13_network_links.csv` gives the
    73 edges of `fig_03` (`link_role` = `edge`: 60 links and 13 bridges);
    `tbl_03b_pinch_points.csv` has 200 pinch points in 194 cells of 10
    km; `tbl_19_sdmres_compare.csv` has 94 compared rows and 3 rows that
    are not compared for `main`; `sdm_rank_class()`
    (`R/00_functions_sdm.R`) gives the current class of `fig_07` again
    (FC1 of task 17.5); the colours of `fig_03` are single top-level
    assignments in `scripts/07`, but `fig_spec` is assigned two times, so
    `map_read_constants()` cannot read it.
  - The lines of `fig_08` (Q2): `lcp_sdm_network_7755.gpkg` holds lines in
    EPSG:7755, not the cells of a path. The map converts each vertex back
    to longitude and latitude and rounds it by rd1; a guard stops the
    script if a vertex is more than 1e-6° from a cell centre (an odd
    multiple of 0.1°).
  - The points of 0.1° are on separate lattices: a corner is (even,
    even), a midpoint of an edge is (even, odd) or (odd, even), and a cell
    centre is (odd, odd), in multiples of 0.1°. Thus the check of each
    kind is exact.
  - **The size of the files (an estimate, not measured):** `fig_02` is
    4,026,202 bytes with 164,389 points, and each map holds the same
    outlines and state lines (B1). The 6,969 cells add about 0.7 MB, and
    their hover texts about 2 MB (hv1 writes each text two times).
    Estimates: `fig_04` and `fig_05` about 6–7 MB each, `fig_06` about
    5–6 MB, `fig_07` about 6 MB, `fig_03` and `fig_08` about 4–4.5 MB
    each; the Habitat page about 17 MB in three lazy frames. Each is
    below the limit of sz1 (10 MB).
- **Errors of the chat:** (1) the fork list of task 20.1 said "17 forks"
  and had 18 (the fork ec was added last); the first answer had no code
  for kp, and the chat asked again. (2) A reply of 2026-11-28, before the
  fork list, said that the lines of `fig_08` could also be made again from
  the cell centres; the layer holds lines, not cells (corrected in the
  fork list).
- **Dated notes:** Decision 29 points 2, 10 and 13.
- **`project-plan.md`:** tasks 19.6 and 20.1 ticked; dated notes on tasks
  20.2–20.6 (sp1, fh1, ec1) and on the pitfalls; the progress row.
  **`handoff.md`:** the Week-20 state; the dated notes of task 19.6;
  three new gotchas. **`references.md`:** a new section "Maps of
  `fig_03`–`fig_08` (task 20.1)". `README.md` changes at the docs close
  (task 20.7).
- **AI-word check:** the new text of task 20.1 (this entry, the dated
  notes, the lines of `project-plan.md` and `handoff.md`, and the new
  section of `references.md`) has no hit of a fallback pattern of 59
  common AI words and phrases. The patterns of earlier tasks are not in
  the repository, so this chat built the pattern again (the project
  terms "robust" and "landscape" are not in it); the patterns can
  differ.
- **Next:** task 20.2 — STEP 20.1 of `scripts/12` (the map of `fig_03`),
  its checks in STEP 20.4, the path of the markers in K1 (i) and K1 (ii),
  the line of the census caveat in the map of `fig_02` (ec1), the frame of
  the Connectivity page, the CSS rule in `_quarto.yml` (fh1) and the
  values of the caption in `site/_variables.yml`; the chat's test first
  (ts1).

### 2026-11-27 — Week 19, task 19.5: docs close; the Week-20 plan

- **No rule, value, data layer, table or script changed; no run.** The
  docs of tasks 19.3–19.5 match the code and the runs of 2026-11-26 and
  2026-11-27. Nothing of tasks 19.3–19.5 is committed yet: the commits and
  the push are task 19.6 (the push deploys the site, Decision 28 d1).
- **`methodology.md`:** the status lines; the change-log entries of tasks
  19.3, 19.4 and 19.5; dated notes on Decision 29 points 2, 10 and 13.
- **`project-plan.md`:** tasks 19.3–19.5 ticked; the progress row of
  Weeks 19–22; the Week-20 plan ("Week 20 — task breakdown"; a draft plan;
  it makes no Decision).
- **`handoff.md`:** the Week-19 state; the Week-20 entry point (in place of
  the Week-19 entry point); the site row and the table row of "Files that
  later weeks read"; the open items of the site; new gotchas and dated
  notes; the Week-19 log entry.
- **`naming-conventions.md`:** `scripts/12` built (STEPs 19.1–19.2);
  `tbl_21_map_qa.csv` built; the site files `site/widgets/`,
  `site/_variables.yml`, the ids `desc-<PNG stem>` and the class `tn-map`.
- **`data-dictionary.md`:** a new section for `tbl_21_map_qa.csv`; a dated
  note on `tbl_20_site_qa.csv`; the site files `site/widgets/*.html` and
  `site/_variables.yml`.
- **`references.md`:** a dated note on the `ggiraph` entry (the version on
  the project machine).
- **`README.md`:** the status, the stack, the story-site row and the run
  steps of the site (with `scripts/12`).
- **`sensitive-data-policy.md`:** no change (§3 names Decision 29 point 13
  for the check of a map file).
- **AI-word check:** the new text of tasks 19.3–19.5 in the docs has no hit
  of a fallback pattern of 59 common AI words and phrases. The pattern of
  tasks 19.1–19.2 is not in the repository, so this chat built the
  pattern again (59 entries; the project terms "robust" and "landscape"
  are not in it). The two patterns can differ.
- **Next:** task 19.6 — the commits (`analysis:`, `site:` and `docs:`
  separate) and the push; then Week 20, task 20.1.

### 2026-11-27 — Week 19, task 19.4 complete: STEP 19.2 (the QA of the map files) and the checks of STEP 18.2

- **The run on the project machine (2026-11-27):** STEP 19.2 — 52 of 52
  pass (24 hand-made checks: 15 of STEP 19.1 and 9 of STEP 19.2; 8 checks
  of `fig_01`; 20 checks of `fig_02`); STEP 18.2 — 57 of 57 pass (29
  hand-made checks: 19 of STEP 18.1 and 10 of STEP 18.2; 28 checks of the
  render). The author: "Map looks good". The first run of a new QA table
  needs one more render (the list of the Data page; the NOTE of STEP
  19.2): `scripts/11`, `scripts/12`, the render, `scripts/11`, the render,
  `scripts/11`.
- **STEP 19.2 (`scripts/12`; K1 (ii) of Decision 29 point 13).** A second
  path: it reads each saved file (the JSON of the widget in the file,
  `map_qa_read()`) and reads the source layers and `tbl_01` again. Only
  the constants of `scripts/05` (the colours and the breaks) come from
  STEP 19.1. The hand-made case `map_qa_self_test()` (9 checks) runs
  first. The checks:
  - each file: one widget, with the id of its file; self-contained (no
    script, style sheet, image or frame from another place; the text
    inside a script is not read); the size against `MAP_MAX_BYTES`; the
    MD5 of the file (a record for check l).
  - `fig_02`: each call on `MAP_QA_METHODS` ("no other layer"); one
    basemap, `MAP_BASEMAP`; each point a vertex of the reserve outlines
    or of the state lines (rounded as rd1), and no point with more than
    5 decimals; `fitBounds` and the box of the fit hook are one box that
    holds each point and is no wider than needed; the data limits are the
    range of the points; the zoom limits (4 and 10); no decimal degree in
    a text; the state lines (one layer, no fill, one feature for each
    feature of the layer); the reserve outlines (one layer, once, one
    feature with its `unit_id` for each reserve with a polygon); the
    buttons (one for each round, 2022 first); the hover texts against the
    layer (the name, the state, the round, the estimate); each class
    against the estimate (the breaks of `scripts/05`); each colour against
    the class; the colours, the popups and the labels of the first view
    (2022); the legend.
  - `fig_01`: one bar for each reserve of `tbl_01` with a value, with its
    `unit_id`; the hover text of each bar against `tbl_01` (the name and
    the fields of `MAP_FIG01_HOVER`); no lng/lat object in the file
    (Decision 29 point 14); no decimal degree in a text.
- **`tbl_21_map_qa.csv`** (nm1): the columns `file`, `group`, `check`,
  `value`, `pass` (the format of `tbl_20` and the column `file`). Counts,
  names, TRUE/FALSE and the MD5 of each file; no coordinate. The table is
  written before the stop on a failure.
- **STEP 18.2 (`scripts/11`; ck1 of task 19.2).** `site_qa_page()` reads
  the frames (the `src`, the `title`, the text of the element that
  `aria-describedby` names, the first link to `figures/` after the frame
  in the same section) and counts the widgets in a page itself.
  - check a: a map file in `widgets/` is not a page.
  - check b: each map of `SITE_MAPS` is a frame on the page of its figure,
    once; each frame has the link to the file of its figure after it;
    each map file in `_site/widgets/` has the MD5 of its file in
    `site/widgets/`. The image check counts only the figures that are not
    on `SITE_MAPS`.
  - check c: each frame has a title and a description.
  - checks f and g: the map files of `SITE_MAPS` are allowed.
  - check i: no widget in a page itself; no frame that is not a map of
    `SITE_MAPS`.
  - check l (new): `tbl_21_map_qa.csv` passes and holds the MD5 of each
    map file in `_site/widgets/`. Thus a map file that changed after STEP
    19.2 fails check l.
- **Removed:** `SITE_ALLOW_WIDGETS` (R9 of Week 18; ck1) and the guard
  `SITE_QA_WIDGETS` of task 19.3 (qw1).
- **The chat's choices in the task** (stated with the delivery on
  2026-11-26; the author ran the code and did not ask for a change):
  - the format of `tbl_21` (above) and its MD5 row;
  - check c reads the description through `aria-describedby`: in
    `growth.qmd` each description is in a div `#desc-<PNG stem>`, and the
    frame names it. A screen reader also reads this link;
  - `fig_01` in STEP 19.2: Decision 29 point 13 is for maps; for the
    chart, the file checks, the bars and the hover texts against `tbl_01`,
    and no geometry.
- **The chat's tests (made-up layers; ts1):** each self-test passes (19,
  10, 15 and 9 checks). The checks found each planted error: a point that
  is not a vertex; a coordinate with 6 decimals; a decimal degree in a
  text; a script from another place; a call not on the list; a file over
  the size limit; in `fig_02`, a changed estimate, colour, class or name;
  a changed map file in `_site/widgets/` (checks b and l fail). A full run
  on the made-up layers: STEP 19.2 52 of 52, STEP 18.2 57 of 57.
- **Found in the tests:** the library `leaflet-providers` holds an `<img>`
  tag with a web address as text inside a script (the credit of another
  basemap), so the scan for references skips the text of the scripts; the
  serializer writes `</` as `<\/` in the JSON, so a check reads the parsed
  JSON, not the raw file; `ggiraph` writes each hover text escaped twice
  in its SVG.
- **The item "Not checked" of task 19.2** is now checked: Quarto 1.10.18
  copies `site/widgets/*.html` with `resources:` and does not change them
  (check b: the MD5, 2 of 2).
- **Values of the run** (from `tbl_21_map_qa.csv`): `fig_02` — 164,389
  points, 0 not allowed; 36 of 36 state features; 56 of 56 reserves; 168
  hover texts (56 reserves, 3 rounds), each as the layer; 661 texts, no
  decimal degree; 4,026,202 bytes. `fig_01` — 48 bars for 48 reserves with
  a value; 48 hover texts as `tbl_01`; no lng/lat object; 207,062 bytes.
- **Not checked:** the map with a screen reader; a phone of the author
  (the author's device for "Map looks good" is not recorded).

### 2026-11-26 — Week 19, task 19.3 complete: STEP 19.1, the interactive `fig_01` and `fig_02`

- **The run on the project machine (2026-11-26):** both figures render;
  the author: "Looks good" (each run). STEP 19.1: the hand-made case 15
  of 15; `MAP_*` settings 10 of 10; the guards 7 of 7; the constants of
  `scripts/05` 20 of 20 (parsed, not run); `fig_01` checks 6 of 6;
  `fig_02` K1 (i) 7 of 7 and its checks 4 of 4. Versions: R 4.5.2, pandoc
  3.10, `leaflet` 2.2.3, `ggiraph` 0.9.7, `gdtools` 0.6.0, `htmlwidgets`
  1.6.4. *(fs2 below was built and run on 2026-11-27, with task 19.4.
  With fs2, `fig_02` has 6 checks in STEP 19.1 (the one check of fg1
  became three); the run of 2026-11-27 passed STEP 19.1, because STEP 19.2
  runs only after it. Its console text was not sent.)*
- **Code (sc1, nm1):** `R/00_functions_map.R` (new) and
  `scripts/12_build_maps.R` (new; STEP 19.1); in `R/00_config.R` the list
  `SITE_MAPS`, `SITE_WIDGET_DIR`, `SITE_VARIABLES_FILE`, `SITE_VARS_*` and
  the block `MAP_*`; in `R/00_functions_site.R` the scan and the page
  references for the frames, `site_vars_growth()` and
  `site_variables_lines()`; in `scripts/11` STEP 18.1 the page guards of
  the frames and the PNG links, the scan of `site/widgets/`, and
  `site/_variables.yml` (vy1); `site/growth.qmd` (two frames, the captions
  and the descriptions: chat drafts); `site/_quarto.yml` (`resources:`);
  the `scripts/00a` list (rv1). `scripts/12` reads the constants of
  `scripts/05` (`MAP_GROWTH_NAMES`) by a parse of the file, not by a run.
- **`renv.lock` (rv1):** `renv::snapshot()` by the author after the first
  run of `scripts/12`; 29 packages added, among them `leaflet` 2.2.3,
  `leaflet.providers` 3.0.0, `htmlwidgets` 1.6.4, `htmltools` 0.5.9,
  `ggiraph` 0.9.7, `gdtools` 0.6.0, `systemfonts` 1.3.4 and `rmarkdown`
  2.30.
- **The author's choices in the task (2026-11-26)** (codes of task 19.3;
  write "fn1 of task 19.3"):
  - **fn1:** `MAP_FIG01_FONT_FILE <- FALSE` — the chart file holds no font
    file; the browser uses its own sans font, so the text can look
    different on another computer. In the chat's test (`ggiraph`
    0.9.8.36, a development version), the default font set of `ggiraph`
    put the Liberation fonts in the file: 9.2 MB; with an empty font set,
    205 KB. The run with `ggiraph` 0.9.7: 207,062 bytes.
  - **qw1:** a temporary guard (`SITE_QA_WIDGETS <- FALSE`): while
    `site/widgets/` held a file, STEP 18.2 did not run, so that the run
    order 11, 12, render, 11 held before task 19.4. Removed in task 19.4.
  - **mb1 with t2a:** no text box in the map of `fig_02`. The title (a
    draft, "Tiger population by reserve, 2014-2022") is the heading of the
    legend; the data sources follow the credit of the basemap in the
    attribution line (Decision 29 point 10, T2). The caveat and the names
    of the reserves with no polygon are page text. The first text of mb1
    (by the chat) also took the title and the sources out of the map file;
    the chat had not checked T2, and t2a keeps it. The author's "Looks
    good" was read as t2a; the reading was stated in the reply.
  - **mp1:** the first view keeps the reserves free of the controls. The
    fit hook (`map_fit_js()`) measures the controls and adds a margin at
    the left and the right (a wide frame) or at the top and the bottom (a
    narrow frame): the one with the larger scale before the zoom limits.
    The frame of a map is 620 px tall, and 780 px on a screen narrower
    than 768 px (a CSS rule in `growth.qmd`, the class `tn-map`). In the
    chat's test (made-up layers over the extent of India), no reserve was
    under a control at screen widths of 412 to 1280 px; at 320 px, India
    at zoom 4 (zm1) is wider than the frame, so its east and west edges
    are cut, and no control covers them.
  - **fs2 (it changes fg1):** the reserve outlines are in the file once
    (the layer id is `unit_id`). The three buttons are empty base groups;
    the hook `map_rounds_js()` changes the fill colour, the label and the
    popup of each outline, and it holds the highlight on hover (the
    `highlightOptions` of `leaflet` set the style of the creation again on
    mouse-out, so the colour of 2022 came back; seen in the chat's test).
    The outlines do not change (B1 holds). Size of `fig_02`: 9,660,415
    bytes with one layer for each round; 4,026,202 bytes with fs2. The
    control lists the rounds 2014, 2018, 2022 from the top; 2022 is
    selected first.
- **Corrections of the chat's draft text:**
  - `fig_01`: 10 reserves have no value, and the titles of the panels
    count 9. The Sundarbans complex has no reserve with a value, so the
    chart (as the PNG file of `scripts/05`) has no panel for it. A new
    value `fig01.no_panel` names these reserves in the caption (now
    "Sundarbans").
  - `fig_02`: the caption names the reserves with no polygon from
    `fig02.n_not_drawn` and `fig02.not_drawn`, which STEP 18.1 takes from
    `tbl_07_census_join_check.csv` (the column `geometry_present`;
    `SITE_VARS_TABLES` gets `t07`). Now: 2, "Dholpur-Karauli, Pilibhit".
    STEP 19.1 stops if the layer or the chart gives another list or
    count.
  - fr1 said "Static version (PNG)". `fig_02` has no PNG file
    (`fig_02_growth_animation.gif`), so its link says "Animated version
    (GIF)".
- **Found in the tests:** the SVG id of a `ggiraph` chart (`canvas_id`)
  must differ from the element id (else a script error in the browser);
  the toolbar of the development version needed `hidden = c("selection",
  "zoom", "misc")`; the default page padding of `htmlwidgets` (40 px) is
  set to 0.
- **The reserve outlines of `fig_02`** come from
  `stats_reserve_census_7755.gpkg`, the left join of the census onto
  `boundary_reserves_all_7755.gpkg` (`scripts/03` STEP 6), so they are the
  outlines of the boundary layer (Decision 29 point 2). From the code; no
  run compared the two files.
- **Values of the run:** `fig_01` — 48 bars; 10 not ranked; 4 panels
  (Shivalik-Gangetic (Terai Arc) 4 not ranked; Central India & Eastern
  Ghats 4; Western Ghats 1; North-East Hills & Brahmaputra 0); no panel:
  Sundarbans; SVG 9 × 11.52 in. `fig_02` — 58 reserves read, 56 with a
  polygon; not drawn: Dholpur-Karauli, Pilibhit; vertices (rounded,
  unique): reserves 129,894, states 20,216; the maximum zoom 10. Reserves
  by class and round (0 (real), 1-20, 21-50, 51-100, 101-200, >200, No
  estimate): 2014 — 1, 23, 7, 9, 3, 1, 12; 2018 — 3, 20, 11, 9, 5, 1, 7;
  2022 — 5, 22, 6, 10, 7, 1, 5. The values of the captions
  (`site/_variables.yml`): 58 reserves, 48 ranked, 10 not ranked; the
  totals 1,586 (45 reserves), 1,958 (50) and 2,257 (52).
- **The chat's tests (ts1):** R 4.3.3, the development versions of
  `ggiraph` and `gdtools`, pandoc 3.1.3; made-up layers; the pages seen
  in a browser at 1280 px and 412 px wide. The ESRI tiles do not load in
  the chat's workspace (its network); the author saw the basemap.

### 2026-11-26 — Week 19, task 19.2: process choices of the maps and the chart (no code, no run)

- **No rule, value, data layer, table or script changed; no run.** The
  docs of task 19.1 are committed (`7cae6de`; the tick of task 18.8 in
  `ac2f48a`, by the author).
- **The author's answer (2026-11-26):** "mt1, ch1, bm1, zm1, sc1, nm1, lv1,
  fg1, fr1, hv1, rd1, ht1, sz1, vy1, ck1, rv1, ts1". Each is the chat's
  recommendation. *(Codes of task 19.2 have two letters, so that they do
  not mix with the codes of Decision 29. Write "ch1 of task 19.2".)*
  - **mt1 (the map tool):** `leaflet`; each map is saved with
    `htmlwidgets::saveWidget(selfcontained = TRUE)` (Decision 28 R8). A
    guard `rmarkdown::pandoc_available()` stops the script with no pandoc,
    and makes renv record `rmarkdown`. The Leaflet recipe of the tools
    record applies: `fitBounds` last; a wait for the real height of the
    frame before `fitBounds`; `zoomSnap` 0.1; small bounds made wider;
    `minZoom` below the fit.
  - **ch1 (the chart of `fig_01`):** `ggiraph`, an htmlwidget that writes
    SVG. The chart uses the `ggplot` code of `fig_01` (`scripts/05` STEP 5)
    with interactive bars, and it reads `tbl_01_reserve_growth.csv` only.
  - **bm1 (the basemap):** `Esri.WorldGrayCanvas` (the Light Gray Canvas
    base) in each map, with no label layer and no road overlay.
  - **zm1 (Decision 29 Z2):** `minZoom` 4 in each map; the maximum zoom is
    10 for `fig_02` and `fig_03`, and 9 for `fig_04`–`fig_08`. Judgement
    values: at 20° N a 0.2° cell is about 75 px at zoom 9; a 1 km cell is
    about 7 px at zoom 10; India is about 670 px wide at zoom 5.
  - **sc1 (the script):** a new script `scripts/12_build_maps.R` and a new
    function file `R/00_functions_map.R`. The script reads
    `data/processed/` and `outputs/tables/`; it writes the map and chart
    files into `site/widgets/` and its QA table. `scripts/11` reads no
    file under `data/` (no change). Run order: source `scripts/11` (STEP
    18.1), source `scripts/12`, `quarto render site` in the Terminal,
    source `scripts/11` again (STEP 18.2).
  - **nm1 (the names):** `site/widgets/<PNG stem>.html`, one file for each
    figure (for example `fig_02_growth_animation.html`); a config block
    `MAP_*`; the functions `map_*` and the second path `map_qa_*`; STEP
    19.1 (task 19.3) and STEP 19.2 (task 19.4); the QA table
    `tbl_21_map_qa.csv`. The slug of `fig_02` says "animation"; its map has
    a radio control (fg1).
  - **lv1:** `fig_04` and `fig_05` are two maps, one for each figure.
  - **fg1 (the form of `fig_02`):** one map with three layers (2014, 2018,
    2022) and radio buttons; 2022 shows first; the fixed classes and the
    colours of `scripts/05` (`POP_BREAKS`, `POP_RAMP`), with "No estimate"
    and "0 (real)" kept apart.
  - **fr1 (the frame):** a page shows each map in an `<iframe>` (a
    `title`, `loading="lazy"`, width 100 %). Below the frame: the draft
    alt text as a short description and a link "Static version (PNG)" to
    the copy in `site/figures/`, which stays. `site/_quarto.yml` gets
    `resources: widgets/`, so that Quarto copies the map files.
  - **hv1:** a label on hover and the same text in a popup on click or
    tap.
  - **rd1 (the rounding):** each coordinate to 5 decimals of a degree
    (about 1.1 m), and the same rounding in the check; the corners of the
    0.2° cells stay exact. The cloglog value to 2 decimals, "< 0.01" below
    0.005. Other numbers by d1 of task 18.4.
  - **ht1 (the hatch of Decision 29 H3):** lines at 45° (y = x + c), with
    c in steps of 0.1°: 3 lines in each cell (the corner diagonal and two
    lines through the midpoints of the edges), as in the PNG files. Each
    end of a line is a multiple of 0.1°; the check allows these points for
    the hatch layer only.
  - **sz1 (Decision 29 point 13):** a limit of 10 MB for each map file (a
    judgement value); above it the script stops, and the author decides
    (Decision 29 point 2). The coordinate check is exact after the
    rounding of rd1 (within 1e-9°).
  - **vy1:** `scripts/11` writes `site/_variables.yml` (STEP 18.1), from
    the committed tables only.
  - **ck1 (the site checks):** a list `SITE_MAPS` (the file, the figure,
    the page, the kind) in `R/00_config.R` takes the place of
    `SITE_ALLOW_WIDGETS`. STEP 18.1 (task 19.3): the config guard, the
    scan (an `.html` file in `site/widgets/` only if it is on
    `SITE_MAPS`; `.js` and `.json` stay refused) and the page guards (the
    frames, the PNG links). STEP 18.2 (task 19.4): check b (each map of a
    page is a frame; its file in `_site/` has the MD5 of the file in
    `site/widgets/`), check c (a title and a description for each frame),
    checks f and g (the map files are allowed), check i (no frame that is
    not on `SITE_MAPS`), and a new check l (`tbl_21_map_qa.csv` passes).
  - **rv1 (rule S1):** `renv::snapshot()` after the first run of
    `scripts/12` records `leaflet`, `htmlwidgets`, `htmltools`,
    `leaflet.providers`, `rmarkdown` and `ggiraph` with their
    dependencies. The `scripts/00a` list gets `ggiraph` and `rmarkdown`,
    and the comment "Planned, not used yet" changes.
  - **ts1 (the chat's tests):** the chat installs R 4.3.3 from `apt`,
    builds `leaflet` and `leaflet.providers` from their GitHub sources,
    and for ch1 also `ggplot2` 4.0.3, `systemfonts`, `gdtools` and
    `ggiraph`. It tests on made-up layers, with no data file. The run on
    the project machine is the record. If a build fails, the chat says
    so, and the author's run tests that part.
- **Facts given with the choices** (the sources are in the new section of
  `references.md`): the ESRI tile address and its credit; the maximum zoom
  of `Esri.WorldGrayCanvas` (16) and of the two terrain basemaps (13); the
  metres per pixel at each zoom; `ggiraph` 0.9.6 (it imports `ggplot2`
  4.0.0 or later, `gdtools` and `systemfonts`; compiled code; SVG
  output); the size of a self-contained `plotly` file (3.495 MB; 1.068 MB
  with a partial bundle); `saveWidget(selfcontained = TRUE)` finds pandoc
  through `rmarkdown`; self-contained widgets in many frames repeat their
  libraries. The chat's workspaces (2026-11-26): no R in the cloud
  workspace or in the shell of the desktop app (pandoc 3.1.3 and 2.9.2.1
  only); `apt` gives R 4.3.3, `htmlwidgets` 1.6.4, `htmltools` 0.5.7,
  `plotly` 4.10.4, `sf` 1.0-15, `ggplot2` 3.4.4, `rmarkdown` 2.25,
  `systemfonts` 1.0.5 and `gdtools` 0.3.5; `leaflet`,
  `leaflet.providers` and `ggiraph` are not in `apt`; CRAN is blocked;
  GitHub is open.
- **Not checked:** that Quarto 1.10.18 copies `site/widgets/*.html` with
  `resources:` and does not render them as pages (the QA of task 19.4
  compares the MD5); the vertex counts of the outlines and the paths (the
  optional console count of task 19.2 was not sent); the versions of
  `leaflet`, `htmlwidgets` and `rmarkdown` on the project machine.
- **`naming-conventions.md`:** `scripts/12_build_maps.R`,
  `R/00_functions_map.R`, `site/widgets/` and `tbl_21_map_qa.csv`
  (reserved); `tbl_22` and `fig_09` are the next free numbers.
- **`references.md`:** a new section "Maps and chart (task 19.2)".
- **`project-plan.md`:** task 19.2 ticked; the progress row. **`handoff.md`:**
  the Week-19 state; a dated note on the gotcha "The chat's tests use
  other versions"; a text fix (the tick of task 18.8 is its own commit,
  `ac2f48a`).
- **AI-word check:** the new text of task 19.2 (this entry, the notes, the handoff lines and
  the new section of `references.md`) has no hit of the fallback pattern
  of 59 common AI words and phrases (as in task 19.1).
- **Next:** task 19.3 — STEP 19.1 of `scripts/12` (the interactive `fig_01`
  and `fig_02`), the changes of STEP 18.1 that it needs (ck1), the frames
  of the Growth page (fr1), `site/_variables.yml` (vy1) and the captions
  as page text; the chat's test first (ts1).

### 2026-11-26 — Week 19, task 19.1: Decision 29 recorded (no map file, no code)

- **Decision 29** (the published layers) is recorded before any map file,
  any map script and any change of the site checks. It closes the pending
  item "Published layers". No rule of an analysis changed; no run.
- **Entry state:** Week 18 committed and pushed; the docs commit of task
  18.8 is `3bac6f1` (2026-11-21). One edit was not committed: the tick of
  task 18.8 in `project-plan.md` (by the author).
- **The author's first answer (2026-11-26):** "A1, B1, P4, N1, S3, Sf1,
  G2, C2, Q2, H3, T2, Z2, D1, K1, R11-R13 confirmed, seen eight figures and
  the live site, no layer was seen".
  - Not the chat's recommendation: B1 (the chat: B2), P4 (P2), H3 (H1).
  - Before the Decision was written, the chat raised a conflict (the gotcha
    "a chosen option can conflict with the reasons of another"): with P4
    the map files hold the 1 km vertices of the Stage-2 paths, so a reader
    with a road layer can find a crossing to about 1 km, against the reason
    of the 10 km position of Decision 20 p1 (false precision). The options:
    P4a (P4, with the amendment of policy §3), P4b (P4, with no road on the
    basemap of the three maps) and P2. The chat recommended P2, and of the
    two forms of P4, P4b. Two readings for P4: R12 does not apply; R13 is
    read for the 1 km lines.
  - **The author's second answer:** "P4a; R12 and R13 as read".
- **Error of the chat** (the fork text of task 19.1; found by the chat
  before the Decision was written): the options P3 and P4 said that each
  needs "an amendment of D20 point 7 and policy §3". Exact: Decision 20
  point 7 and the policy leave a path layer that a reader can zoom to "its
  own rule first", and the pending item named a zoom limit as one option,
  so the text of Decision 20 does not change. The policy §3 and a line of
  `handoff.md` change (Decision 29 point 3).
- **Facts given with the forks:** Leaflet takes longitude and latitude; a
  widget writes its data as JSON in the page, with up to 16 significant
  digits; `addRasterImage()` writes a PNG of colours; Douglas–Peucker keeps
  a subset of the original points; in the code, the geometry of the paths,
  the 0.2° cells, the node marks and the 10 km cell of a pinch point (the
  cell of the mean position of the crossings of its site); the reason of
  the 10 km position of Decision 20 p1. The sources are in the new section
  of `references.md`.
- **Dated notes:** Decision 20 point 7, Decision 25 point 4, Decision 26
  point 7 and Decision 27 point 10 (the rule is Decision 29); "Decisions
  pending" (the item is closed; no item is open).
- **`docs/sensitive-data-policy.md` §3:** the amendment of Decision 29
  point 3.
- **`references.md`:** a new section "Published layers (Decision 29)".
- **`project-plan.md`:** task 19.1 ticked; a dated note on the Week-19
  pitfall "The checks of STEP 18.2"; the progress rows of Weeks 18 and
  19–22.
- **`handoff.md`:** the Week-19 state; row 29 of "Fixed Decisions"; the
  dated notes of Decision 29 point 3; the pending item closed; the stale
  "Next" lines of task 18.8 (the commit is `3bac6f1`).
- **AI-word check:** the new text of task 19.1 (Decision 29, this entry, the dated notes, the
  handoff lines and the new section of `references.md`) has no hit of a
  fallback pattern of 59 common AI words and phrases. The humanizeai.io
  list page was not found by a search on 2026-11-26; the project terms
  "robust" and "landscape" are not in the pattern.
- **Next:** task 19.2 — the process choices of the maps and the chart,
  before any code.

### 2026-11-21 — Week 18 complete: task 18.7 (docs close; the Week-19 plan)

- **Docs only.** No rule, value, data layer, table or script changed; no
  run.
- **The author's answer (2026-11-21): "W19a".** The chat had given two
  options, with W19a recommended:
  - **W19a:** Stage 4 moves by one week (Weeks 18–22). Week 19 —
    Decision 29 (the pending item "Published layers"), the tool of the
    interactive maps and the chart, the interactive `fig_01` and `fig_02`,
    the QA of the map files; Week 20 — the interactive maps that Decision
    29 allows (`fig_03`–`fig_08`) and the layout item; Week 21 — the
    author's text, the captions, the alt text, the reference check; Week
    22 — publish and docs close.
  - **W19b** (not chosen): Weeks 19–21 as planned, Week 19 with Decision
    29 and all eight interactive figures (an estimate of 8–12 h).
- **The commits of tasks 18.5–18.6** (by the author, before this task):
  `90ac814` (`analysis:` `R/00_config.R`, `R/00_functions_site.R`,
  `scripts/11_build_site.R`, `tbl_20_site_qa.csv`) and `c908447` (`site:`
  the pages, `site/figures/`, `site/tables/`, `publish.yml`); pushed. The
  Action "Publish story site" ran green (Quarto 1.10.18) and deployed the
  skeleton. The author: "It deployed and render looks good".
- **Week 18 against the proposal (a record, not text for the site):**
  deliverable 1 (the Quarto story site) — the site structure, the skeleton
  pages, the build script, its QA and the deploy exist; the interactive
  figures (Weeks 19–20), the narrative (Week 21) and the final deploy
  (Week 22) follow. No analysis result changed in Week 18; the four open
  items are closed (task 18.2).
- **§5.6** (new): the story site. **"Limitations":** seven Week-18 items at
  the end. **"Decisions pending":** a dated note on "Published layers"
  (Week 19, Decision 29).
- **`proposal.md`:** no change (Decision 28 fixes the form of deliverable
  1; the move of Stage 4 is a change of the schedule, not a deviation).
- **`README.md`:** the status (Week 18 first; Week 17 in one line), the
  story site (live; the skeleton), the stack (Quarto 1.10.18 pinned; the
  site build and its QA with `xml2`), the repository structure
  (`site/figures/`, `site/tables/`).
- **`naming-conventions.md`:** the site files, `tbl_20` (`site_qa`), the
  next free numbers (`tbl_21`, `fig_09`), the commit prefix `site:`.
- **`data-dictionary.md`:** `tbl_20_site_qa.csv` and the site files.
- **`references.md`:** the `quarto-actions/setup` page (the version pin).
- **`project-plan.md`:** task 18.7 ticked (task 18.8 is the docs commit);
  the Stage-4 table for Weeks 18–22 (W19a); the Week-19 task breakdown (a
  plan, not a Decision); the milestones; the progress rows.
- **`handoff.md`:** written for Week 19 (the current state, the Week-19
  entry point, the files, the open items, the pending Decision, row 28 of
  "Fixed Decisions", the weekly log of Week 18, the gotchas, the commit
  prefix `site:`).
- **Next:** the docs commit (task 18.8, by the author); then Week 19, task
  19.1 — Decision 29 (the pending item "Published layers").

### 2026-11-21 — Week 18, task 18.6 complete: STEP 18.2, the QA of the site passes

- **The author's edit of `publish.yml`** (by hand; the chat's tools cannot
  write `.github/workflows/`): the setup step pins Quarto 1.10.18; the
  comment about `site/_freeze/` is corrected; the render step is named
  "Render site". The trigger does not change (Decision 28 d1).
- **Run on the project machine (2026-11-21; the record), the last run of
  the rounds:** STEP 18.1 changed no file (0 written or copied; the list
  of all tables holds 75 files). STEP 18.2: the hand-made case 9 of 9; then
  `tbl_20_site_qa.csv` (45 rows): **45 of 45 pass** (23 hand-made checks of
  STEPs 18.1 and 18.2, and 22 checks of the site):
  - a: 7 of 7 pages; no other page.
  - b: 8 of 8 images found; each page shows its figures (7 of 7 pages);
    the MD5 of each figure in `_site/figures/` and in `site/figures/` is
    the MD5 of its source (8 of 8 each).
  - c: an alt text and a caption for 8 of 8 images.
  - d: the six tables on a page (rows, columns): `tbl_01` 58, 10;
    `tbl_02` 23, 10; `tbl_03` 56, 12; `tbl_17` 58, 8; `tbl_15` 58, 6 with
    the 7 marks `<3` in their rows; `tbl_19_sdmres_compare_summary` 2, 9.
  - e: 76 of 76 links to the repository name a file of the repository.
  - f: `_site/` holds no other file. g: 29 files read in `site/`, no
    banned file. h: no position column, no decimal degree. i: no widget.
    j: 75 tables listed, 75 on disk. k: the pin 1.10.18 in `publish.yml`.
- **Next:** task 18.7 (the docs close and the Week-19 plan), then task
  18.8 (the commits).

### 2026-11-21 — Week 18, task 18.6: process choices and the code of STEP 18.2 (the run is open)

- **The author's answer (2026-11-21): "as recommended"** — q1, x1, c1, v1
  of task 18.6:
  - **q1:** the QA table `outputs/tables/tbl_20_site_qa.csv` (slug
    `site_qa`; columns `group`, `check`, `value`, `pass`, as the earlier
    QA tables). The first time, the new table is not yet on the list of
    the Data page: one more round (the script, the render, the script).
  - **x1:** `xml2` (1.6.0, in `renv.lock`) reads the rendered HTML.
  - **c1:** the checks a–j as given (the pages; the images and the MD5
    of the figures; the alt text and the caption; each table on a page
    against its CSV file, the marks `<3` in their rows; the links to the
    repository; only the expected files in `_site/`; no banned file in
    `site/`; no position; no widget; the list of all tables). The chat
    added check **k** for v1 (the pin in `publish.yml`).
  - **v1:** `publish.yml` pins Quarto 1.10.18 (Decision 28 point 7, the
    dated note).
- **Code (not committed):** a block `SITE_QA_*` and `SITE_OUT_DIR`,
  `SITE_QUARTO_VERSION`, `SITE_PUBLISH_YML` in `R/00_config.R`; the
  `site_qa_*` functions (a second path; they call no `site_*` function of
  STEP 18.1) and the hand-made case of STEP 18.2 (9 checks) in
  `R/00_functions_site.R`; STEP 18.2 in `scripts/11_build_site.R`. Two
  changes to STEP 18.1: `site_links_all()` sorts in byte order
  (`method = "radix"`), because `sort()` depends on the locale and the list
  was written again when the locale changed; the value of check e names a
  link that is not found.
- **`publish.yml`:** the chat's tools cannot write `.github/workflows/`
  (a protected folder). The author makes the edit by hand (the full file in
  the chat's reply).
- **The chat's test** (R 4.3.3 in a UTF-8 locale, Quarto 1.6.40, a copy of
  the committed outputs): the hand-made case of STEP 18.2 failed first for
  two reasons of the test, not of the rule — the negative example "0.123
  N-S" holds "0.123 N" (a real match), and a made-up page with no charset
  was read as Latin-1 (`site_qa_page()` now reads UTF-8, as Quarto
  writes). A raw degree sign in the code was changed to an escape. Then: the
  rounds as the NOTE of the script says; QA 45 of 45; a repeated run wrote
  the same `tbl_20_site_qa.csv`. Two faults added by hand (a stray file in
  `_site/`, a mark `<3` changed to 2 on the Habitat page) gave 2 failed
  checks (f and d); after the restore, 45 of 45.
- **Next:** the author edits `publish.yml`, then runs the script, the
  render and the script, and sends the console text.

### 2026-11-21 — Week 18, task 18.5 complete: STEP 18.1 and the skeleton pages

- **Code (not committed; `site/` waits for the QA of task 18.6, Decision
  28 d1):**
  - `R/00_config.R`: the block `SITE_*` (Decision 28; the process choices
    of task 18.4), before the block "Convenience". No other line changed.
  - `R/00_functions_site.R` (new; f1): the site functions and the
    hand-made case of STEP 18.1 (14 checks; h1).
  - `scripts/11_build_site.R` (new; s1): STEP 18.1. It writes a file only
    if its content changes, so a second run changes no time stamp.
  - The pages: `_quarto.yml` (the page "Check" in the navbar after
    Habitat; p1); `index.qmd` (the placeholder box); `growth.qmd`,
    `connectivity.qmd`, `suitability.qmd`, `check.qmd` (new) with their
    figures, tables and link lists; `methods.qmd` (rows 1–27 of the table
    "Fixed Decisions" of `handoff.md`, word for word, and a new row 28);
    `data.qmd` (the data sources, the list of all tables, a placeholder for
    the references).
  - Layout in the code (the chat's, inside the process choices; drafts):
    the heading of each figure and table is its file name; the stand-in
    label is the figure caption; a table on a page scrolls sideways in a
    narrow window (a div of the class `table-responsive`); the headings of
    `tbl_03_notes.md` go down 2 levels.
- **The chat's test before delivery** (R 4.3.3, Quarto 1.6.40, a copy of
  the committed outputs and of the pages; no file under `data/`):
  - The first run stopped at a guard: `paste0()` makes `"_.md"` of an empty
    vector, so a page with no include file seemed to need one. Fixed in
    `inc_name()`.
  - A second run wrote the three link lists again: `identical()` on a text
    with a non-ASCII character (the dash of the lists) and the same text
    read from the file is `FALSE` in R. `site_write_if_changed()` now
    compares the bytes; the hand-made case now tests a non-ASCII text (it
    fails with the old code). Then a second run changed no file.
- **Run on the project machine (2026-11-21; the record):**
  - STEP 18.1: the hand-made case 14 of 14; `SITE_*` 11 of 11; the guards
    8 of 8; Decision 22 point 9 (`tbl_15_occ_by_reserve`) 3 of 3, 7 marks
    `<3` kept.
  - The tables on a page (rows; columns shown of all): `tbl_01` 58, 10 of
    13; `tbl_02` 23, 10 of 16; `tbl_03` 56, 12 of 27; `tbl_17` 58, 8 of 9;
    `tbl_15` 58, 6 of 11; `tbl_19_sdmres_compare_summary` 2, 9 of 17. The
    link tables: 200, 92, 212, 194 and 3,080 rows. The notes: 32 lines. The
    list of all committed tables: 74 files. 8 figures copied. The scan: 4
    of 4. 17 files written or copied. The same as the chat's test.
  - The render: the author first typed `quarto render site` in the R
    console (an R error; nothing rendered); then in the Terminal: Quarto
    1.10.18, 7 pages, "Output created: _site\index.html".
  - **The author's look at the pages:** Growth has the static maps and
    the tables; Connectivity has the map, the table and the notes; Habitat
    has the maps, the table, the effort map and its table; Check has the
    maps and the table; Methods has the table of the Decisions; Data &
    References has the sources, the committed tables and the placeholder
    of the references.
- **Seen in the author's screenshot of the Story page:** in a wide window
  the text column starts near the middle, with an empty area at the left
  (`page-layout: full` with `toc: true`). Not changed; a layout item for
  Weeks 19–20.
- **Next:** task 18.6 — the process choices of STEP 18.2 (the QA of
  `site/_site/`), then the QA.

### 2026-11-21 — Week 18, task 18.4: process choices of the site (no code, no run)

- **The author's answer (2026-11-21):** "s1, f1, n1, p1, l1, w2, d1, t1,
  m1, r1, h1". Each is the chat's recommendation. *(Codes of task 18.4;
  other tasks use the same letters.)*
  - **s1:** one script, `scripts/11_build_site.R`. STEP 18.1 (task 18.5):
    the copies, the table files and the check before each write. STEP
    18.2 (task 18.6): the QA of the rendered `site/_site/`; it runs only
    if `_site/index.html` is newer than each file of the site, otherwise it
    gives a message and stops.
  - **f1:** the functions in `R/00_functions_site.R`.
  - **n1:** the figures in `site/figures/` (the same file names); the
    table files in `site/tables/`, each with an underscore prefix
    (`_tbl_01_reserve_growth.md`, `_tbl_03_notes.md`); `site/media/images/`
    stays for photos.
  - **p1:** the page of the check is `site/check.qmd`; the title "A check
    from the suitability" (a draft; the heading of §5.3); the navbar text
    "Check" (a draft), after Habitat.
  - **l1:** the lists in a block `SITE_*` of `R/00_config.R` (the figures
    and their pages; the tables on a page; the link tables; the URL of the
    repository); a guard checks the 60-row rule against the lists.
  - **w2:** for each table on a page, a list of the columns shown (a draft
    of the chat, for the author's edit), and a link to the full CSV file.
  - **d1:** a whole number stays as it is; another number has 3
    significant digits; `NA` stays "NA" and `<3` stays `<3`; the column
    names are the names of the CSV file; the writer adds no total row.
  - **t1:** the chat writes the table of the Decisions (Methods) and the
    data sources (Data & References) in the pages, as marked drafts; the
    script writes the list of links to all committed tables
    (`site/tables/_links_tables.md`). *(Correction: the chat's text of the
    choice said 73 files; `outputs/tables/` holds 74 files, not counted
    `.gitkeep`.)*
  - **m1:** each place for the author's text is a callout box
    "Placeholder — the author's text (Week 20)"; each stand-in figure has
    the label "Static stand-in; interactive map (chart) in Week 19" and a
    draft alt text (f2).
  - **r1:** the render command is `quarto render site` in the RStudio
    Terminal, the command of the Action.
  - **h1:** the hand-made case of the site functions runs first, on
    made-up files; a failure stops the script. The QA of STEP 18.2 also
    compares each copy in `site/` with its source.
- **Next:** task 18.5 — the `SITE_*` block, the function file, the script
  and the seven pages; the author runs the script and the render.

### 2026-11-21 — Week 18, task 18.3: Decision 28 recorded (no page, no code)

- **Decision 28** (the form of the story site) is recorded before any
  page, any copy into `site/` and any site script. No rule of an analysis
  changed; no run.
- **The author's first answer (2026-11-21):** "a3, t1, m1, b3 (The story
  map will not have static maps as much as possible, need to be dynamic.
  Keep this into consideration. The pngs are what will be stored in the
  repository), n2, c1, d1, e1, f2".
  - The note with b3 changes b3 as raised (a change of four scripts in
    Week 20). Before the Decision was written, the chat gave its reading
    of the note (R7) and two sub-forks: P (the text drawn in the PNG
    files) and S (what the skeleton shows in place of a map), and three
    readings of other choices: R8 (c1 and the maps), R9 (e1 in Week 18
    and Week 19) and R10 (d1 makes the skeleton public at the first push).
  - **The author's second answer:** "Regarding fig_01, let's make this
    dynamic too (it'll be useful especially with hovering and displaying
    values).. Confirm your readings otherwise. P1, S1". The chat's
    reading: R7–R10 confirmed; `fig_01` is added to R7 as an interactive
    chart.
  - Not the chat's recommendation: a3 (the chat: a1) and d1 (the chat:
    d2).
- **Facts given with the forks** (the sources are in the new section of
  `references.md`): Quarto copies the files that a page references into
  the output folder, and its documentation does not say this for a file
  outside the project; a user report says a `../` path outside a Quarto
  project does not work; with R code in a page, `_freeze/` must be
  committed for an Action with no R; `_variables.yml` and the `var` and
  `include` shortcodes; the live site holds the placeholders of 2026-09-07;
  the eight figures are about 1.0 MB in total; `knitr`, `rmarkdown`,
  `quarto`, `leaflet` and `htmlwidgets` are in the project library but not
  in `renv.lock`.
- **"Decisions pending":** a dated note on "Published layers" (Decision 28
  R7: the geometry in a map file, not only a zoom limit).
- **`references.md`:** a new section "Story site (Decision 28) and the
  open items of Week 18" (the Quarto pages, the forum thread, the `readr`
  NEWS of task 18.1 (b)).
- **`project-plan.md`:** task 18.3 ticked. **`handoff.md`:** the Week-18
  state.
- **Next:** task 18.4 — the process choices of the site, before any code.

### 2026-11-21 — Week 18, task 18.2 complete: the four open items closed

- **No rule, value, data layer, table or figure changed.** One line of
  code changed (`scripts/03`). No run of a project script.
- **(b) — b1 of task 18.1.** `scripts/03_prepare_census.R` STEP 1 now
  reads the census text as `read_csv(I(paste(data_lines, collapse =
  "\n")), ...)` (line 107), with a dated comment. **The author's console
  check (2026-11-21, a new R session; it wrote nothing):**
  - `readr` 2.2.0. The load gave the warning "package 'readr' was built
    under R version 4.5.3" (the project R is 4.5.2); no action.
  - `scripts/03` parses; the call with `I()` is in it, and the call
    without `I()` is not.
  - The table with `I()` and the table without it: 155 rows and 16
    columns each; the same column names and classes; identical values
    (`identical()` after the `spec` and `problems` attributes were
    removed); 0 read problems each.
  - Warnings: 1 without `I()` (the deprecation warning of `readr` 2.2.0),
    0 with `I()`.
  - Thus the edit does not change the table that STEP 1 reads. The
    outputs of `scripts/03`–`05` on disk stay the record; they are not
    written again.
- **(a) — a1 of task 18.1.** Closed by the chat's read-only check (the
  entry of task 18.1). `R/00_functions_lcp.R` does not change.
- **(c) — c3 of task 18.1.** Closed: the "Sources" line of `fig_07` and
  `fig_08` names the three inputs of the Stage-2 surface. The text of the
  "Sources" lines of `fig_04`–`fig_08` is a part of Decision 28 (b). The
  Week-17 item "The figure text is a draft" of the Limitations says so
  now.
- **(d) — d1 of task 18.1.** Closed as a limitation. The Limitations item
  "Reserve polygons overlap" has the facts of task 18.1 now.
- **`handoff.md`:** the four open items are marked closed; the Week-18
  state and the entry point are brought up to date. Two text fixes (found
  in the read of the repository at the start of Week 18): task 17.8 was
  given as open (it is done: `0ee2243`); the gotcha "renv records only the
  packages that a script loads" named `sfdep` as the package that is in
  the `scripts/00a` list and not in `renv.lock` (S1 of task 16.6 removed
  it; the packages now are `leaflet` and `htmlwidgets`).
- **`project-plan.md`:** task 18.2 ticked; the progress rows of Weeks 17
  and 18.
- **Next:** the split point (the commit of tasks 18.1–18.2, by the
  author); then task 18.3 — Decision 28 (the form of the story site),
  before any page.

### 2026-11-21 — Week 18, task 18.1: the open items (the author's choices; no run)

- **No rule changed.** No Decision; no run of a project script.
- **The author's answer (2026-11-21): "a1, b1, c3, d1".** Each is the
  chat's recommendation. *(These are fork codes of task 18.1; other tasks
  use the same letters. Write "a1 of task 18.1".)*
- **(a) The near-ties of Decision 18 in the Week-10 comparisons — a1.**
  The item is closed. No code change. The record is the chat's read-only
  check of 2026-11-21:
  - **Method:** Python 3 (`pandas` 2.3.3) in the shell of the desktop app
    on the project machine; read-only; committed tables only. It is not an
    R run of the project. The costs are rounded to 12 significant digits
    first (as NT1 of task 17.6); then the ranks of Decision 18 point 4,
    the flags, the ρ and the labels are calculated again.
  - **`tbl_12_lcp_variant_comparison.csv`** (97 pairs × 3 variants; the
    CSV keeps 15 significant digits): no two costs are equal at 12
    significant digits, in `cost_base` or in `cost_variant`, for any
    variant. The smallest relative gap between two costs is 2.9e-5. The
    stored ranks are the ranks of the CSV values (largest difference
    3.3e-16).
  - **With the rounding:** no rank, no flag (`material_rank`,
    `material_pair`) and no label changes. The largest change of a ρ is
    4.4e-16. `noghm`, `road15` and `road50` stay "robust"
    (`tbl_12_lcp_variant_summary.csv`). The largest |rank change| is 0.135
    (`noghm`), 0.115 below the limit of 0.25.
  - **The other committed tables with a Spearman ρ on values that are not
    rounded** (the gotcha "An inference is not a check"):
    `tbl_13_network_metrics.csv` (`betweenness_norm` of the four surfaces
    and of the second run without the cross-group links; one row for each
    node) has no near-tie. The ρ of `tbl_13_network_variant_comparison.csv`,
    calculated again from the metrics table with the equal values as
    ties, differs from the table by 1e-15 or less; the labels stay.
    `tbl_17_reserve_suitability.csv` (`cloglog_mean`, `density_2022`) has
    no near-tie.
  - **Not checked:** the ρ of the two sensitivity runs of Week 14
    (`sdm_compare()`; Decision 24 point 10). Their predictions are not in
    a committed table.
  - `lcp_compare_variant()` and `lcp_compare_summary()` do not change (a3
    was not chosen). They rank the values with no rounding, so a later run
    with other costs can meet a near-tie.
- **(b) The `I()` fix of `scripts/03` — b1.** An edit of one line; the
  author checks it in the R console (the table with and without `I()`);
  no run of `scripts/03`–`05`. The edit and the check are task 18.2.
  - `renv.lock` holds `readr` 2.2.0. It gives a deprecation warning, not
    an error, for literal data without `I()` (the `readr` NEWS of 2.2.0).
  - A run of `scripts/03` writes `stats_reserve_census_7755.gpkg` again
    without the four growth columns. Then `scripts/04` (it stops if the
    columns are on the layer) and `scripts/05` must run again. This is why
    b2 is large.
  - The call is at line 103 (lines 103–104), not at line 101 as
    `handoff.md` and the archive entry of 2026-09-27 say. The other
    `read_*()` calls of `scripts/` and `R/` take a file path or a
    connection, not literal data.
- **(c) The "Sources" line of `fig_07` and `fig_08` — c3.** The check
  passes. The item is closed with no change now.
  - The line (`scripts/10` STEP 17.3) names GBIF (the two DOIs),
    iNaturalist, ESA WorldCover 2021, gHM 2022, AWS Terrain Tiles and
    OpenStreetMap. The Stage-2 baseline surface uses WorldCover, gHM and
    the OpenStreetMap roads (Decisions 14–16): the line names all three.
    Terrain is a model input (`elev_mean`).
  - The line does not name the sources of the outlines. The NTCA (the
    reserve outlines) and Natural Earth (the state lines) are in the
    "outlines" sentence of the caption. `fig_04`–`fig_06` (`scripts/09`
    STEP 16.2) have the same form. The "Sources" line of `fig_03` names
    "reserve boundaries NTCA". `data-sources.md` gives the NTCA licence as
    "attribution required".
  - The text of the "Sources" lines of `fig_04`–`fig_08` goes to Decision
    28 (b) (the captions in the PNG files or as page text). Then one edit
    and one set of runs follow that Decision.
- **(d) The six overlaps of the reserve polygons — d1.** No fix. The
  reserve layer does not change. The item is closed as a limitation.
  Facts (from `tbl_12_reserve_pairs.csv`, `tbl_13_network_metrics.csv` and
  `tbl_17_reserve_suitability.csv`):
  - All six overlap pairs are contiguous pairs of Decision 17 (gap 0, cost
    0, no path). In Decision 19 the two reserves of each pair are in one
    node: Pakke + Nameri; Manas + Buxa; Bandipur + Nagarhole + Mudumalai +
    Sathyamangalam; Periyar + Srivilliputhur-Megamalai; Parambikulam +
    Anamalai. The two reserves of each pair have the same landscape
    complex.
  - A fix needs a rule for the overlap area, and no source gives the legal
    line (the polygons are the core protected-area outlines; Decision 4).
    The re-run guard of `scripts/02` stops when a polygon area changes.
    The runs after a fix: `scripts/02`–`05`, `07` (Weeks 10–12), `08`
    (STEP 13.6), `09` (Weeks 15–16) and `10` (Week 17), with their QA.
  - The Limitations item "Reserve polygons overlap" gets these facts in
    task 18.2.
- **Next:** task 18.2 — the edit of b1 and the author's console check;
  then the docs of the four items (the Limitations, the open items of
  `handoff.md`) and the split point.

### 2026-11-15 — Week 17 complete: task 17.7 (docs close; the Week-18 plan)

- **Docs only.** No rule, value, data layer, table or script changed; no
  run.
- **The author's answer (2026-11-15): "W1 + W2".** The chat had given
  three options for Week 18, with W1 recommended: W1, the site skeleton
  in Week 18 with a Decision 28 on the site form first (Stage 4 as
  planned); W2, the open analysis items first in Week 18 and the site in
  Weeks 19–22; W3, the skeleton and the "Published layers" Decision
  together in Week 18.
  - **The chat's reading** (stated in its reply of 2026-11-15): Week 18
    holds both, in this order: the open items of W2 (a fork for each,
    then the work), a split point, then Decision 28 and the skeleton of
    W1. Stage 4 stays in Weeks 18–21, and Week 18 is larger (an estimate
    of 5–7 h). If Week 18 runs long, the skeleton continues in Week 19
    and Stage 4 moves by one week (the schedule of W2). Not chosen: W3.
  - **The open items of W2:** the near-ties of Decision 18 in the Week-10
    comparisons; the `I()` fix of `scripts/03`; the "Sources" line of
    `fig_07` and `fig_08`; the six overlaps of the reserve polygons. The
    other open items of `handoff.md` keep their place.
- **The facts given with fork W (the chat; read-only checks of the repo,
  2026-11-15):** `.github/workflows/publish.yml` renders `site/` with
  Quarto, with no R, and deploys it to the branch `gh-pages` on each push
  to `main` that changes `site/**`; `_quarto.yml` has `freeze: auto`, so a
  page with R code needs a committed `site/_freeze/` (none exists; the six
  pages are placeholders); `renv.lock` has no `knitr`, `rmarkdown`,
  `quarto`, `leaflet` or `htmlwidgets`; the figures and tables are in
  `outputs/`, outside the Quarto project `site/`.
- **§5.3:** a block "A check from the suitability" (Decision 27). **§5.4:**
  a dated note (the rank of the prediction is the input of Decision 27).
  **"Limitations":** ten Week-17 items at the end.
- **Week 17 against proposal questions 2 and 3 (a record, not text for the
  site):**
  - **Q2:** "Where are the likely movement corridors between reserves?
    Which reserves are connectivity linchpins, and which are isolated?
    Where do corridors cross major roads?"
    - A second model of the routes, from the suitability at 0.2°: point 7
      "differs" — 46 of the 94 compared pairs are material (route 29,
      cost rank 25); ρ of the path costs 0.758. The variant transform:
      "sensitive" (29 of 94; ρ 0.887).
    - The pair rule of Decision 17 (geometry) against the effective
      resistance on the suitability surface: point 8 "differs" (51 of
      106; share 0.481). For 54 of the 56 reserves, the partner of lowest
      effective resistance is a pair of Decision 17.
    - Decision 27 gives no linchpin, isolation or road result, and the
      Stage-2 answers (Decisions 17–20) do not change.
    - Two models; no movement data checks either one.
  - **Q3:** Week 17 uses the suitability as an input; it adds no answer to
    Q3.
  - The effort caveat (proposal §7) applies to each of these statements.
- **`proposal.md` §8:** a dated note on the entry "SDM-based resistance and
  a circuit-theory check" (as built; not a new deviation).
- **`README.md`:** the status, written again: Week 17 first; Weeks 14–16
  in one short line each (the full text: this file). The stack: `Matrix`
  and the circuit code of Decision 27.
- **`references.md`:** no change (no new source after task 17.4).
  **`data-dictionary.md`, `naming-conventions.md`:** no change in this task
  (task 17.6b).
- **`project-plan.md`:** Week 17 ticked (task 17.7, the milestone, the
  progress row); a new **Week 18** task breakdown with its pitfalls (a
  plan, not a Decision); the Stage-4 row of Week 18.
- **`handoff.md`:** written for Week 18 (the current state, the Week-18
  entry point, the Week-17 block of "Results by stage", the open items of
  W2 marked for Week 18, the weekly log of Week 17, two gotchas).
- **Next:** the commit of task 17.7 (task 17.8, by the author); then Week
  18, task 18.1 — the forks of the open items.

### 2026-11-15 — Week 17, task 17.6b complete: STEP 17.5 (phase 2 and its QA)

- **The author's answer (2026-11-14):** "R5, R6 confirmed; F2a, T2a,
  Q2a, new QA slug".
  - **R5** (a reading of the chat, confirmed): a phase-2 pair goes from
    the lower `unit_id` to the higher one; `decision17` and
    `pair_id_decision17` link it to its pair of Decision 17 (Decision 27
    point 6, the dated note).
  - **R6** (a reading of the chat, confirmed): the rank of point 8 uses
    NT1, then the tie rule of point 8 (point 8, the dated note).
  - **F2a:** a new function `circ_run_pairs()` runs the circuit and the
    path of each phase-2 pair, with the checks of STEP 17.2; STEP 17.2
    does not change. (Not the F2 of Decision 27 point 10.)
  - **T2a:** two tables: `tbl_19_sdmres_phase2.csv` (a row for each
    surface and pair) and `tbl_19_sdmres_phase2_summary.csv` (the long
    form of `tbl_19_sdmres_surface.csv`).
  - **Q2a with a new slug:** the QA of phase 2 in its own table,
    `tbl_19_sdmres_phase2_qa.csv`: the pairs of Decision 17 against phase
    1; the second engine of STEP 17.4 on a sample of the other pairs on
    each surface; point 8 again; the publish checks.
  - The other options of F2, T2 and Q2 are in the chat's reply of
    2026-11-14; this entry does not repeat them.
- **RS2 (the author's choice, 2026-11-15, the chat's recommendation):**
  `RUN_PHASE2 = TRUE` stays in the committed script. A new run makes all
  committed tables of Week 17 again; a failure of the QA of phase 1 still
  stops the script before phase 2. Rejected: RS1 (`FALSE` in the
  commit).
- **`R/00_config.R`:** the slugs `phase2_summary` and `phase2_qa`
  (`phase2` since n1 of task 17.2); `SDMRES_QA2_SAMPLE_N` (100; a limit of
  the QA, not a value of the analysis).
- **Code:** `R/00_functions_circuit.R` gets `circ_phase2_pairs()`,
  `circ_run_pairs()`, `circ_pair_rule()`, `circ_phase2_summary()`, the
  hand-made case `circ_self_test_175()` (9 checks) and
  `circ_qa_pair_rule()` (the ranks of point 8 by pairwise counts, for the
  QA). `scripts/10` gets STEP 17.5; the stop for `RUN_PHASE2 = TRUE` is
  removed.
- **Three changes after the author's answer, stated in the chat's reply
  before the run (no change of a result):** a progress line after each
  250 solved pairs (the count and the minutes; no id, no name; an
  argument of `circ_run_pairs()`, so STEP 17.2 does not change); the
  console prints the summary without the column `reading` (the file has
  it); three QA rows of point 8 show more values (for example the share
  again and the share of the summary).
- **The chat's test** (made-up records; R 4.3.3; `ggplot2` 3.4.4 and
  4.0.3): 62 of 62; a second made-up project with one pair of Decision
  17 from the higher `unit_id` to the lower one: 62 of 62; with
  `RUN_PHASE2 = FALSE` the console of STEPs 17.1–17.4 was that of task
  17.6. Six errors put in on purpose, one at a time; each was found (the
  check that found it in brackets):
  - the pairs of Decision 17 matched in one direction only (the
    hand-made case of STEP 17.5);
  - `lowest_of_from` from the wrong column (the lowest partner);
  - the current of all pairs in the sum of the pairs of Decision 17 (the
    phase-1 current file);
  - the share in the summary × 0.99 (the share and the count);
  - `in_lowest` with 107 pairs (the ranks);
  - the effective resistance of the other pairs × (1 + 1e-5) (the sample
    and the summary).
- **Not covered by the made-up project:** a sample of 100 from more than
  100 pairs (it had 2; the rule of the steps was tested apart) and a tie
  of the effective resistance (the hand-made case only).
- **The chat's estimate of the run time** was "less than 10 min"; STEP
  17.5 took 2.6 min.
- **The run:** Decision 27, "Result of STEP 17.5". Point 8 on `main`:
  "differs" (share 0.4811).
- **Text fix:** an open item of `handoff.md` said that an edit of the
  text of `fig_07` and `fig_08` needs a change of `scripts/09`; the
  figures are drawn in `scripts/10` (STEP 17.3).
- **Docs:** Decision 27 (the notes R5 and F2a in point 6, R6 in point 8,
  T2a in point 10; "Result of STEP 17.5"; the consequences);
  `data-dictionary.md` (the phase-2 layers and current files; the three
  tables); `naming-conventions.md`; `project-plan.md` (task 17.6b);
  `handoff.md`.
- **Next:** task 17.7 — the docs of the Week-17 close (§5.3–5.4, the
  Limitations, `proposal.md` §8, `README.md`, `references.md`, the
  handoff) and the Week-18 plan (Stage 4); then task 17.8.

### 2026-11-14 — Week 17, task 17.6 complete: STEP 17.4 (the QA of phase 1)

- **The author's choices (2026-11-14), each as the chat recommended:**
  "QS1, QE1, QP1, QO1, QT1, QF as listed".
  - **QS1:** a second path for each result of phase 1. It reads the
    files of STEPs 17.1–17.3 and calls no `circ_*` function of those
    STEPs. Rejected: QS2 (the surfaces, the comparison and the publish
    checks only).
  - **QE1:** an own conjugate-gradient solve (a Jacobi preconditioner;
    `Matrix` for the sparse product; no CHOLMOD) for each pair on each
    surface, and three identities (the reserves swapped; the energy; no net
    current at a node). Rejected: QE2 (the identities only), QE3 (a
    sample).
  - **QP1:** an own least-cost search in base R (no `igraph`). Rejected:
    QP2 (the Bellman–Ford algorithm of `igraph`).
  - **QO1:** the overlaps and the top-current shares by points every 250 m
    (a limit of 0.02). Rejected: QO2 (`lcp_route_share()` again).
  - **QT1:** the QA table of STEP 16.3 (`group`, `check`, `value`,
    `pass`): written, then a stop if a check fails.
  - **QF:** the publish checks as listed.
- **The chat's readings (stated in its reply, before the run):** the links
  and the cells of the reserves are in no file, so the QA compares them
  with the objects of STEP 17.1 in memory; two more checks than QF listed
  — no layer of Decision 27 under `outputs/` (point 10) and check (b) of
  STEP 16.3 on the QA table.
- **`R/00_config.R`:** `SDMRES_QA_TOL_REL` (= `SDMRES_CHECK_TOL_REL`,
  1e-6), `SDMRES_QA_PCG_TOL` (1e-12), `SDMRES_QA_PCG_MAXIT` (50,000),
  `SDMRES_QA_POINT_STEP_M` (250) and `SDMRES_QA_SHARE_TOL` (0.02): limits
  of the QA, not values of the analysis. `SDMRES_RANK_SIGNIF` (12; NT1).
- **Code:** `R/00_functions_circuit.R` gets the `circ_qa_*` functions and
  their hand-made case (`circ_qa_self_test()`, 21 checks); `scripts/10`
  gets STEP 17.4 and sources `R/00_functions_occ.R` (for
  `occ_assert_counts_only()`).
- **The chat's test** (made-up records; R 4.3.3; `ggplot2` 3.4.4 and
  4.0.3): 191 of 191, then 196 of 196 with NT1. Five errors put in on
  purpose between STEP 17.3 and STEP 17.4, one at a time: a changed
  resistance (the groups surface, circuit and current failed), a removed
  link (graph), a current changed by 1 % (current), a path cost changed
  by 0.1 % (paths, comparison), a changed material flag (comparison). On a
  made-up grid of 6,960 cells one pair took 0.25–0.28 s.
- **The first run (2026-11-14):** 4 of 191 checks failed (the comparison:
  the ranks and the summary on each surface). The chat raised a cause and
  a diagnostic; the author ran the diagnostic (counts only): on `main`, 2
  ties of the SDM costs in memory and 3 in the CSV (smallest relative gap
  1.34e-16); on `negexp8`, the same for its reference cost; the ranks of
  2 pairs on each surface differed by 0.00538; no material flag; the
  GeoPackage costs = the costs in memory, bit for bit.
- **NT1 (the author's choice, 2026-11-14, the chat's recommendation):**
  the ranks and the Spearman ρ of point 7 use the values rounded to 12
  significant digits (`SDMRES_RANK_SIGNIF`), in `circ_compare_paths()`,
  `circ_compare_summary()` and the QA; a new hand-made check in each of
  STEPs 17.3 and 17.4; a QA check that each tie of the rounding joins
  values that differ by less than 1e-13; an information row with the
  ties. Rejected: NT2 (keep the analysis; the QA reads the GeoPackage
  values). STEP 17.3 ran again (Decision 27, the dated note under "Result
  of STEP 17.3").
- **Error of the chat:** `circ_compare_paths()` followed
  `lcp_compare_variant()` (CC1) and ranked two costs that are equal in
  exact arithmetic as two values; the rule says ties at the average rank.
  The made-up project had no such pair. The chat's forecast of the ties
  made by the rounding was "main 0, 1, 0; negexp8 1, 0, 0"; the run gave
  "1, 1, 0" for `negexp8` (its cost has a gap of 3.17e-16 that the CSV kept
  as two values). The chat's first estimate of the change of ρ ("the
  fourth decimal") was too large.
- **Open item (not done):** `lcp_compare_variant()` of Decision 18 ranks
  in the same way, so the Stage-2 comparisons of Week 10 can have the same
  effect. No new run of Week 10 is proposed now (the handoff).
- **The run** (2026-11-14): Decision 27, "Result of STEP 17.4".
- **Docs:** Decision 27 (the NT1 note in point 7, the note under "Result
  of STEP 17.3", "Result of STEP 17.4", the consequences);
  `data-dictionary.md` (`tbl_19_sdmres_qa.csv`; the rank and ρ columns);
  `naming-conventions.md`; `project-plan.md` (task 17.6); `handoff.md`.
- **Next:** task 17.6b — STEP 17.5, phase 2 (Decision 27 points 6 and 8;
  `RUN_PHASE2`). Its process choices come first; the ranks of point 8 use
  NT1 too.

### 2026-11-14 — Week 17, task 17.5 complete: STEP 17.3 (the comparison of point 7 and the figures)

- **The author's choices (2026-11-14), each as the chat recommended:**
  "Tb1, CC1, FC1, PL1, L7a, L8a, FR1, SZ1, R3, R4" ("Tb1" read as TB1).
  - **TB1:** two tables — `tbl_19_sdmres_compare.csv` (a row for each
    surface and Stage-2 path) and a sixth slug, `sdmres_compare_summary`
    (a row for each surface), as `tbl_12_lcp_variant_comparison.csv` and
    `tbl_12_lcp_variant_summary.csv` (Decision 18). It changes n1 of task
    17.2. Rejected: TB2 (the per-pair file only; the labels in the console
    and the docs only).
  - **CC1:** new functions `circ_compare_paths()` and
    `circ_compare_summary()` in `R/00_functions_circuit.R`. They call
    `lcp_route_share()`; a hand-made test checks that they give the values
    of `lcp_compare_variant()` (one yardstick). Rejected: CC2 (an adapter
    that sets `contiguous` = TRUE for the 3 pairs contiguous at 0.2°).
  - **FC1:** the classes of `fig_07` by `sdm_rank_class()` over all 6,969
    model cells. The top class is the set of the top 1,394 cells of point
    7; the cells with no current are in the lowest class. Rejected: FC2 (a
    separate class "no current").
  - **PL1:** `fig_07` in inferno (begin 0.10, end 0.92). The chat's
    colour-vision simulation (Machado et al. 2009, severity 1; CIE76) of
    the five colours and the state fill: smallest difference 15.9
    (tritanopia); viridis as `fig_04`, 14.6; the colours of `fig_06`, 15.2
    (task 16.4). Rejected: cividis (12.9), magma (9.7), viridis (the
    colours of `fig_04`).
  - **L7a:** the Stage-2 paths on `fig_07` in cyan (#00B4D8, width 0.45) on
    an ink casing (0.9); CIE76 37.0 or more to each class. Rejected: cyan
    alone (luminance contrast 1.09 to the orange class), white (the state
    lines are white), ink (9.6 to the dark class in tritanopia).
  - **L8a:** `fig_08`: the `main` paths solid purple (#762A83, 0.7, drawn
    first); the Stage-2 paths dashed in the link grey of `fig_03`
    (#7F7E7B, 0.4, drawn last); smallest CIE76 difference 35.8. Rejected:
    the blue of `fig_06` (its "cold" class), ink (the reserve outlines and
    the hatch).
  - **FR1:** the frame in `R/00_functions_fig.R` (`fig_frame_paths()`,
    `fig_save_png()`, `fig_mix()`), with the drawing rules of `fig_frame()`
    of `scripts/09`; `scripts/09` is not changed. Rejected: FR2 (move
    `fig_frame()`; `scripts/09` would need a new run), FR3 (a copy in
    `scripts/10`).
  - **SZ1:** the size, the resolution and the key of `fig_04`–`fig_06`.
  - **R3** (D2, the text of point 10) and **R4** (point 7): the dated
    notes in Decision 27. **D1** (the text of point 9): a text fix; no
    change to the code.
- **`R/00_config.R`:** the sixth slug; `SDMRES_FIG07_PALETTE`,
  `SDMRES_FIG07_PATH_COL`, `SDMRES_FIG07_PATH_LWD`, `SDMRES_FIG08_COLOURS`,
  `SDMRES_FIG08_LWD`, `SDMRES_FIG08_LTY` and `SDMRES_FIG08_STAGE2_MIX`
  (start values). `circ_check_config_173()` checks them.
- **Code:** `R/00_functions_circuit.R` (`circ_check_config_173()`,
  `circ_line_share_in()`, `circ_compare_paths()`,
  `circ_partial_spearman()`, `circ_compare_summary()`,
  `circ_self_test_173()`); `R/00_functions_fig.R` (the frame and
  `fig_self_test_paths()`); `scripts/10` gets STEP 17.3 and sources
  `R/00_functions_fig.R`. The Stage-2 layer is read with the fields of the
  comparison only (`FIELDS_S2`); its 1 km exit and entry cells are not
  kept.
- **The chat's test** (made-up records; R 4.3.3; `ggplot2` 3.4.4, then
  4.0.3): a made-up project of 6 reserves and 9 pairs (8 Stage-2 paths: 6
  compared, 1 contiguous at 0.2°, 1 with no path); all checks pass; a
  negative cost in the Stage-2 layer stops the script; the console text
  of STEPs 17.1–17.2 is the same as with the committed script.
- **Error of the chat (found by the author's first run):** the frame test
  compared a layer position with `identical(which(...), 8L)`. From
  `ggplot2` 4.0 the layers of a plot have names, so `which()` gives a
  named number, and the test failed (5 of 6). The figure code was correct.
  Fixed with `unname()`. The chat then installed `ggplot2` 4.0.3 (with
  `gtable` 0.3.6, `S7` 0.2.0 and `scales` 1.4.0) from the GitHub sources
  into a test library, saw the same failure, and saw the fix pass. The
  first run stopped before the comparison and wrote no file.
- **The run** (2026-11-14): Decision 27, "Result of STEP 17.3".
- **LS1 (the author's choice, 2026-11-14, after the run; the chat's
  recommendation):** a dated line in the Limitations of Decision 27 — the
  share of a Stage-2 path in the top cells by the current is partly a
  result of the method. Rejected: LS2 (no line). It came after the docs
  commit of task 17.5 (`d7cc9b2`), so it has its own commit.
- **Docs:** Decision 27 (the text fixes D1 and D2, the note R4, TB1, the
  result, the consequences); `data-dictionary.md` (the two tables and the
  two figures); `naming-conventions.md` (`tbl_19`, `fig_07`, `fig_08`);
  `project-plan.md` (task 17.5); `handoff.md`.
- **Next:** task 17.6 — STEP 17.4, the QA of phase 1 (a hand-made case
  first; a second path for the surfaces and the comparison; the publish
  checks; `tbl_19_sdmres_qa.csv`). The QA settings are process choices;
  the chat raises them before the code.

### 2026-11-14 — Week 17, task 17.4 complete: STEP 17.2 (phase 1: the circuit and the least-cost paths)

- **Code:** `R/00_functions_circuit.R` gets the functions of Decision 27
  points 4 and 5: `circ_solve_pair()` (the effective resistance and the node
  currents of one pair; the two reserves joined into one node each; Z1),
  `circ_lcp_pair()` (Dijkstra, edge to edge), `circ_path_cost()` (check
  (iii)), `circ_path_line()`, `circ_grid_links()`, `circ_check_gdistance()`
  (check (ii)) and `circ_self_test_172()` (check (i) and the hand-made
  paths). `scripts/10` gets STEP 17.2 and sources `R/00_functions_lcp.R`
  (for `lcp_write_layer()`).
- **`scripts/00a`:** `Matrix` in the list (p1 of task 17.2; rule S1).
  **`R/00_config.R`:** a comment only — the example layer name is now
  `main_phase1` (the phase names are `phase1` and `phase2`; the fork text
  gave `main_p1`).
- **Check (ii), how it compares:** the source of `gdistance` multiplies the
  effective resistance by `sum(transitionMatrix(tr))`; the check multiplies
  the own value by the same sum, so no factor of 2 is assumed. The last
  cell of the grid cannot be a point node: `commuteDistance()` grounds it
  (an index error in `gdistance` 1.6.4).
- **The checks of each pair in the real run:** 1 A out of the first
  reserve; (iii) the path cost again from the cells (relative difference ≤
  `SDMRES_CHECK_TOL_REL`); the path cost not below the effective
  resistance (Rayleigh: one path is a subgraph); the path from one reserve
  to the other. A failure stops the script with the pair_id.
- **The chat's test** (made-up records; R 4.3.3, igraph 1.6.0, Matrix
  1.6.5): 22 of 22; check (ii) 3 of 3 (1.7e-15); a made-up project with a
  pair with a path, a pair contiguous at 0.2° and a pair with no path. On a
  made-up graph of 6,969 cells: about 0.1 s for a circuit solve and 0.02 s
  for a path. CRAN is not open from the chat's workspace (a policy
  refusal), so the chat used `gdistance` 1.6.4 from its GitHub source; the
  project uses 1.6.5 from CRAN (`renv.lock`).
- **Errors of the chat (found before delivery):** (i) check (ii) first used
  the last cell of the grid as a point node; (ii) a placeholder in the
  console summary of STEP 17.2 (replaced by the count of the hatched cells
  on the paths).
- **The run** (2026-11-14): Decision 27, "Result of STEP 17.2".
- **Docs:** Decision 27 (the result); `data-dictionary.md` (the path layer,
  the current files, `tbl_19_sdmres_pairs.csv`); `naming-conventions.md`;
  `references.md` (the `gdistance` entry); `project-plan.md` (task 17.4);
  `handoff.md`.
- **Next:** task 17.5 — STEP 17.3, the comparison of point 7 with the
  Stage-2 baseline paths and the figures `fig_07` and `fig_08`. The figure
  settings (colours, size, the line styles of `fig_08`) are process
  choices; the chat raises them before the code.

### 2026-11-14 — Week 17, task 17.3 complete: STEP 17.1 (the surfaces, the graph and the cells of the reserves)

- **Code (new):** `scripts/10_check_sdm_connectivity.R` (the header, the run
  switch `RUN_PHASE2`, the guards and STEP 17.1) and
  `R/00_functions_circuit.R` (the functions of points 1 to 3 and the
  hand-made case `circ_self_test_171()`). It reuses `sdm_reserve_cells()`,
  `sdm_run_guards()`, `sdm_read_fields()`, `sdm_pred_layer_checks()` and
  `sdm_cell_id()` of `R/00_functions_sdm.R`, and `gistar_centres()` and
  `gistar_dist_km()` of `R/00_functions_gistar.R`.
- **The scope of the task (the chat, 2026-11-14):** STEP 17.1 holds points
  1 to 3. The checks of Decision 27 point 5 (the circuits, `gdistance`,
  the path cost) come in task 17.4 with the circuit code, before any real
  circuit run. The handoff text of the split point ("the function file
  with the hand-made cases of Decision 27 point 5") is corrected.
- **Guards:** the `SDMRES_*` block (`circ_check_config()`); the grid; the
  prediction against `tbl_16_sdm_prediction.csv`; the reserves and the
  cell-id raster; the pairs of `tbl_12_reserve_pairs.csv`. In STEP 17.1, a
  guard compares the 1 km cells of each reserve with
  `tbl_17_reserve_suitability.csv`. `RUN_PHASE2 = TRUE` stops the script
  (phase 2 is not written yet).
- **The chat's test** (made-up records; R 4.3.3, igraph 1.6.0, sf 1.0.15,
  terra 1.7.65): a made-up block of 0.2° cells with a gap column, four
  made-up reserves and four pairs; 20 of 20; a wrong `tbl_17` count and
  `RUN_PHASE2 = TRUE` each stop the script.
- **Errors of the chat (found by its own test, before delivery):** (i) the
  "bad layer" of the hand-made case did not break the rule that it was to
  test (R still fell with x); (ii) the count of the reserves in two or
  more connected sets in `circ_surface_summary()` used a wrong look-up.
  Both were fixed before the files went to the repository.
- **The run** (2026-11-14): Decision 27, "Result of STEP 17.1".
- **Docs:** Decision 27 (the result); `data-dictionary.md` (the two
  surface layers; `tbl_19_sdmres_surface.csv`); `naming-conventions.md`
  (`tbl_19`); `project-plan.md` (task 17.3); `handoff.md`.
- **Next:** task 17.4 — the circuit solver and the least-cost paths, the
  checks of point 5, and STEP 17.2 (phase 1). `Matrix` goes into the
  `scripts/00a` list with that code (p1 of task 17.2).

### 2026-11-14 — Week 17, task 17.2: process choices (no code, no run)

- **The author's choices (2026-11-14), each as the chat recommended:**
  - **s1 of task 17.2:** a new script, `scripts/10_check_sdm_connectivity.R`,
    with STEPs 17.1–17.5 (STEP 17.5: phase 2). Rejected: s2 (STEPs in
    `scripts/09`, now 3,644 lines) and s3 (STEPs in `scripts/07`).
  - **f1 of task 17.2:** a new function file, `R/00_functions_circuit.R`.
    It reuses the overlap code of Decision 18 (`lcp_route_share()` in
    `R/00_functions_lcp.R`) and the reserve-cell code of
    `R/00_functions_sdm.R`.
  - **n1 of task 17.2 (the names):**
    - Layers under `data/processed/` (gitignored):
      `resist_sdm_<surface>_cell02.csv`; `lcp_sdm_network_7755.gpkg` (one
      layer for each surface and phase);
      `circ_current_<surface>_<phase>_cell02.csv`. *The chat's reading:*
      with P1b each surface has a current in each phase, so the name holds
      the surface too (the fork text gave `circ_current_<phase>_cell02.csv`).
      `circ_` is a new theme prefix.
    - Tables: `tbl_19_sdmres_surface.csv`, `tbl_19_sdmres_pairs.csv`,
      `tbl_19_sdmres_compare.csv`, `tbl_19_sdmres_phase2.csv` and
      `tbl_19_sdmres_qa.csv`. The slugs are the chat's, from "the surface
      statistics, the pairs, the comparison, phase 2 and the QA" of n1.
    - Figures: `fig_07_sdm_current.png` and `fig_08_sdm_paths.png`. No
      output name holds "tiger".
  - **w1 of task 17.2:** one run switch, `RUN_PHASE2`, in the script header
    (as `RUN_FIT`); `FALSE` until the QA of phase 1 passes. Each run builds
    the surfaces and phase 1 again (6,969 cells).
  - **p1 of task 17.2:** no new package. `Matrix` (1.7-4) and `igraph` are
    in `renv.lock`; `gdistance` and `raster` stay for check (ii) of
    Decision 27 point 5. `Matrix` goes into the `scripts/00a` list with the
    first code that calls it (rule S1).
  - **h1 of task 17.2:** the hand-made cases of Decision 27 point 5 run
    first; a failure stops the script.
- `R/00_config.R`: the names and the slugs are in the `SDMRES_*` block.
- `naming-conventions.md`: §2 (the prefix `circ_`) and §6 (`tbl_19`,
  `fig_07`, `fig_08`).
- **Split point** (the plan): the commit of the docs and the config of
  tasks 17.1–17.2; task 17.3 in the next session.

### 2026-11-14 — Week 17, task 17.1: Decision 27 recorded (no code, no surface)

- **The author's choices (2026-11-14), as written:** "a2, k1, b3, c1, d3,
  t1 with some validation, e1 and e3 in two phases, f1, g3, h1 confirmed";
  after the readings and the sub-forks: "R1, and R2 confirmed. P1b, P2c,
  Z1, F2" (with the choices of task 17.2); in a later reply: "I forgot
  P3: my choice is P3a".
- **The chat's readings:**
  - **R1 (confirmed):** "t1 with some validation" = own R code with the
    checks of Decision 27 point 5 (hand-made circuits; `gdistance`; each
    path cost again); no Circuitscape and no Julia.
  - **R2 (confirmed):** "e1 and e3 in two phases" = phase 1, the 106 pairs
    of Decision 17, with point 7 and the figures; phase 2, all 1,540 pairs,
    after the QA of phase 1, with its own STEP and QA. The rules of phase 2
    are in Decision 27 now, before any surface.
  - **P1b (the chat's reading; not yet confirmed):** phase 2 runs on both
    surfaces; on each, the effective resistance, a total current and a
    least-cost path for each pair.
- **P3a** (the current of `fig_07`; Decision 27 point 9): given in a
  later reply on 2026-11-14, before any surface. The first reply did not
  answer P3; the chat recorded it as open until then.
- **Not the chat's recommendation:** e1 and e3 (the chat: e1), g3 (g2),
  P1b (P1a) and F2 (F1).
- **The facts given with the forks (the chat, 2026-11-14):** the national
  method (Qureshi et al. 2014, "Materials and Methods"; Jhala et al. 2021;
  Yumnam et al. 2014) and how the input here differs from Ψ; 5 of the 97
  pairs that are not contiguous have a gap below 20 km; 18 of the 56
  reserves use fewer than 450 valued 1 km cells; the arithmetic of the two
  transforms; what `gdistance`, Circuitscape.jl and `circuitscaper` do.
- **Docs:** Decision 27; the pending item "[Week 17] SDM-based resistance
  + circuit-theory check" closed; `references.md` (a new section; the
  entry of Jhala et al. 2021 completed); `project-plan.md` (tasks 17.1 and
  17.2); `handoff.md` (the state at the split point).
- `R/00_config.R`: the block `SDMRES_*`.

### 2026-11-14 — Text fix before Week 17 (two script headers; three stale statements)

Found when the Week-17 chat read the files. No rule, value, data layer or
script logic changed; no run.

- **`scripts/diag_reserve_overlap.R` and `scripts/split_rerun_check.R`.**
  Their headers said "do NOT commit" and "Not committed", but each is in
  git (`split_rerun_check.R` since `a04af55`, Week 10;
  `diag_reserve_overlap.R` since `4241674`, Week 13). The author's choice
  (2026-11-14): keep both in git as records of one-time checks. The
  headers now say so. Neither is a pipeline stage.
- **The week of the rule "Published layers".** The pending item moved from
  Week 18 to Week 19 on 2026-11-07 (task 16.6). Three texts still gave
  Week 18:
  - "Limitations", the Week-15 item "Static figures only, so far": now
    names the pending item and Week 19, with a dated correction note.
  - `handoff.md`, the table "Files that later weeks read" (the row of the
    Stage-2 surfaces and paths): "pending [Week 19]".
  - `handoff.md`, the row of Decision 25 in the table of fixed Decisions:
    the short form now names the pending item, Week 18 in the Decision
    text and Week 19 since 2026-11-07.
  - The text of Decision 25 (point 4, "Reason", "Consequences") and the
    dated notes of `proposal.md` §8 are records and are not changed.
- **The chat's error (2026-11-14):** a `git fetch --dry-run` of the chat
  left an empty `.git/objects/maintenance.lock` (the project folder does
  not allow a delete from the chat's shell). The chat moved it to
  `.git/stale-maintenance-lock-claude-20261115` (0 bytes; the author can
  delete it). No commit, branch or file of the repository changed.

### 2026-11-07 — Week 16 complete: task 16.6 (docs close; the Week-17 plan)

- **Docs, and one list in a script.** No rule, value, data layer or table
  changed; no run.
- **The author's choices (task 16.6, 2026-11-07):**
  - **R4** (the author's own option; the chat had given R1–R3): Week 17
    works on the pending item "SDM-based resistance + circuit-theory
    check"; Stage 4 moves by one week (Weeks 18–21); the project can go
    past Week 20. **The chat's reading** (stated in its reply of
    2026-11-07): the item keeps its scope as written (a resistance surface
    from 1 − suitability, circuit theory between the reserves, a comparison
    with the Stage-2 least-cost paths). Decision 27, in task 17.1, fixes
    the transform, the grain, the tool and the comparison before any
    surface. Rejected: R1 (close the item; future work), R2 (keep it open
    after Week 20), R3 (a smaller check in Stage 4, with no circuit
    theory).
  - **S1:** the package list of `scripts/00a_setup_environment.R` follows
    the code: `viridisLite`, `maxnet` and `codetools` by name; out:
    `spatstat.explore`, `spatstat.geom`, `sfdep` and `predicts` (not used;
    not in `renv.lock`); `leaflet` and `htmlwidgets` stay (the site).
    `renv.lock` does not change. Rejected: S2 (no change).
- **The facts given with fork R (the chat, 2026-11-07):** the suitability
  is at 0.2° (cells of 404–489 km²; 6,969 model cells); the Stage-2
  resistance surfaces are at 1 km; a surface of 1 − suitability gives one
  value to all 1 km cells of a 0.2° cell; the cells that are not model
  cells have no value; 55 of the 56 reserve values are above the median of
  the model cells, and the presence records are mostly in reserves (the
  effort caveat); circuit theory needs a tool outside the R pipeline
  (Circuitscape or Omniscape). *(The fork text did not name an R method;
  the Week-17 plan names `gdistance` as an option to check.)*
- **§5.4 and §5.5:** the figures as built, the Gi\* results, the cell
  range of the model cells. **"Limitations":** seven Week-16 items at the
  end. **Pending items:** "[Week 17] SDM-based resistance + circuit-theory
  check" (the label, and a dated note with R4); "Published layers" is now
  Week 19.
- **Stage 3 against proposal questions 3 and 4 (a record, not text for the
  site):**
  - **Q3:** "Where is habitat suitable for tigers across India, and does
    modelled suitability agree with where reserves are?"
    - A relative suitability surface exists at the 0.2° grain over 6,969
      model cells (`fig_04`, `fig_05`); it is not occupancy and not a
      probability of presence; 32 cells are outside the training range
      (hatched). The gate is open (mean test Boyce 0.668; mean test AUC
      0.749).
    - Of the 56 reserves with a value, 55 are above the median of the
      model cells; r1 "agrees" with the 2022 census density (ρ 0.379,
      n 51, p 0.006); r2 has no published answer (Decision 25 point 9).
  - **Q4:** "How much of the apparent spatial pattern shows true
    distribution, and how much shows observer effort?"
    - The model uses a target-group background from the same platform as
      its main bias correction; a settlement bias covariate changes little
      (sensitivity run, ρ 0.988).
    - The effort Gi\* of iNaturalist has 654 `hot` cells at 50 km
      (`fig_06`). 85 of the 200 `hot` cells of the obscured tiger set
      (0.425) are also `hot` in it; 20 of the 52 `hot` cells of the tiger
      5 km set (0.385) are also `hot` in the effort Gi\* of all datasets.
      So 115 and 32 tiger `hot` cells are not effort `hot` cells at 50 km.
      This is a description: such a cell can still have much effort, and
      the Gi\* uses 0/1 values (Decision 26).
    - The project gives no share of the pattern that is effort. The
      records are not search effort (Decision 22), and r1 is partly linked
      to the presences (Decision 24 point 9).
  - The effort caveat (proposal §7) applies to each of these statements.
- **`proposal.md` §8:** a dated note on "Habitat suitability at a coarser
  grain" (the figures; no comparison with Phase 1 by Decision 26 x1; the
  cell range), and a new entry "SDM-based resistance and a circuit-theory
  check".
- **`README.md`:** the status. **`project-plan.md`:** Week 16 ticked; the
  milestone; a new **Week 17** (the row, a draft task breakdown and the
  pitfalls; a plan, not a Decision); Stage 4 in Weeks 18–21.
  **`handoff.md`:** written for Week 17. **`scripts/00a`:** the list (S1).
- **Next:** the commit of task 16.6 (task 16.7, by the author); then Week
  17, task 17.1 — Decision 27.

### 2026-11-07 — Week 16, task 16.5 complete: STEP 16.3 (the QA of Decision 26 and of the figures)

- **Code.** `R/00_functions_gistar.R`: 12 `gistar_qa_*` functions (f1 of
  task 16.2; a second path that calls no `gistar_*` function of STEP 16.1)
  — the neighbours by all pairs, the Benjamini–Hochberg step, K, G\* and
  the exact p by sums of `dhyper()`, the sample cells and the permutation
  check of q1, the cell(s) of a point, the rows of `tbl_18_gistar.csv` by
  the rule, rule L1 again, the field-word check, the check of the objects
  that a code text uses (`codetools`), the PNG size — and their hand-made
  case (`gistar_qa_self_test()`, 19 checks). `R/00_config.R`:
  `GISTAR_QA_EDGE_CELLS` (1e-6 cell; a tolerance of the QA, not a value of
  the analysis). `scripts/09`: STEP 16.3 after STEP 16.2; the header (STEP
  16.3, its inputs and its output).
- **Tests in the chat (not the record):** the hand-made case 19 of 19.
  STEPs 16.1–16.3 on the made-up project of tasks 16.3 and 16.4 (with a
  made-up obscured layer, iNaturalist layer and cell-id raster): 113 of
  113. Three changes made on purpose: an off-by-one p in STEP 16.1 (with
  the stop of its hand-made case taken out) — 20 rows of the QA failed (2
  hand-made checks of STEP 16.1, 8 gistar, 4 permutation, 4 table, 2
  figures); three records of `effort_all` moved one cell east in STEP 16.1
  — the point check failed (3 records); an object of an earlier STEP in
  the code of STEP 16.2 — the code check gave its name. The second path
  took about 15 s on 6,969 made-up cells. No data file was used.
- **The run (project machine, 2026-11-07):** 113 of 113; the result is in
  Decision 26, "Result of STEP 16.3".
- **Readings of the chat (stated in its reply of 2026-11-07, before the
  run):**
  1. The neighbours of the second path: all pairs, with the same
     great-circle formula as STEP 16.1 (Amendment 1: "Both QA paths use
     the same distance formula").
  2. r2: the cell of each record of the 5 km sets from STEP 16.1 is
     checked against the point of the record in the clean layer
     (EPSG:7755 to EPSG:4326); a point at a cell edge has two cells.
  3. q1: at each sample cell, the one-sided exact p that gives `p_two`;
     the Clopper–Pearson interval (`binom.test()`); the seed
     `GISTAR_QA_SEED` plus the number of the Gi\* (1 to 4).
  4. k1: the code of STEP 16.2 may use only the objects that it makes, the
     settings (names in capital letters) and the six paths of the script
     header.
  5. A tiger row of the QA table holds only a count of the cells or the
     records that differ, or a difference: no input count.

  The author sent the console text with no comment on the readings; they
  stand until the author changes them.
- **As the chat expected:** check (c) of `tbl_16_sdm_qa.csv` and
  `tbl_16_sdm_pred_qa.csv` went from 68 to 71 files (the three figures);
  `tbl_18_gistar.csv` and the PNG files did not change. The next run
  counts 72 files (`tbl_18_gistar_qa.csv`) in the three QA tables.
- **References:** Clopper & Pearson 1934 (the interval of `binom.test()`),
  in the section "Gi\* settings (Decision 26)" of `references.md`.
- **Docs:** this file (the status; Decision 26, "Result of STEP 16.3" and
  a dated note); `project-plan.md` (task 16.5 done); `data-dictionary.md`
  (`tbl_18_gistar_qa.csv`); `naming-conventions.md` (`gistar_qa` built);
  `references.md`; `handoff.md` (the state, the files, a gotcha, the
  references to verify).
- **Next:** task 16.6 (docs: the Stage-3 close; the Week-17 plan).

### 2026-11-07 — Week 16, task 16.4 complete: STEP 16.2 (the figures `fig_04`, `fig_05` and `fig_06`)

- **Code.** `R/00_functions_fig.R` (new; f1 of task 16.2): 11 `fig_*`
  functions — the read guard `fig_reader()` (k1; the plan said
  `fig_read()`), the field-word check, the hatch lines and the key box
  (h1), the legend labels of the classes, the number format and the
  caption wrap, the cell area on the WGS 84 ellipsoid, the PNG size from
  the file header, the theme of `fig_03` (z1), and the hand-made case
  (`fig_self_test()`, 15 checks). `R/00_config.R`: `FIG_GISTAR_COLOURS`
  (the four classes of `fig_06`) and `FIG_FRAME_COLOURS` (the ink, the
  paper, the state fill and the state line). `scripts/09`: STEP 16.2 after
  STEP 16.1; the header (STEP 16.2, its inputs and its outputs); one more
  `source()` line; three paths (the state layer and the two DOI files).
- **Colours (c1).** `fig_04` and `fig_05`: viridis (`viridisLite`), five
  steps and a continuous scale. `fig_06`: `hot` #B2182B, `cold` #2166AC,
  `not_significant` #BBBBBB, `few_neighbours` #5E5E5E. The chat simulated
  protanopia, deuteranopia and tritanopia (Machado et al. 2009, severity
  1) on the four colours and the state fill: the smallest CIE76
  difference is 15.2 (`not_significant` against the state fill, in
  tritanopia); the next is 20.5 (`hot` against `few_neighbours`, in
  protanopia). The state lines are white (`fig_03`: #d4cfc4), so that they
  show on the dark cells; a start value.
- **Start values of h1:** 3 hatch lines for each cell; the key box at 0.60
  and 0.36 of the frame of the state layer.
- **Tests in the chat (not the record):** R 4.3.3 with `ggplot2` 3.4.4
  (the project machine has `ggplot2` 4.0.3; the chat could not install
  it, because the package site is blocked from the chat's workspace). The
  hand-made case 15 of 15. STEP 16.1 and STEP 16.2 on the made-up project
  of task 16.3 (1,200 model cells; a made-up prediction layer, made-up
  tables, a made-up state layer and made-up DOI files): the 12 checks
  passed, and three PNG files of 2,200 × 2,120 pixels were written; the
  chat looked at them. A negative test (the count of hatched cells in the
  table one too high) stopped the step before a file was written. The
  sentence of k-a was tested with a made-up `cold` count of 0. No data
  file was used.
- **The run (project machine, 2026-11-07):** the result is in Decision 26,
  "Result of STEP 16.2".
- **Readings of the chat (stated in its reply of 2026-11-07, before the
  run):**
  1. k1: the lists of `fig_04`/`fig_05` and of `fig_06` also hold the
     reserve layer and the state layer (Decision 25 point 4 names the
     prediction layer and the grid layer). Only their geometry is drawn,
     and a check confirms it. The caption tables and the two DOI files are
     on a list "caption"; `tbl_16_sdm_counts.csv` gives the presence count
     of caption item 3.
  2. `fig_04` and `fig_05` are drawn only with a model outcome.
  3. The read guard is `fig_reader()`, not `fig_read()`.
  4. The k-a sentence gives the 75 km QA band only, not the queen band.
- **The author's answer "Looks good" (2026-11-07). The chat's reading:**
  the result is accepted; the four readings are confirmed; the start
  values (white state lines, 3 hatch lines, the key box) stay; the titles,
  the subtitles and the captions stay drafts for the author's edit. The
  author can change this reading.
- **Errors of the chat:**
  1. The cell area of 396–488 km² in Decision 25 point 5 item 1 and in
     Decision 26 point 7 item 1 was the chat's arithmetic for India, not a
     value of the model cells. The run gives 404–489 km². The two Decision
     texts keep the old range, with a dated note.
  2. The run instructions said that `tbl_16_sdm_qa.csv` and
     `tbl_16_sdm_pred_qa.csv` do not change in this run. They changed:
     check (c) went from "0 of 67 files" to "0 of 68 files". STEPs 14.3
     and 15.3 count the files under `outputs/` before STEP 16.1 and STEP
     16.2 write their files, so a file that a run writes for the first
     time is counted in the next run. This run counted
     `tbl_18_gistar.csv`, first written in the run of task 16.3. The next
     run counts the three figures ("0 of 71 files"). By the same
     mechanism, the change from 66 to 67 in the run of task 16.3 did not
     come from `tbl_18_gistar.csv`, as the entry of task 16.3 says. It came
     from a file that an earlier run wrote after the count (probably
     `tbl_16_sdm_pred_qa.csv`); the record does not show which. No other
     value of the two tables changed.
- **References:** `references.md`, a new section "Figures (task 16.4)":
  Machado et al. 2009; `viridisLite`.
- **Docs:** this file (the status; Decision 25, two dated notes; Decision
  26, "Result of STEP 16.2" and a dated note); `project-plan.md` (task
  16.4 done); `naming-conventions.md` (the three figures built; `fig_07`
  is the next free number); `data-dictionary.md` (the three figures);
  `references.md`; `handoff.md` (the state, the files, an open item, two
  gotchas).
- **Next:** task 16.5 (STEP 16.3, the QA).

### 2026-11-07 — Week 16, task 16.3 complete: STEP 16.1 (the four Gi\*)

- **Code.** `R/00_functions_gistar.R` (new; f1 of task 16.2): 13
  `gistar_*` functions — the haversine distance, the index window, the
  neighbours, K_i, G\*_i and the exact p, the Benjamini–Hochberg step and
  the classes, the cell of a record from its GBIF coordinates (r2), rule
  L1, the share of the QA bands, the checks of a layer, and the hand-made
  case (`gistar_self_test()`, 26 checks). `scripts/09`: STEP 16.1 after
  STEP 15.3 (s1); the header (the choices of task 16.2, the inputs and the
  outputs of STEP 16.1, a dated note on w2 of task 14.2); one more
  `source()` line; three paths.
- **Tests in the chat (not the record):** R 4.3.3 with `sf` 1.0.15 and
  `terra` 1.7.65 (the project machine has R 4.5.2, `sf` 1.1-1 and `terra`
  1.9-27). The hand-made case 26 of 26. Four changes made to the code on
  purpose (an off-by-one p, the cell out of its window, a wrong distance
  rule, the correction over all cells); each made the right checks fail.
  STEP 16.1 on a made-up project (a 1 km stack in EPSG:7755, 1,200 model
  cells, made-up records and GBIF zip files with coordinates on cell
  edges): all guards passed. Two negative tests (a record with no GBIF
  coordinates; an iNaturalist record with another cell) stopped the script
  at the right guard. No data file was used.
- **The run (project machine, 2026-11-07):** the result is in Decision 26,
  "Result of STEP 16.1". In short, at 50 km: `effort_inat` 654 `hot`,
  `effort_all` 559 `hot`, no `cold` cell; `tiger_obscured` 200 `hot` (85
  also `hot` in `effort_inat`); `tiger_5km` 52 `hot` (20 also `hot` in
  `effort_all`; by landscape complex 12, 8, 4, 0, 0 and 28 outside the
  reserve polygons).
- **Readings of the chat (stated in its reply of 2026-11-07; confirmed by
  the author on 2026-11-07):**
  1. Point 5 asks for the QA-band counts "for each Gi\*", and point 7
     allows only the s1 counts for a tiger Gi\*. The tiger rows at the QA
     bands hold `hot`, `cold`, `few_neighbours` and the same-class shares;
     no input count and no `not_significant` count.
  2. The tiger-against-effort comparison and the L1 counts are at 50 km
     only.
  3. The neighbour statistics are given once (`gistar` = `all`): they
     depend on the grid only.
- **An error of the chat:** the run instructions said that the Week-15
  tables "must not show as changed". QA check (c) of STEPs 14.3 and 15.3
  counts all files under `outputs/`, so the new `tbl_18_gistar.csv` changed
  its value text ("0 of 66 files" to "0 of 67 files") in
  `tbl_16_sdm_qa.csv` and `tbl_16_sdm_pred_qa.csv`. No other value
  changed. The two tables are committed with the new file.
- **Docs:** this file (Decision 26, "Result of STEP 16.1"; the status);
  `data-dictionary.md` (the four Gi\* layers; `tbl_18_gistar.csv`);
  `project-plan.md` (task 16.3 done); `naming-conventions.md` §6
  (`tbl_18` built); `handoff.md` (the state, the files, two gotchas, the
  open readings).
- **Next:** task 16.4 (STEP 16.2: `fig_04`, `fig_05` and `fig_06`). First
  the author answers the three readings and one caption question of
  `fig_06` (raised in the chat's reply after the run).

### 2026-11-07 — Week 16, task 16.2: process choices; Decision 26 Amendment 1 (no code, no run)

- **Docs and config only.** No script, data layer or table changed; no
  run; no Gi\*.
- **Process choices of task 16.2 (author, 2026-11-07; each as the chat
  recommended).** Write a choice with the task, for example "r2 of task
  16.2".
  - **s1 — STEPs.** In `scripts/09`, after STEP 15.3: STEP 16.1 the four
    Gi\* (task 16.3), STEP 16.2 `fig_04`, `fig_05` and `fig_06` (task 16.4),
    STEP 16.3 the QA (task 16.5). No new run switch: each run writes the
    Gi\* layers, `tbl_18_gistar.csv` and the three PNG files again (the same
    values).
  - **f1 — function files.** `R/00_functions_gistar.R` (`gistar_*`: the
    neighbours, K_i, G\*_i, the exact p, the classes, the L1 counts, the
    hand-made case; `gistar_qa_*`, the QA second path) and
    `R/00_functions_fig.R` (`fig_*`: the frame, the hatch, the key box, the
    read guard of k1, the hand-made case).
  - **p1 — the cell centre:** ((ix + 0.5) × 0.2°, (iy + 0.5) × 0.2°) in
    longitude and latitude. *(The fork text said "converted to EPSG:7755";
    with Amendment 1 of Decision 26 the centre is used in longitude and
    latitude.)*
  - **r2 — the 0.2° cell of a record of `effort_all` and `tiger_5km`:** the
    GBIF coordinates read again from the two download zip files by
    `gbifID`, then `occ_cell02()` — the input of background part (b)
    (`scripts/08` STEP 13.3). Process choice w2 of task 14.2 said that
    `scripts/09` reads no GBIF file; from task 16.3 it reads the two zip
    files (in STEP 16.1 only; the header of `scripts/09` changes with the
    code). The QA checks that an iNaturalist record of `effort_all` has the
    cell of `effort_background_inat_cell02_7755.gpkg`.
  - **n1 — the layers:** `data/processed/hot_effort_inat_cell02.csv`,
    `hot_tiger_obscured_cell02.csv`, `hot_effort_all_cell02.csv` and
    `hot_tiger_5km_cell02.csv` (gitignored): one row per model cell; `id`,
    `value`, `n_nb`, `n_win`, `k`, `gistar`, `p_hot`, `p_cold`, `p_two`,
    `p_adj`, `class`; no geometry (joined to the grid by `id`). The QA
    bands are not written as layers.
  - **t1 — the tables:** `outputs/tables/tbl_18_gistar.csv` (publishable;
    `gistar`, `band`, `group`, `item`, `value`, `reading`) and
    `tbl_18_gistar_qa.csv` (STEP 16.3; `group`, `check`, `value`, `pass`).
    A landscape-complex name is allowed only in the `tiger_5km` rows of
    `tbl_18_gistar.csv` (the reserve-name scan of the `tbl_16` tables would
    count "sundarbans" as the reserve name "Sundarbans"); STEP 16.3 scans
    for it. `tbl_19` is the next free number.
  - **g1 — the figure slugs:** `fig_04_suitability_classes.png`,
    `fig_05_suitability_value.png`, `fig_06_effort_gistar.png`.
  - **z1 — size and frame:** as `fig_03` (11 × 10.6 in, 200 dpi; the
    extent of the state layer; the theme of `fig_03`). The order: the
    state fill, the model cells, the state lines, the reserve outlines
    (core polygons, no fill; a white line under an ink line), the hatch,
    the key box. The legend on the right; the title, the subtitle and the
    caption in the image.
  - **c1 — colours:** `fig_04` viridis in 5 steps (class 1 dark, class 5
    light); `fig_05` viridis on a continuous scale, marks at 0, 0.25, 0.5,
    0.75 and 1; `fig_06` hot dark red, cold dark blue, `not_significant`
    light grey, `few_neighbours` mid grey; a blank cell (the land colour)
    is not a model cell. Task 16.4 sets the hex values of `fig_06` and
    checks them with a colour-vision simulation.
  - **h1 — the hatch:** diagonal lines cut to the 32 cell polygons with
    `sf` (own code), about 2–3 lines in each cell (tuned in task 16.4),
    each a white line under an ink line; a key box in the map with a
    hatched square and the text "outside the training range of one or more
    covariates" (its position in the config).
  - **k1 — the check of the figure inputs:** the figure code reads its
    files through `fig_read()`, which refuses a file that is not on the
    list of the figure and records each file that it reads. The lists:
    `fig_04` and `fig_05` — the prediction layer, the grid layer, the
    reserve layer, the state layer; `fig_06` — `hot_effort_inat_cell02.csv`,
    the grid layer, the reserve layer, the state layer. The figure code
    uses only objects that it makes (prefix `fig_`). STEP 16.3 checks the
    record, and that no data frame that is drawn has a field with a
    presence, background, record, tiger or occurrence word.
  - **d1 — the caption drafts:** as `fig_03`: made in STEP 16.2 from the
    values of the run, drawn in the PNG and printed in the console under
    "DRAFT"; an open item in the handoff until the author edits them.
  - **q1 — the permutation check:** for each Gi\* at 50 km, about 20 sample
    cells (the cell with the largest K_i and cells chosen by a fixed rule
    on the cell id); 9,999 total relabellings with a fixed seed; a pass if
    the exact p is inside the 99.9 % binomial interval of the Monte Carlo
    estimate.
- **Decision 26 Amendment 1 (A1), before any Gi\*.** The chat found an
  error of its own (below) and raised four options; the author chose A1:
  the distance between two cells is on the sphere (haversine, radius
  6,371.0088 km), between the centres in longitude and latitude. 50 km
  then gives 20 neighbours for an inner cell at each row of India.
  Decision 26, "Amendment 1", has the record.
- **Errors of the chat (found in task 16.2):**
  - Decision 26 point 4 put the distance in EPSG:7755, but the count of 20
    neighbours and the reason for d1 came from arithmetic on the sphere.
    The scale factor of EPSG:7755 is 1.018 at 8° N; the chat had estimated
    about 1.003.
  - The fork text of p said that no neighbour count changes at 50 km, with
    margins of 49.4 and 53.1 km. For EPSG:7755 that was wrong (12–18
    neighbours for the rows at 9.5° N or south; a pair of cells 30 m from
    the band at about 8.6° N).
  - The check that found it: PROJ (through `pyproj` in the chat's
    workspace) on cell centres made from the grid rule. No data file.
- **Not forks (fixed by practice):** a hand-made case first in each STEP;
  counts and statistics only in the console (for the tiger Gi\*, only the
  counts of Decision 26 point 7); L1 by the 1 km cells of each reserve by
  the centre rule (e1 of task 15.2); each number of a caption from a table
  or a layer of the run; no new package (`viridisLite` and `RColorBrewer`
  are in `renv.lock` as dependencies of `ggplot2`).
- **Config:** `GISTAR_DIST` and `GISTAR_EARTH_RADIUS_KM` (Amendment 1); a
  block "Process choices of task 16.2" after the Decision-26 block (the
  centre, the layer files, the table number and slugs, the figure slugs,
  the size and the resolution, the palette name, the hatch lines and the
  position of the key box (start values for task 16.4), the permutation
  settings). Two comments of the Decision-26 block changed for Amendment
  1. No other value changed.
- **Other docs:** this file (Decision 26: Amendment 1, a note on point 4
  and on "Consequences"; the status); `project-plan.md` (task 16.2 done;
  notes on tasks 16.3–16.5); `naming-conventions.md` §6 (`tbl_18`, the
  figure slugs and the layer names; `tbl_19` and `fig_07` next free);
  `handoff.md` (the state, the entry point, row 26, a gotcha).
- **Next:** the split point — the author can commit tasks 16.1–16.2
  (`analysis:` for `R/00_config.R`; `docs:` for the docs and
  `data/README.md`). Then task 16.3 (STEP 16.1, the Gi\*).

### 2026-11-07 — Week 16, task 16.1: Decision 26 recorded (no code, no Gi\*)

- **Docs and config only.** No script, data layer or table changed; no
  run; no Gi\*.
- **Entry state:** Week 15 is committed and pushed (`7ae300a`,
  2026-11-01). It is one commit with no scope prefix, not the planned
  `analysis:` and `docs:` commits of task 15.7. Nothing under `data/` is in
  it. The working tree was clean.
- **The author's directions (2026-11-07):**
  - This project is not Phase 1. The Phase-1 documents are not an input
    (Decision 26 x1). The chat had raised two discrepancies inside the
    Phase-1 documents; they are closed with no action.
  - From Week 16, the chat edits the docs and the scripts in the
    repository folder. The author runs the scripts, makes the Decisions
    and commits.
  - `renv.lock` and the references are changed when a task needs them.
- **Decision 26** (the Gi\* settings): x1, a3, b1 with C1-2, c1, d1 (k1,
  q2), e1, m1, f1, s2 with L1 and S-a, w1, g1; the author's statements h1
  and h2. a3, s2 and C1-2 are not the chat's recommendation. Before the
  text, the chat raised two conflicts (C1: a3 against the reason of b1; the
  cell rule and the Sundarbans complex for s2) and four readings; the
  author chose C1-2, L1 and S-a and confirmed the readings.
- **A reading of a short answer** (the gotcha of task 15.1): with C1-2,
  `effort_all` is published in the statistics table only, with no figure.
  The chat stated this reading in its reply; the author can change it
  before task 16.4.
- **A change after the readings:** caption item 2 of `fig_06` says that
  the source obscured part of the records (the T1 rule, sensitive-data
  policy §2).
- **Config:** a new block "Stage 3: Gi\* (Decision 26)" (`GISTAR_*`); a
  dated note in the Decision-23 block. No earlier value changed.
- **`data/README.md`** written again (the author's request): the folder
  layout as it is on disk; the background is Mammalia (Decision 5); the
  boundary source is the NTCA KML (Decision 4); ISFR is an area
  cross-check only (Decision 8).
- **Other docs:** this file (Decision 26; dated notes on Decision 23 point
  8, §5.5 and "Published layers"; the pending item closed; the status);
  `project-plan.md` (task 16.1 done; notes on tasks 16.2–16.5; the time
  estimate); `naming-conventions.md` §6 (`fig_06`); `references.md` (a
  new section); `handoff.md`; `README.md` (the line "Stack").
- **Next:** task 16.2 (the process choices). The commit is by the author:
  `analysis:` for `R/00_config.R`; `docs:` for the docs and
  `data/README.md`.

### 2026-11-01 — Week 15 complete: task 15.6 (docs close, the Week-16 plan)

- **Docs only.** No rule, value, script, data layer or table changed; no
  run.
- **The author's choice m1 (task 15.6):** the reserve table and the caption
  items do not state that the value of Mukundara Hills uses 19 of its 316
  1 km cells outside the training range. The docs record it (Decision 25,
  "Result of STEP 15.3"; "Limitations"); the figures show the hatch.
- **§5.4** written again (the prediction, the reserve check and the
  published form); **"Limitations"**: eight Week-15 items at the end of the
  section.
- **Week 15 against proposal question 3 (a record, not text for the
  site):** "Where is habitat suitable for tigers across India, and does
  modelled suitability agree with where reserves are?"
  - A relative suitability surface exists at the 0.2° grain over 6,969
    model cells; the gate of Decision 24 point 8 is open (mean test Boyce
    0.668). It is not occupancy and not a probability of presence.
  - Of the 56 reserves with a value, 55 are above the median of the model
    cells. The reserve values agree with the 2022 census density by the
    rule of Decision 24 point 9 (r1: ρ = 0.379, n = 51, p = 0.006). r2 has
    no published answer (Decision 25 point 9).
  - The effort caveat (proposal §7) applies to each of these statements.
    The figures come in Week 16.
- **`proposal.md` §8:** a dated note on the entry "Habitat suitability at a
  coarser grain" (the national prediction is at 0.2°; the validation
  against reserves is the reserve check). No new deviation.
- **`README.md`:** the status.
- **`project-plan.md`:** Week 15 complete (the commit, task 15.7, by the
  author); the Week-16 row and the **Week-16 task breakdown** (a draft; a
  plan, not a Decision): Decision 26 (the Gi* settings) first, then the
  process choices, the Gi*, the two suitability figures with the caption
  drafts, the QA, the docs (the Stage-3 close) and the commit.
- **`handoff.md`:** written for Week 16 (the state, the entry point, the
  gotchas of Week 15, the references to verify).
- **Next:** the commit of Week 15 (task 15.7, by the author; `analysis:`
  for `R/`, `scripts/` and `outputs/tables/`, `docs:` for the docs), then
  Week 16, task 16.1 — Decision 26.

### 2026-11-01 — Week 15, task 15.5 complete: STEP 15.3 (the QA of Decision 25)

- **Author's choice (task 15.5, 2026-11-01):** the QA also counts the
  valued 1 km cells of the reserves that are outside the training range
  (the open question of task 15.4: the reserve table shows no hatch). An
  information row (pass `TRUE`), not a check.
- **New code (task 15.5, chat, 2026-11-01):**
  - `scripts/09`: STEP 15.3 (its header lists the steps); the header lines
    "Ran 2026-11-01" for STEP 15.2. STEPs 14.1–15.2 did not change.
  - `R/00_functions_sdm.R`: seven QA functions — `sdm_qa_cloglog()` (the
    model output by hand: clamping of the covariates and of the features,
    link + `alpha`, cloglog; a feature that is not linear or quadratic
    stops), `sdm_qa_oor()`, `sdm_qa_rank_class()` (the class by
    ceiling(k (n − rank + 1) / n)), `sdm_qa_reserve_cells()`
    (`terra::extract()` on the polygons), `sdm_qa_reserve_values()`,
    `sdm_qa_spearman()` (the Pearson r of the ranks; the t approximation),
    `sdm_qa_r2_counts()` — and `sdm_self_test_153()`. They call no
    function of STEPs 15.1–15.2. No earlier line changed.
  - No config change; no new package.
- **The checks** (as built; the groups of the table): the hand-made cases
  of STEPs 15.1–15.3; the prediction (the fields of the layer; the model
  cells; the record file; the values by hand; the flag; no presence or
  background cell outside the range; the counts outside, min, median and
  max, and the gate of `tbl_16_sdm_prediction.csv`); the classes; the
  reserves (the fields and rows of `tbl_17`; the cells used and with no
  value; the values; the ranks; the density; the counts of
  `tbl_16_sdm_reserve_check.csv`); r1; r2 (the rule of point 9; the
  counts again only if published); z1 (the kinds again; the total must be
  0); the information count; the publish scans of the three Week-15
  tables and of the QA table.
- **Tests in the chat** (made-up projects; no project data): the pass case
  84 of 84. Seven errors put into the outputs between STEP 15.2 and STEP
  15.3 (a changed reserve value; a presence column in `tbl_17`; a changed
  value of the layer; a reserve name in the check table; a wrong count of
  cells outside the range; r2 counts with r2 not published; a cell id as a
  value) each fail the intended check. A set with a z1 reserve fails the
  z1 check only and prints the block "not for the docs"; a set with r2
  published passes the extra r2 check. Four wrong rules in the QA
  functions each make the hand-made case fail (no `alpha`; Pearson of the
  values; a value at a limit counted as outside; two r2 counts swapped —
  this case first had a symmetric example, and the chat changed it).
- **Run on the project machine** (console text sent 2026-11-01): 84 of 84;
  as in Decision 25, "Result of STEP 15.3". The terra path found no
  difference from the centre rule.
- **Output (new):** `outputs/tables/tbl_16_sdm_pred_qa.csv` (84 rows).
- **Not committed** (task 15.7).
- **Open (for task 15.6, the author):** whether the reserve table or a
  caption states the cells outside the range of Mukundara Hills (1
  reserve, 19 of 316 cells). *(2026-11-01, task 15.6: m1 — no change.)*
- **Next:** task 15.6 — the docs of Week 15 ("Limitations", §5.4,
  `proposal.md` §8 if needed, `README.md`) and the Week-16 breakdown.

### 2026-11-01 — Week 15, task 15.4 complete: STEP 15.2 (the reserve check and the reserve table)

- **New code (task 15.4, chat, 2026-11-01):**
  - `scripts/09`: STEP 15.2 (the steps 1–8 of its header); the paths of the
    census layer and of the prediction layer; the header line "Ran
    2026-11-01" for STEP 15.1. STEPs 14.1–15.1 did not change.
  - `R/00_functions_sdm.R`: `SDM_RESERVE_TBL_FIELDS` and nine functions —
    `sdm_reserve_cells()`, `sdm_reserve_values()`, `sdm_reserve_r1()`,
    `sdm_reserve_r2()`, `sdm_reserve_z1()`, `sdm_reserve_table()`,
    `sdm_reserve_table_checks()`, `sdm_reserve_check_summary()`,
    `sdm_self_test_152()`. No earlier line changed.
  - No config change; no new package.
- **Implementation points (no rule changed):** the 1 km cells of a polygon
  are the non-NA cells of the cell-id raster in the bounding box of the
  polygon whose centre `sf::st_intersects()` the polygon; a reserve with
  an empty geometry has no cell; `geometry_present` must agree with the
  geometry; `unit_id` is read as a number (stored as real) and compared as
  an integer. The console prints the reserve table without `state` and
  `landscape_complex` (they are in the file). Guards stop the run if the
  check table holds a reserve name or column, or an r2 count when r2 is
  not published.
- **Tests in the chat** (made-up projects; no project data):
  - the hand-made case 17 of 17. Four wrong rules put into the code (an
    edge that does not count; a value equal to the median counted as
    above; publish only above 3; a cell with no value counted as 0) each
    make it fail;
  - a made-up project of 45 reserves (an overlap, two with no polygon, one
    of each kind of z1): a second path by `terra::extract()` on the
    polygons gave the same reserve values (largest difference 4e−16) and
    the same counts of cells used; r1 again gave the same ρ and p; r2 not
    published (a 0 in the 2 × 2 count); the z1 block printed the two
    names;
  - a second made-up set with 4 reserves in each cell of the 2 × 2 count:
    r2 published (4 rows).
- **Run on the project machine** (console text sent 2026-11-01): as in
  Decision 25, "Result of STEP 15.2". STEP 15.1 gave the same values as in
  task 15.3.
- **Outputs (new):** `outputs/tables/tbl_16_sdm_reserve_check.csv` (14
  rows), `outputs/tables/tbl_17_reserve_suitability.csv` (58 rows).
- **Not committed** (task 15.7, at the end of the week).
- **Docs:** Decision 25 "Result of STEP 15.2"; a dated note in the result
  of Decision 24; `data-dictionary.md` (two entries); `naming-conventions.md`
  §6 (`tbl_17` as built); `project-plan.md` (task 15.4 done); `handoff.md`.
- **Next:** task 15.5 — STEP 15.3, the QA of Decision 25.

### 2026-11-01 — Week 15, task 15.3 complete: STEP 15.1 (the prediction, the classes, the flag, the gate)

- **New code (task 15.3, chat, 2026-10-31):**
  - `scripts/09`: the switch `RUN_FIT` (w1 of task 15.2; `FALSE`); guards:
    `RUN_FIT` is TRUE or FALSE, `RUN_COVARIATES` = `TRUE` needs `RUN_FIT` =
    `TRUE`, the model file of the record must exist, and a run with
    `RUN_FIT` = `TRUE` must not write over it (same date). The paths of the
    covariate table and of the model file are set before STEP 14.2. STEP
    14.2 runs only with `RUN_FIT` = `TRUE`. STEP 14.3: check m1 reads the
    model file of the record; with `RUN_FIT` = `TRUE`, one more check of
    the coefficients of the fit of the run; the publish scan reads its six
    tables only (c1). STEP 15.1 (new): the steps 1–8 of its header.
  - `R/00_functions_sdm.R`: `SDM_PRED_FIELDS` and eight functions —
    `sdm_pred_values()`, `sdm_out_of_range()`, `sdm_rank_class()`,
    `sdm_class_ties()`, `sdm_gate_open()`, `sdm_pred_layer_checks()`,
    `sdm_pred_summary()`, `sdm_self_test_151()`. No earlier line changed.
  - No config change (since task 15.2); no new package.
- **Tests in the chat** (a made-up project; no project data; R 4.3.3,
  `maxnet` 0.1.4 built from the GitHub tag v0.1.4, `glmnet` 4.1.8, `terra`
  1.7.65, `sf` 1.0.15):
  - the Week-14 script on the made-up project: QA 133 of 133;
  - the new script, `RUN_FIT` = `FALSE`: QA 133 of 133, and STEP 15.1
    complete; class 5 = the top set of the sensitivity rule;
  - `RUN_FIT` = `TRUE`: QA 134 of 134 (the coefficient check passes);
  - a closed gate (the fold values of the Boyce index made negative): the
    three gate rows, then a stop; no layer;
  - the guards for a missing model file of the record and for
    `RUN_COVARIATES` = `TRUE` with `RUN_FIT` = `FALSE` stop the run;
  - four wrong rules put into the functions (a tie to the higher id; an
    off-by-one class; a value at a limit counted as outside; a gate of ≥)
    each make the hand-made case fail.
- **`maxnet` source at the tag v0.1.4** (commit `c2b9270`, read in task
  15.3): `maxnet()` sets `varmin` and `varmax` over all data rows (the
  presence rows, the background rows and the presence rows added to the
  background); `predict.maxnet()` clamps the covariates, then the
  features; link = features × coefficients + `alpha`; cloglog = 1 −
  exp(−exp(`entropy` + link)). This agrees with the master branch read on
  2026-10-25 and with Decision 25 point 2.
- **Run on the project machine** (console text sent 2026-11-01): guards 35
  of 35; the STEP-14.1 counts as before (outcome `planned_model`); STEP
  14.2 skipped; QA 133 of 133; STEP 15.1 as expected (18 of 18; the gate;
  6,969 cells; classes of 1,394 and 1,393 cells; 36 table rows). The
  values: Decision 25, "Result of STEP 15.1".
- **Outputs:** `data/processed/sdm_prediction_cell02.csv` (gitignored);
  `outputs/tables/tbl_16_sdm_prediction.csv` (new). Written again:
  `tbl_16_sdm_qa.csv` (the texts of three checks changed: m1, the six
  tables, (d)) and `tbl_16_sdm_counts.csv` (the same values).
- **Not committed.** The author commits the work of Week 15 at the end of
  the week (task 15.7); the split commit of tasks 15.1–15.2 was not made.
- **Docs:** Decision 25 "Result of STEP 15.1"; `data-dictionary.md` (two
  entries, two dated notes); `references.md` (a note on the `maxnet`
  source at the tag); `project-plan.md` (task 15.3 done); `handoff.md`.
  The header of `scripts/09` gets the line "Ran 2026-11-01" with the code
  of task 15.4.
- **Next:** task 15.4 — STEP 15.2 (the reserve check, the reserve table,
  the r2 rule and the z1 counts of Decision 25 point 9).

### 2026-10-31 — Week 15, task 15.2: process choices; Decision 25 point 9 (no code, no run)

- **Docs and config only.** No script, data layer or table changed; no run;
  no prediction.
- **Decision 25 point 9 (y1, z1), added before any result.** In task 15.2
  the chat found two ways in which the outputs of Decision 25 can link a
  reserve name to a presence or no-presence state (Decision 24 point 9 does
  not allow it): r2 with the reserve table and the median, and a reserve
  whose 1 km cells are all hatched or have no value. The author chose y1
  (r2 only if each count of the 2 × 2 table is 3 or more) and z1 (a QA
  check that stops the script if a reserve of these kinds exists), and to
  record them as point 9 of Decision 25.
- **Process choices of task 15.2 (author, 2026-10-31; each as the chat
  recommended).** Write a choice with the task, for example "w1 of task
  15.2".
  - **w1 — the run switch `RUN_FIT`** in `scripts/09`, now `FALSE`.
    - `FALSE`: STEP 14.2 is skipped: no fit, no STEP-14.2 table and no
      model file are written. STEP 14.3 and the Week-15 STEPs read
      `SDM_PRED_MODEL_FILE`. STEP 14.3 check m1 becomes "the model file of
      the record is on disk" (other dated model files are counted only).
    - `TRUE`: STEP 14.2 runs as before, and STEP 14.3 also checks that the
      coefficients of the new fit are those of the record file (within
      `SDM_QA_REL_TOL`); otherwise the script stops.
    - The objects that STEP 14.3 takes from STEP 14.2 (the paths of the
      covariate table and of the model file) are set before STEP 14.2.
  - **l1 — the prediction layer** is `data/processed/sdm_prediction_cell02.csv`
    (gitignored): one row per model cell with `id`, `value` (cloglog),
    `rank`, `class` and `out_of_range`. No geometry; no presence or
    background field. Written, then read back and checked. The figures
    join it to `sdm_grid_cell02_7755.gpkg`.
  - **n1 — the reserve table** is
    `outputs/tables/tbl_17_reserve_suitability.csv` (publishable; a new
    number, as `tbl_03`). Check s1 of STEP 14.3 does not change: no
    `tbl_16` table holds a reserve name.
  - **c1 — the scans.** STEP 14.3 scans only its six tables (the list
    `need16`), not each `tbl_16` file. STEP 15.3 scans the Week-15 tables
    in the same run, after STEPs 15.1 and 15.2 write them, so no check
    enters one run late.
  - **t1 — the Week-15 tables** (with the author's yes to the class value
    ranges):
    - `tbl_16_sdm_prediction.csv` (STEP 15.1; columns `group`, `item`,
      `value`, `reading`): the gate; the minimum, median and maximum of the
      value; for each class its size and its lowest and highest value; the
      number of cells outside the training range, in total and for each
      covariate (below and above). The class value ranges are statistics
      in a table; the legend of `fig_04` still gives no value.
    - `tbl_16_sdm_reserve_check.csv` (STEP 15.2): r1 (ρ, n, p, the
      reading); r2 under point 9; the reserve counts (all, with a polygon,
      with a value, with a value and a density).
    - `tbl_16_sdm_pred_qa.csv` (STEP 15.3; `group`, `check`, `value`,
      `pass`).
  - **k1 — the columns of the reserve table:** `unit_id`, `unit_name`,
    `state`, `landscape_complex` (the roll-up of Decision 2, as in
    `tbl_15_occ_by_reserve.csv`), `cloglog_mean` (the reserve value),
    `cloglog_rank`, `density_2022`, `n_1km_cells_used`,
    `n_1km_cells_no_value`. Rows by `unit_id`; values at full precision
    (rounding only in figures and text); a tie in the rank gets the lowest
    rank number (`SDM_PUB_RANK_TIES` = `"min"`). *(The column names were
    set by the chat with k1; the author can change them before task
    15.4.)*
  - **e1 — the centre rule in code.** Main path: for each polygon, the
    centres of the complete-case 1 km cells in its bounding box, then
    `sf::st_intersects()` (an edge counts; the method of
    `occ_reserve_index()`, task 13.8). QA path: `terra::extract()` on the
    cell-id raster; the differences are counted, and the check passes at 0.
  - **p1 — the p-value of r1:** `stats::cor.test(method = "spearman", exact
    = FALSE)` in each case (`SDM_RESERVE_P_EXACT` = `FALSE`). With the R
    default, the method changes with the data (exact with no ties,
    approximate with ties), and `density_2022` can have ties.
  - **q1 — the QA (STEP 15.3)** has its own table. A hand-made case first.
    A second path that calls no function of STEPs 15.1–15.2: the
    prediction again by hand from the model file (the features, the
    clamping of the covariates and of the features, link = features ×
    coefficients + alpha, cloglog = 1 − exp(−exp(entropy + link))); the
    classes again by other code; the reserve values again by the QA path
    of e1; r1 again. Also: no presence or background cell is flagged (true
    by construction); the z1 count is 0; the publish checks of the
    Week-15 tables. The table is written first; then a FALSE stops the
    script.
- **Not forks (fixed by the plan, or implementation):** STEPs 15.1, 15.2
  and 15.3 come after STEP 14.3, in the same model-outcome block; STEP 14.3
  runs in each run. The gate reads the row `mean` of `tbl_16_sdm_cv.csv`;
  at 0 or below, the script stops before the layer is written. STEP 15.2
  finds the presence cells again from the obscured layer (STEP 14.2 can be
  skipped). The out-of-range comparisons are exact (the fit used the same
  CSV). r1 uses the reserves with a value and a `density_2022` that is not
  `NA`; a real zero counts. No new package; the console gives counts and
  statistics only.
- **Config:** `SDM_PUB_R2_MIN_N` (point 9), `SDM_PUB_RANK_TIES` (k1),
  `SDM_RESERVE_P_EXACT` (p1). No other value changed.
- **Other docs:** this file (Decision 25 point 9 and its links; the
  status); `project-plan.md` (task 15.2 done; dated notes on tasks
  15.3–15.5); `naming-conventions.md` §6 (the Week-15 slugs, `tbl_17`);
  `handoff.md`. `scripts/09` is not changed: its header gets the choices
  with the code of task 15.3.
- **Next:** the split point — the commit of tasks 15.1–15.2 (`analysis:`
  for `R/00_config.R`, `docs:` for the docs). Then task 15.3 (STEP 15.1).
  *(2026-11-01: the commit was not made; the author commits at the end of
  the week.)*

### 2026-10-31 — Week 15, task 15.1: Decision 25 recorded (no prediction)

- **Entry state:** Week 14 committed (`30a512d`, "Week 14 complete").
- **Docs and config only.** No script, data layer or table changed; no run.
  No prediction was written to a file or computed.
- **Decision 25** (the prediction and its published form): forks a1, b2,
  c1 with n5, d1, e1, f3 (two figures; the legend label; the hatch on
  both), t1, h1. f3 and its two-figure form are not the chat's
  recommendation (f1; one PNG with two panels). The author answered fork
  g: no prediction, covariate table or grid was looked at in a map viewer,
  and no console value outside the documents is remembered.
- **A gap in Decision 24 point 9,** found by the chat at the start of the
  task: point 9 did not say which 1 km cells are "inside" a polygon, or
  what value a 1 km cell gets when its 0.2° cell is not a model cell. Fork
  h raised it before any reserve value; h1 is recorded as a reading of
  point 9 (Decision 25 point 8). The text of Decision 24 does not change.
- **A conflict raised before the record:** f3 adds a figure of the cloglog
  value, and the reasons for c1 and e1 are against a reading of that value
  as a probability. The author chose the legend label and the caption item
  of Decision 25 point 6, and the hatch on both figures.
- **The number of classes:** at the author's request, the chat looked for
  a source for the number. None fixes it for a suitability map; the
  cartography texts give a range of 3 to 7 (Decision 25, "Reason and
  sources"). The author chose n5.
- **The author's answer "n5, 22."** was read as n5 and the label of point
  2 of the chat's question (not a value). The chat said so in its reply.
- **A correction of the fork text:** d1 said that the figure reads a table
  of cell id → class + flag. With f3, the figure also needs the cloglog
  value, so Decision 25 point 4 puts the value in the prediction layer
  (still no presence or background field).
- **Pending items:** "[Week 15] Prediction and publication of the
  suitability surface" closed; "[Week 18] Published path layer" is now
  "[Week 18] Published layers" (it includes the suitability surface).
- **Config:** a new block "Stage 3: prediction and publication (Decision
  25)" in `R/00_config.R` (`SDM_PRED_*`, `SDM_PUB_*`,
  `SDM_RESERVE_CELL_RULE`, `SDM_RESERVE_NONMODEL`). No other value
  changed.
- **Other docs:** the status and §5.4 (a dated note) of this file;
  `references.md` (a new section, "Prediction and publication (Decision
  25)"); `naming-conventions.md` §6 (`fig_04` and `fig_05` reserved);
  `project-plan.md` (task 15.1 done; dated notes on tasks 15.2–15.5, on
  the Week-16 row and on the pitfalls); `handoff.md`. "Limitations" is
  updated in task 15.6, after the run.
- **Next:** task 15.2 — the process choices (the use of the named model
  file and STEP 14.3 check m1; the number of the reserve table and the
  scan of STEP 14.3; the STEP numbers, the slugs and the layer name).

### 2026-10-25 — Week 14 complete: task 14.7 (docs close, the Week-15 plan, a cleanup of two docs)

- **Docs only.** No rule, value, script, data layer or table changed; no
  run.
- **Cleanup (author request, 2026-10-25: this file and the handoff were
  too long).**
  - **This file:** the 39 change-log entries of Weeks 3–13 (2026-09-11 to
    2026-10-18, about 135 KB) moved word for word to a new file,
    `docs/methodology-changelog-archive.md`. Here stay an index of them and
    the results of the closed stages, copied with no change (the last
    entry below the Week-14 entries). The status, §5.4 and §5.5 are written
    again with their dated notes in the text. The Decision log, the pending
    items and the Limitations are not shortened.
  - **`handoff.md`:** written again for the weeks that follow. Removed:
    the weekly log of Weeks 0–13, the "kept for reference" state of Weeks
    10–13, the output lists by week, and the gotchas of closed one-time
    work (git history keeps them; the change log here and its archive hold
    the record of each week). Kept: the fixed context,
    the ways of working, the Week-14 state, the files that later weeks
    read, the results of each stage, the open items, the references to
    verify, the pending Decisions and the gotchas that apply to later work.
- **"Limitations":** seven Week-14 items at the end of the section.
- **Week 14 against proposal question 3 (a record, not text for the
  site):** "Where is habitat suitable for tigers across India, and does
  modelled suitability agree with where reserves are?" — a model is fitted
  at the 0.2° grain (Decisions 23 and 24), and the value for the gate is
  above 0 (mean test Boyce index 0.668). No prediction surface exists yet;
  the second part of the question is the reserve check of Week 15
  (Decision 24 point 9).
- **`project-plan.md`:** Week 14 complete (task 14.8, the commit, by the
  author before the Week-15 chat); the rows of Weeks 15 and 16 written
  again; the **Week-15 task breakdown** (a draft; a plan, not a Decision):
  Decision 25 (the prediction and its published form) first, then the
  process choices, the prediction and the gate, the reserve check, the QA,
  the docs and the commit; the Gi* Decision moves to Week 16 in the draft.
- **Pending items:** dated notes on "[Week 15–16] Gi* settings" (Week 16
  in the draft) and "[Week 15] Prediction and publication" (Decision 25,
  task 15.1).
- **Other docs:** `proposal.md` §8 (a dated note), `README.md` (the status
  and the Stack row), `handoff.md` (written again).
- **Next:** the commit of Week 14 (task 14.8, by the author), then Week 15,
  task 15.1 — Decision 25, before any prediction surface is written or
  seen.

### 2026-10-25 — Week 14, task 14.6 complete: STEP 14.3 (QA of Decisions 23 and 24)

- **Process choices of task 14.6 (all as the chat recommended):**
  - c1 — a second path for the main numbers: the `sdm_qa_*` functions do
    not call the `sdm_*` functions of STEPs 14.1 and 14.2 (as c1 of task
    13.7);
  - m1 — the model file of this run (the path that `save_model()` gives);
    other dated model files are counted, and do not fail a check;
  - h1 — the hand-made cases of STEPs 14.1 to 14.3 are rows of the table,
    with a new hand-made case of the QA functions (`sdm_self_test_143()`,
    15 checks);
  - p1 — the publish checks: (a) no position or cell column, and each
    number column has a known name; (b) no value is a cell id of the grid;
    (c) no file with "tiger" in its name under `outputs/`; (d) the model
    file and the covariate table are under `data/processed/`, and
    `.gitignore` holds `data/processed/**`;
  - s1 — the small-count rule of Decision 22 point 9 is for counts by
    reserve. The QA checks that no `tbl_16` table holds a reserve column or
    a reserve name; a presence count of 1 or 2 by fold or by run is
    allowed, and the smallest presence count is in the value of the check.
  - Rejected: c2 (checks of the tables only), m2 (a failure on a second
    model file), m3 (a model file name with no date), h2 (no new hand-made
    case), p2 (checks (a) and (c) only), s2 (a failure on any presence
    count of 1 or 2).
- **Fixed by the Decisions and the plan (not forks):** the checks of
  Decision 23 "Consequences" (the iNaturalist key and the uncertainty of
  each presence record, the iNaturalist key of each background record, the
  check of point 7, no 0.2° cell or position in a `tbl_16` table, no tiger
  file under `outputs/`) and of Decision 24 "Consequences" (the hand-made
  cases, the check of point 11, no position column). As STEP 13.5 of
  `scripts/08`: the step reads files only, runs in each run after STEP
  14.2, writes `tbl_16_sdm_qa.csv` (group, check, value, pass) first, and
  then a `FALSE` stops the script.
- **The checks (133):**

  | Group | Checks | Content |
  |---|---|---|
  | test case | 57 | The hand-made cases of STEP 14.1 (19), STEP 14.2 (23) and STEP 14.3 (15) |
  | presence | 6 | The iNaturalist key; an uncertainty of 25,000 m or more; 0 records of the Facebook dataset (e1); each point in the 0.2° cell of its stored corner (after a projection to EPSG:4326); the records and the cells counted again |
  | background | 6 | The iNaturalist key; 0 Facebook records; the corner check; the two parts; the cells counted again; the counted cells give the locked outcome |
  | grid | 5 | The cell-id raster on the grid of the stack; the cell counts; the complete-case cells; the model flag; the covariate table against the grid |
  | covariates | 19 | Each column of the covariate table again by `terra::zonal()` on the cell-id raster (6,969 cells); the statistics and the z1 counts of `tbl_16_sdm_covariates.csv`; the kept set by the rule again; r of the 36 pairs by `cor()` |
  | model | 11 | The file of this run; the names of its parts; the check of point 11 with a second walker; the settings against the tables; `maxnet` 0.1.4; K and AICc of the selected model again from the file; the AICc table and the selection rule again; the training AUC again (Wilcoxon) |
  | cv | 7 | The rows; the test cells against the counted cells; training + test; the 2° blocks counted again; the mean and SD rows; AUCdiff; the ranges |
  | sensitivity | 4 | The rows; the bias run against the main model; the window run counted again, with the limits of Decision 23; the labels from ρ and the share |
  | publish | 18 | Checks (a) and (b) for each of the six tables of STEPs 14.1–14.2; (c); (d) two checks; s1; check (b) on the QA table before it is written |

- **Code:** `R/00_functions_sdm.R` — 12 new functions:
  `sdm_qa_corner_fail()`, `sdm_qa_key()`, `sdm_qa_zonal()`,
  `sdm_qa_diff()`, `sdm_qa_kept()`, `sdm_qa_aicc()`, `sdm_qa_select()`,
  `sdm_qa_auc()`, `sdm_qa_largest_part()`, `sdm_qa_id_hits()`,
  `sdm_qa_reserve_hits()`, `sdm_self_test_143()`. `R/00_config.R` — a block
  "Stage 3: QA of the model (task 14.6)" with two check tolerances,
  `SDM_QA_REL_TOL` (1e-9, relative) and `SDM_QA_DEG_TOL` (1e-7°); they are
  tolerances of checks, not values of the analysis (as
  `LCP_VALIDATE_TOL_REL`). `scripts/09` — STEP 14.3 and two input paths
  (`reserves_in`, `gitignore_in`). No new package.
- **Tests in the chat (made-up records only, rule d1):** the hand-made
  case passed (15 of 15). On the made-up project of task 14.5, 133 of 133
  checks passed. Eight faults were made on purpose, and the QA found each:
  a covariate value changed by 1e-6; a `cell_id` column with a real id; a
  reserve name in a table; a part of the model object with the length of
  the data rows; a Facebook record; a wrong stored corner; a `.gitignore`
  without `data/processed/**`; a tiger file under `outputs/`. With the
  faults removed, all checks passed again.
- **The run (project machine, 2026-10-25, `RUN_GRID` and `RUN_COVARIATES`
  `FALSE`):** STEP 14.2 gave the same console values as the run of task
  14.5 (`lq`, multiplier 1; mean test Boyce 0.668, test AUC 0.749, OR10
  0.165; both sensitivity runs "robust") and wrote the model file of
  2026-10-25 again (by w1). STEP 14.3: the hand-made cases 19, 23 and 15
  of 15; **QA 133 of 133 checks pass**; 0.2 minutes. The value of each
  check (a count, or the largest relative difference of the second path)
  is in `tbl_16_sdm_qa.csv`; this record does not repeat them.
- **Decision 23 point 7 (e1):** 0 records of the Facebook dataset in the
  presences and in the background.
- **`git status --short` after the run:** the list after task 14.5, plus
  `outputs/tables/tbl_16_sdm_qa.csv`; nothing under `data/`.
- **Estimates of the chat against the run:** 90–110 checks estimated, 133
  made (the hand-made rows alone are 57); 1–2 minutes estimated for STEP
  14.3, 0.2 minutes on the project machine. The delivery text said "10 new
  `sdm_qa_*` functions"; there are 11 (and `sdm_self_test_143()`).
- **Other docs:** the status; Decision 23 point 7 and Decision 24 "Result
  of the run" (dated notes); `project-plan.md`; `data-dictionary.md`
  (`tbl_16_sdm_qa.csv`); `naming-conventions.md` §6 (`sdm_qa`); the
  handoff.

### 2026-10-25 — Week 14, task 14.5 complete: STEP 14.2 (covariates, AICc, the main model, cross-validation, sensitivity runs)

- **Process choices of task 14.5 (all as the chat recommended):**
  - q1 — the covariate table of the model cells,
    `data/processed/sdm_covariates_cell02.csv` (gitignored; no presence or
    background flag), with the switch `RUN_COVARIATES`;
  - t1 — five `tbl_16` tables: `sdm_covariates`, `sdm_covariate_cor`,
    `sdm_aicc`, `sdm_cv`, `sdm_sensitivity` (`sdm_qa` stays reserved for
    task 14.6);
  - y1 — own code for the Boyce index and the AUC (no new package for
    them);
  - h1 — a hand-made case first (`sdm_self_test_142()`, 23 checks; a
    failure stops the script);
  - w1 — one switch, `RUN_COVARIATES`; the 19 fits run in each run.
  - Rejected: q2 (compute in each run, write nothing), t2 (one long
    table), y2 (`ecospat` and an AUC package), h2 (the hand-made cases in
    task 14.6 only), w2 (a second switch for the fits).
- **Implementation points of Decision 24** (the chat's eight points; the
  author: "Eight points look good"):
  1. The denominator of a share is all complete-case 1 km cells of the
     model cell, water included.
  2. Each fold model uses the selected feature classes and multiplier.
     `addsamplestobackground = TRUE` works on the training cells only. The
     test background is the background cells of the test blocks; the test
     presence cells are not added to it.
  3. The Boyce index: the window is 1/10 of the range of the predictions
     over the 6,969 model cells, at 100 points; P/E = the share of the test
     presence cells in the window ÷ the share of the model cells in the
     window; a window with no model cell is dropped, and no other value is
     removed; the index is the Spearman correlation of P/E and the window
     centre. (`ecospat` also removes repeated P/E values by default;
     Hirzel et al. 2006 does not.)
  4. OR10: the 10th percentile is the R default quantile (type 7).
  5. Training AUC: the 104 presence cells against the 1,486 background
     cells.
  6. Top 20 %: ceiling(0.2 × 6,969) = 1,394 cells, ordered by prediction
     from the highest; a tie goes to the lower cell id.
  7. The 2018–2022 run: its presence and background cells are counted on
     the model cells and the limits of Decision 23 are tested; with 25–79
     presence cells it uses `lq` with the selected multiplier; if it fails
     a limit, the table gives the counts and "not run".
  8. The settlement run: `settl_mean` is in the model formula as the other
     covariates are; the collinearity rule does not apply to it; at
     prediction it is set to its median over the model cells.
  - **In the code, not in the eight points:** "within 2" of point 4 is
    ΔAICc < 2; if two models have the same K and the same AICc, the first
    in the grid order is selected; the predictions are clamped (the
    `predict.maxnet()` default). In the run, no other model has a ΔAICc
    below 9.42, so the first two readings do not change the result.
- **The tie rule of the Boyce index (point 3), given to the author before
  the run.** On made-up values, the chat computed the index with the rule
  and with the successive repeated P/E values removed (the
  `ecospat.boyce()` default, `rm.duplicate = TRUE`):

  | Made-up case | Point 3 (repeats kept) | Successive repeats removed |
  |---|---|---|
  | Presences in the top 15 % of the range only | 0.654 | 0.981 |
  | Presences spread over the top 50 % | 0.861 | 0.406 |
  | Presence density rises with the value | 1.000 | 1.000 |

  So the rule changes the value in both directions, and a Boyce value of
  this project cannot be compared directly with a value from
  `ecospat.boyce()` at its default. The chat gave the option to change
  point 3 before the run (d2); the author ran with point 3 as accepted.
- **As built against the text of t1:** t1 said that the correlation table
  shows whether a candidate is kept. As built, `kept` is in
  `tbl_16_sdm_covariates.csv`, and `tbl_16_sdm_covariate_cor.csv` has
  `above_limit` for each pair. `tbl_16_sdm_cv.csv` also has the blocks,
  the test background cells, the training presence cells, the status and
  the training AUC of each fold, and a row `main`.
- **Code:** `R/00_functions_sdm.R` — 16 new functions (`sdm_covariates()`,
  `sdm_select_covariates()`, `sdm_aicc_value()`, `sdm_fit()`,
  `sdm_predict()`, `sdm_aicc_grid()`, `sdm_select_aicc()`, `sdm_auc()`,
  `sdm_boyce()`, `sdm_or10()`, `sdm_block_id()`, `sdm_fold_blocks()`,
  `sdm_cv()`, `sdm_compare()`, `sdm_object_ok()`, `sdm_self_test_142()`);
  `scripts/09` STEP 14.2 and the switch `RUN_COVARIATES`.
- **Tests in the chat (made-up records only, rule d1):** R 4.3.3, `maxnet`
  0.1.4 (installed from its source) and `glmnet` 4.1.8. The hand-made
  case passed (23 of 23). A made-up project of 1,037 model cells, 90
  presence cells and 1,000 background cells: a first run with `RUN_GRID`
  and `RUN_COVARIATES` `TRUE` and a second with both `FALSE` gave the same
  AICc table; two stop paths were tested (no covariate table with
  `RUN_COVARIATES = FALSE`; a covariate table with one model cell
  missing). Two faults were found and fixed before delivery: two expected
  values of the Boyce test cases were wrong for the tie rule of point 3
  (the test cases were changed, not the function), and a console heading
  had missing spaces.
- **The run (project machine, 2026-10-25, `RUN_GRID = FALSE`,
  `RUN_COVARIATES = TRUE`):** Decision 24, "Result of the run". STEP 14.2
  took 0.2 minutes (the text of w1 guessed 1–3 minutes).
- **`renv::snapshot()` after the run:** seven packages added to
  `renv.lock` — `maxnet` 0.1.4, `glmnet` 5.0, `foreach` 1.5.2,
  `iterators` 1.0.14, `RcppEigen` 0.3.4.0.2, `shape` 1.4.6.1, `survival`
  3.8-3. The chat's tests used `glmnet` 4.1.8; the project-machine run is
  the record.
- **Script after the run:** `RUN_COVARIATES <- FALSE` in `scripts/09`,
  with a dated note; a run note of STEP 14.2 in the header; the closing
  console line no longer asks for `renv::snapshot()`.
- **Outputs:** `data/processed/sdm_covariates_cell02.csv` (6,969 rows) and
  `data/processed/tiger_sdm_maxnet_cell02_20261025.rds` (both
  gitignored); `outputs/tables/tbl_16_sdm_covariates.csv` (10 rows),
  `tbl_16_sdm_covariate_cor.csv` (36), `tbl_16_sdm_aicc.csv` (12),
  `tbl_16_sdm_cv.csv` (8), `tbl_16_sdm_sensitivity.csv` (2) — statistics
  only.
- **`git status --short` after the run:** nothing under `data/`. Nothing of
  Week 14 is committed yet (the split point of the plan was not used), so
  the list holds the files of tasks 14.1 to 14.5. The chat's list of
  expected changes assumed that tasks 14.1–14.4 were committed; that was
  wrong.
- **Facts for task 14.7 (Limitations; not a reading):**
  - the terrain is in the model as `elev_mean` only;
  - the selected multiplier is the lowest value of the grid; no value
    below 1 was tested;
  - the mean OR10 is 0.165; by its definition, OR10 is about 0.10 when the
    test presence cells have the distribution of the training presence
    cells;
  - fold 3 has the lowest Boyce index (0.362) and test AUC (0.655), and
    the highest AUCdiff (0.177);
  - the Boyce values use the tie rule of point 3 (the table above).
- **Other docs:** §5.4 and the status (dated notes); Decision 24 ("Result
  of the run"); the pending item "[Week 15] Prediction and publication"
  (dated note); `project-plan.md`; `data-dictionary.md`;
  `naming-conventions.md` §6; `references.md` (the `ecospat.boyce` help
  page; the locked `maxnet` version); the handoff.

### 2026-10-25 — Week 14, task 14.3: Decision 24 recorded (no covariate summary, no model)

- **Decision 24** (the settings of the planned model) recorded after the
  count of task 14.4 (process choice o2) and before any covariate summary,
  correlation, model or prediction. The chat raised eleven forks with one
  recommended option each; the author chose c1, z1, k1, f3, b1 (b2 as a
  sensitivity run), a1, v1, g2, r3, s3, m1 — each as recommended.
- **Found during the research (facts for the Decision):**
  - The `maxnet` code (`maxnet.R`): with `addsamplestobackground = T`, a
    presence row that is not in the background is added to it; the
    background rows get a weight of 100; the object holds the
    coefficients and summary statistics (`samplemeans`, the minimum and
    maximum of each covariate and feature), not the data rows.
  - ENMeval computes AICc with the raw output scaled to a sum of 1 over the
    study area, K = the non-zero coefficients, and no value when K exceeds
    n.
  - The fork text said "eight covariates"; there are nine candidates
    (slope and TRI were counted as one). Decision 24 point 1 says so.
- **`R/00_config.R`:** a new block "Stage 3: model settings (Decision 24)"
  with the `SDM_*` settings of the Decision. No other value changes.
- **Pending items:** "[Week 14] Model Decisions that Decision 21 names"
  and "[Week 14] Terrain variables in the SDM" closed. New: "[Week 15–16]
  Gi* settings" (point (6) of the closed item) and "[Week 15] Prediction
  and publication of the suitability surface".
- **§5.4** and the status: dated notes.
- **Other docs:** `project-plan.md` (task 14.3 done; dated notes on tasks
  14.5–14.7 and the rows of Weeks 15–16); `references.md` (a new section
  "Model settings (Decision 24)"); `naming-conventions.md` §6 (the model
  file under `data/processed/`); the handoff.
- **Not done in this task:** no covariate summary, no correlation, no
  model, no code.

### 2026-10-25 — Week 14, task 14.4 complete: STEP 14.1 (the 0.2° cells and the count) — outcome `planned_model`

- **Process choices of task 14.4 (as the chat recommended):** k1 — the grid
  `sdm_grid_cell02_7755.gpkg` and the 1 km cell-id raster
  `sdm_cellid_1km_7755.tif` under `data/processed/` (gitignored), with no
  presence or background flag, and the switch `RUN_GRID`; h1 — a hand-made
  case first. By o2, task 14.4 ran before task 14.3 (Decision 24).
- **Code:** `R/00_functions_sdm.R` — `sdm_cell_id()`, `sdm_centre_cells()`,
  `sdm_cell_polygons()`, `sdm_build_grid()`, `sdm_cellid_rast()`,
  `sdm_outcome()`, `sdm_count_cells()`, `sdm_self_test()`;
  `scripts/09` STEP 14.1. The chat tested the code on made-up records only
  (rule d1); one fault was found there and fixed before delivery (a
  polygon ring did not close in floating point).
- **The run (project machine, 2026-10-25, `RUN_GRID = TRUE`):** the
  hand-made case 19 of 19; the guards 35 of 35; 7,450 cells with
  complete-case centres, 6,969 model cells; 104 presence cells (none
  removed by the 50 % rule); 1,486 background cells (part (a) 800, part (b)
  1,200 on model cells); **outcome `planned_model`** (Decision 23,
  "Outcome of points 4 and 6"). `tbl_16_sdm_counts.csv` written (21 rows).
- **Config and script after the run:** `SDM_GRAIN_OUTCOME <-
  "planned_model"`; `RUN_GRID <- FALSE` in `scripts/09`.
- **Facts for Decision 24 (seen):** the counts above; 18 of the 104
  presence cells hold no background record (`maxnet` adds a presence to
  the background by default); the default feature classes at 104
  presences are `lqph`.
- **Other docs:** §5.4 and the status (dated notes); the pending model item
  (dated note); `proposal.md` §8 (the outcome); `project-plan.md`;
  `data-dictionary.md` (the grid, the cell-id raster, `tbl_16_sdm_counts`);
  `naming-conventions.md` §6 (`tbl_16`); the handoff.

### 2026-10-25 — Week 14, task 14.2 complete: process choices, the iNaturalist background, `scripts/09` header and guards

- **Process choices (not numbered; all as the chat recommended):** s1 — one
  script for Weeks 14–16, `scripts/09_model_suitability.R`, one STEP block
  per task; f1 — the functions in a new file, `R/00_functions_sdm.R`; w2 —
  `scripts/08` STEP 13.3 writes the background of Decision 23 r2; g1 — the
  model cells from the complete-case 1 km centres, converted to longitude
  and latitude and given their 0.2° cell by the record rule, with the
  polygon area in EPSG:7755; t1 — `tbl_16_sdm_counts.csv` (task 14.4) and
  `tbl_16_sdm_qa.csv` (task 14.6); l1 — the outcome lock
  `SDM_GRAIN_OUTCOME` (`NA` until task 14.4); r1 — no run switch in task
  14.2. **The order (o2):** the count of task 14.4 comes before Decision 24
  (task 14.3); the covariate summaries and the fit come after it.
- **`scripts/08` (w2):** STEP 13.3 also writes
  `data/processed/effort_background_inat_cell02_7755.gpkg` (gitignored), with
  the 0.2° cell of the GBIF coordinates of each record; guard 2c checks the
  four `SDM_*` values that it uses. `RUN_CLEANING` was `TRUE` for one run,
  then `FALSE` again.
- **The run (project machine, 2026-10-25), `RUN_CLEANING = TRUE`,
  `RUN_SURFACES = FALSE`:**
  - STEPs 13.1–13.3, 13.5 and 13.6 ran. Each Week-13 count is the same
    again: the entry state (tiger 4,606; background 39,057), the attrition,
    the sets (tiger 45 / 17, 300 / 44, 884 / 104; background 20,905 /
    4,554, 23,901 / 5,512, 6,082 / 417, 7,029 / 825), the dataset check
    (6 hits, all cleared) and the counts per reserve.
  - **The new layer:** 16,806 records — part `obscured` 7,029 (the
    obscured background), part `uncert` 9,777. 9,777 is 7,238 + 2,539, the
    two counts of the iNaturalist row of the background dataset check.
  - QA: **172 of 172** checks pass (Week 13: 171). The new check is the
    publish check of `tbl_15_occ_by_reserve.csv`, added in task 13.8. It
    could run only in a run after the table was written, so this run is
    the first with it.
  - `git status --short`: of the tables, only `tbl_15_occ_qa.csv` changed —
    the new row, and the file count of the check "no file with 'tiger' in
    its name under outputs/" (55 → 56; `tbl_15_occ_by_reserve.csv` is the
    56th file). **Each other `tbl_15` table is the same as the committed
    version:** Week 13 gives the same result twice.
- **`scripts/09_model_suitability.R` (new):** the header (the process
  choices and the planned STEPs) and 35 guards: the `SDM_*` block, EPSG:7755,
  the inputs, the fields and CRS of the three layers, the counts of
  `tbl_15_occ_sets.csv`, the `uncert` part against the clean background, and
  the complete-case count of the stack against `tbl_10`. **35 of 35 pass**
  on the project machine; no result is printed.
- **`R/00_functions_sdm.R` (new):** `sdm_check_config()`,
  `sdm_cell_index()`, `sdm_n_cells()`, `sdm_read_fields()`,
  `sdm_run_guards()`. The chat tested them on made-up records only (rule
  d1).
- **`R/00_config.R`:** `SDM_GRAIN_OUTCOME <- NA_character_` (l1).
- **`maxnet`:** `renv::install("maxnet")` gave version 0.1.4.
  `renv::snapshot()` said that the lock file is up to date: renv records a
  package only when a script loads it, and the `scripts/00a` list is a text
  vector. `maxnet` goes into `renv.lock` with the fit STEP (task 14.5).
- **New facts (counts of records, from the console):** the iNaturalist
  entry state of the background has 21,083 records; 2,299 have no
  uncertainty value, and 1,535 have an uncertainty above 5 km and below
  25 km (in no part of the background; Decision 23, "Limitations").
- **Not done in this task:** no count of 0.2° cells; no model.

### 2026-10-25 — Week 14, task 14.1: Decision 23 recorded (no count, no model)

- **Decision 23** (model at a coarser grain) recorded before any count of
  presence or background cells at a coarser grain. The chat raised nine
  forks on 2026-10-18, with one recommended option each; the author chose
  a2, b3, v1, c1, r2, s1, m1, e1, f2 on 2026-10-25. f2 is not the chat's
  recommendation (f1). For e, the chat said that there is nothing to
  choose with b3; e1 is recorded as a check (Decision 23 point 7).
- **Found during the research (facts for the Decision):**
  - The iNaturalist source code puts the public point of an obscured
    record in the same fixed 0.2° cell as the true point. This confirms
    the cell rule of Decision 21 point 4, which was an inference.
  - The pending item "Target-group scope" said that rodents are not
    observed by the methods that record tigers. 5,377 of the 6,361 rodent
    records of the 5 km background are squirrels, which visitors
    photograph.
  - The Phase-1 Gi* used the tiger records (1,411 points, band 50 km;
    Phase-1 final report §3.3).
  - `maxnet` on CRAN is version 0.1.4; by default it adds each presence to
    the background (`addsamplestobackground = T`).
- **`R/00_config.R`:** a new block "Stage 3: model at a coarser grain
  (Decision 23)" with 18 `SDM_*` settings, after the `KDE_*` block; a dated
  comment on the Gi* line of the `KDE_*` block. No other value changes. The
  chat parsed and sourced the file in R 4.3.3 (with `here::here()` replaced
  by `file.path()` in a test copy); the first `source()` on the project
  machine is the check.
- **§5.4** written again; **§5.5** and the status get dated notes.
- **Pending items:** "[Week 13–14 → Week 14] Target-group scope" closed
  (s1). Dated notes on "[Week 14] Model Decisions that Decision 21 names"
  (points (1), (3), (7) closed; (2), (4), (5) to Decision 24; the Gi*
  settings to a numbered Decision in Week 15 or 16), on "Terrain variables
  in the SDM" (to Decision 24) and on "SDM-based resistance" (the grain is
  0.2°).
- **Other docs:** `proposal.md` §8 (an entry); `project-plan.md` (task 14.1
  done, "Changes from Decision 23", dated notes); `references.md` (a new
  section "Model at a coarser grain (Decision 23)"); the handoff.
- **Not done in this task:** no count at a coarser grain, no code in
  `scripts/09`, no model.

### Weeks 3–13 (2026-09-11 to 2026-10-18): archived entries and the results of the closed stages

The 39 change-log entries of Weeks 3–13 are in
`docs/methodology-changelog-archive.md`, word for word (moved on
2026-10-25, task 14.7). A reference to "the change log" of those weeks
points there. The results below are copied from those entries with no
change, because the write-up of Weeks 17–20 needs them.

**Stage 1 — Growth (from the entry "Week 7 complete", 2026-09-20):**

**Reconciliation (task 7.6, verified).** The landscape total, the state total,
and the per-reserve `na.rm` sum agree for every pop round and for `change_abs`:
pop_2014 = 1586, pop_2018 = 1958, pop_2022 = 2257, change_abs = +651;
n_measured = 53. Landscape picture: Central India +282 (+59.7%), Shivalik-Gangetic
+239 (+58.9%), Western Ghats +108 (+19.8%), North-East Hills +22 (+13.2%),
Sundarbans `NA`.

**Stage 2 — Connectivity (from the entry "Week 12 complete", 2026-10-10):**

- **Stage 2 against proposal question 2 (a summary of the record; it is not
  narrative text).** The question has four parts:

  | Part of question 2 | What was built | Result on the baseline surface | Read it with |
  |---|---|---|---|
  | "Where are the likely movement corridors between reserves?" | Least-cost paths between neighbour reserves, edge to edge, on a resistance surface of land cover × human pressure, with roads as barriers (Decisions 14–18) | 106 pairs: 97 paths and 9 contiguous pairs; 85 pairs are in the network. Cost median 577.3 resistance-km | A path is a modelled line with no width, not a corridor and not observed movement. Some routes differ from documented corridors (Limitations, "Least-cost routes…"). The share of path length inside the NTCA corridor polygons has a median of 0.064; the paths cross 31 of the 59 corridors. No path leaves India |
  | "Which reserves are connectivity linchpins?" | A graph of the in-network pairs; betweenness inside each connected set; `linchpin` = rank 1 to 3 in the set (Decision 19) | 47 nodes from 56 reserves; 73 edges; 3 sets (33, 8 and 6 nodes). 8 linchpin nodes: Madhav, Guru Ghasidas-Tamor Pingla, Sanjay Dubri; the Bandipur block, Bhadra, Parambikulam + Anamalai; Pakke + Nameri, Orang. 12 cut nodes; 13 bridges | 7 of the 8 are linchpins on all four surfaces. Madhav is a linchpin only with the cross-group link Sariska–Rajaji in the graph. The number 3 is a judgement value; in a set of 6 or 8 nodes it is a large share |
  | "…and which are isolated?" | `isolated` = degree 0; graded columns `pendant` and `cheapest_link_rkm` (Decision 19) | No node is isolated by the rule. 6 pendant nodes: Valmiki, Sundarbans, Dampa, Sahyadri, Kalakad-Mundanthurai, Biligiri Ranganatha Temple | The network has no cost threshold: each pair inside 315 km that passes the through-reserve rule is a link. Some links have no support in the literature. Two reserves are not in the network (no boundary polygon) |
  | "Where do corridors cross major roads?" | Crossings of the in-network paths with barrier roads (OpenStreetMap motorway to secondary); crossings at most 5 km apart are one site; a pinch point is a site on a bridge edge or a site that two or more edges use (Decision 20) | 556 crossings on 74 of 76 paths; 365 sites; 200 pinch points — tier 1: 3, tier 2: 98, tier 3: 99. Published at a 10 km grid cell with state and district (`tbl_03b`, `fig_03`) | The answer is for modelled lines, not for corridors. "Pinch point" is a position in the network; it is not a measure of the effect of a road, and it is not the pinch point of circuit-theory mapping. No traffic data. The label separates little (Limitations) |

- **The Stage-2 variant labels, together** (each by a rule fixed before its
  result):

  | Result | gHM multiplier (`noghm`) | Road value (`road15`, `road50`) |
  |---|---|---|
  | Path routes and cost ranks (Decision 18) | robust | robust |
  | Network sets, betweenness, linchpins (Decision 19) | robust | robust |
  | Pinch points (Decision 20) | **sensitive** (site overlap 0.520; limit 2/3) | robust (0.866 and 0.820) |

  The routes and the node ranks stay when the human-pressure multiplier is
  removed; the places where the paths meet barrier roads do not. A write-up
  that names a pinch point must give the third row.
- **What Stage 2 does not give.** A corridor width or a current-flow map
  (circuit theory; pending, after Stage 3). A resistance surface from the
  SDM (pending, after Stage 3). Links across the national border. Traffic
  volume or road-kill risk. A test against telemetry or genetic data (not
  public); the three literature checks are descriptive.

**Week 13 against proposal questions 3 and 4 (from the entry "Week 13
complete", 2026-10-18):**

- **Week 13 against proposal questions 3 and 4 (a record, not text for
  the site):**
  - Question 3 (suitability): no 1 km model (Decision 21 point 8; 17
    cells). Decision 23 (Week 14) decides between no model and a model at
    a coarser grain.
  - Question 4 (effort): the effort, tiger-record and settlement surfaces
    exist (Decision 22), and the counts per reserve are in
    `tbl_15_occ_by_reserve.csv` with no comparison rule. Gi*, a ratio of
    the tiger and effort surfaces and a comparison rule are not built;
    Week 14 decides them (Decisions 23 and 24).

**Index of the archived entries (newest first):**

| Date | Entry |
|---|---|
| 2026-10-18 | Week 13 complete: task 13.9 (docs close) and the Week-14 plan (no code) |
| 2026-10-18 | Week 13, task 13.8 complete: STEP 13.6 (clean records per reserve) |
| 2026-10-18 | Week 13, task 13.7 complete: STEP 13.5 (QA of Decisions 21 and 22) |
| 2026-10-18 | Week 13, task 13.6 complete: STEP 13.4 (density surfaces) |
| 2026-10-17 | Week 13, task 13.5: Decision 22 recorded (no surface, no count) |
| 2026-10-17 | Doc fix pass (Week 13, before task 13.5) |
| 2026-10-17 | Week 13, task 13.4 complete: STEP 13.3 (background), dataset check, target-group scope; split point |
| 2026-10-17 | Week 13, task 13.3 complete: zoo read, STEP 13.2 (tiger records), dataset check, outcome of point 8 |
| 2026-10-11 | Week 13, task 13.2 complete: script, names stage, counts stage; Decision 21 Amendments 1 and 2 |
| 2026-10-11 | Week 13, task 13.1: Decision 21 recorded (no code, no count) |
| 2026-10-10 | Week 12 committed and pushed; Week-13 plan added (no code) |
| 2026-10-10 | Week 12 complete: task 12.10 (note file, Limitations, Stage-2 summary, docs close) |
| 2026-10-10 | Week 12 (in progress): task 12.9 (literature check of the pinch points) |
| 2026-10-10 | Week 12 (in progress): task 12.8 (STEP 12.7 figure `fig_03`) |
| 2026-10-10 | Week 12 (in progress): task 12.7 (STEP 12.6 publishable tables) |
| 2026-10-10 | Week 12 (in progress): task 12.6 (STEP 12.5 pinch-point QA) |
| 2026-10-10 | Week 12 (in progress): task 12.5 (STEP 12.4 variants and the Decision-20 comparison) |
| 2026-10-10 | Week 12 (in progress): task 12.4 (STEP 12.3 sites and pinch points, baseline) |
| 2026-10-10 | Week 12 (in progress): task 12.3 (STEP 12.2 road crossings of the baseline paths) |
| 2026-10-10 | Week 12 (in progress): task 12.2 (process choices; STEP 12.1 barrier-road cells) |
| 2026-10-10 | Week 12, task 12.1: Decision 20 recorded (no code, no crossing) |
| 2026-10-04 | Week 11 complete: tasks 11.2–11.7 (network graph, metrics, variants, QA, literature check, docs) |
| 2026-10-03 | Week 11, task 11.1: Decision 19 recorded (no code, no metric) |
| 2026-10-03 | Text fix before Week 11 (two stale statements) |
| 2026-10-03 | Week 10 complete: tasks 10.4–10.9 (pairs, baseline paths, validation, QA, variants, NTCA overlap, docs) |
| 2026-10-02 | Week 10 (in progress): tasks 10.1–10.3b |
| 2026-09-27 | Documentation fix pass (before Week 10) |
| 2026-09-26 | Week 9 (in progress): task 9.2 rule fixed; corridor layer |
| 2026-09-26 | Documentation fix pass (before Week 9) |
| 2026-09-20 | Week 8: covariate stack assembled (Stage 2 input; Decision 10) |
| 2026-09-20 | Week 7 complete: regional roll-up + growth figures (Stage 1 done) |
| 2026-09-13 | Week 5 complete: census joined, area overwritten, density built |
| 2026-09-13 | Week 5 task 5.1: reserve area source (Decision 8) |
| 2026-09-12 | 2006/2010 secondary table + reference sweep |
| 2026-09-12 | Week 4 prose sweep for table-missing reserves |
| 2026-09-12 | Week 4 census extraction + spot-check (tasks 4.4–4.6) |
| 2026-09-12 | Week 4 missing-year Decision (task 4.2) |
| 2026-09-12 | Week 4 census source location (task 4.1) |
| 2026-09-11 | Week 3 reserve boundary build (`scripts/02`) |

---

## Limitations

*(Carried forward and expanded as the analysis runs. Known at the outset:)*

- **Occurrence bias.** GBIF records concentrate near roads and park gates.
  Suitability and density outputs reflect effort as well as tiger presence. This
  is why the effort thread is a first-class part of the analysis, not a caveat.
- **Census cadence.** NTCA rounds are four years apart; within-period dynamics
  are not captured.
- **Population estimates, not counts — and not one figure type across rounds.**
  NTCA figures are estimates, not counts, and the estimate type changes over the
  series (see Decision 6). 2014, 2018 and 2022 give per-reserve **within-reserve
  SECR** estimates in a table; the point midpoint is used. 2006 and 2010 give no
  such table — reserve-anchored figures appear only in landscape-chapter prose,
  cover a subset of reserves, are **double-sampling** estimates over the reserve
  **plus surrounding occupied forest**, and are therefore not a like-for-like
  baseline for the SECR series. Handling is fixed in Decision 6.
- **Boundary basis (see Decision 4).** No open source holds legal
  tiger-reserve (core + buffer) extents. The chosen source (NTCA DSS KML) stores
  core national-park / sanctuary polygons, which in general under-state reserve
  area (as-built polygon/census ratio median 0.515, 56 reserves; *corrected
  2026-10-02 — earlier text said "near 0.58", but the data give 0.51 for the 55
  reserves before the split*). Geometry is therefore used for mapping and
  connectivity only. All area and density metrics use the official NTCA census
  total area, not the polygon geometry. 55 of 58 reserves match a KML polygon by
  name; each is built from its constituent PA(s) via a hand-reviewed crosswalk
  and dissolved to one polygon (10 reserves are multi-part). Amrabad gets its
  geometry from the state split (Decision 17, D1a), so 56 have geometry.
  Pilibhit and Dholpur-Karauli are kept as geometry-absent rows.
- **One KML polygon held two reserves (corrected 2026-10-02).** The KML
  polygon matched to Nagarjunsagar-Srisailam (`unit_id` 1; ~5,074 km² against a
  census total of 3,296 km², `poly_census_ratio` 1.54) is the undivided reserve:
  2,701 km² of it lies in Telangana, where Amrabad (`unit_id` 51) now is. The
  Week-3 text gave the cause as a coarse envelope of a fragmented sanctuary,
  and said the polygon did not overlap Amrabad because Amrabad's centre fell
  outside it. A published Amrabad point is the Amrabad village, which lies
  2.2 km outside the polygon; it is not the reserve centre (Decision 17). Since
  Decision 17 (D1a), `scripts/02` splits the polygon at the state boundary:
  Nagarjunsagar-Srisailam 2,372.7 km² (ratio 0.72), Amrabad 2,701.2 km² in 2
  polygons (ratio 1.03). Both parts keep the KML's coarse outline, and the
  state line (Natural Earth 1:10 m) is approximate. No census metric is
  affected: area and density are census-sourced.
- **Reserve area is the notified core+buffer total, not a GIS polygon
  (Decision 8).** No census report tabulates area, and ISFR-2021 Ch.4 carries a
  WII digitized-boundary area (a polygon area, 52 reserves) that diverges from the
  legal notified total by a median 5.2% and by >15% for 15 reserves (Bor -84%,
  Orang -84%, Palamau +75%, etc.). `area_km2` and `density_2022` use the notified
  total; ISFR is a cross-check only. Notified figures were consolidated from
  NTCA/state notifications (via the Wikipedia consolidation that cites them), not
  read from 58 individual notification PDFs — they pass national-total and ISFR
  cross-checks but carry that provenance caveat.
- **Resistance parameters are judgement calls.** Documented and justified, not
  ground-truthed against telemetry (which is not public).
- **Two reserves are not in the Stage-2 network (Decision 17, G1).** Pilibhit
  and Dholpur-Karauli have no geometry, so they have no paths and no network
  metrics. Pilibhit lies between Dudhwa and Corbett; Dholpur-Karauli is next to
  Ranthambore.
- **Least-cost routes can differ from documented corridors (author choice
  L1, 2026-10-03).** A least-cost path follows the resistance values, which
  are judgement calls (Decisions 14–16). Where the surface gives a high cost
  to river islands or to a narrow degraded link, the path can take a longer
  route than the corridor that tigers are documented to use. Two baseline
  cases: Nameri–Kaziranga and Kaziranga–Orang avoid the Brahmaputra islands,
  through which NTCA records connectivity (water value, Decision 14); and
  Bandhavgarh–Panna goes round the direct corridor that NTCA records (a
  ~30 km gap along the Ken and Midhassan). The validation shows these are true
  least-cost paths on the baseline surface. Sources: `references.md`,
  "Week-10 path extremes".
- **Paths stay inside India.** The resistance surfaces are `NA` on every cell
  outside India, so no least-cost path can cross Nepal, Bhutan, Bangladesh or
  Myanmar. Transboundary links (for example Valmiki–Chitwan, Manas–Royal Manas,
  the Sundarbans) are not represented, and a reserve on the border can appear
  more isolated than it is.
- **The network comes from geometry rules, with no cost threshold (Decisions
  17 and 19).** A pair is a link if it passes the adjacency and 315 km rules
  and P3; its cost is only the weight. Some links have no support in the
  literature, or the literature describes a barrier there: Orang–Dampa (a
  305 km gap, the only link of Dampa; no source found); Anamalai–
  Srivilliputhur-Megamalai (connection along Kerala is described as
  non-existent); Periyar–Kalakad-Mundanthurai (the Shencottah gap; the cost
  is low, 98.8 resistance-km); Sariska–Rajaji (the only north–central link;
  the populations are genetically distinct). By the rule no reserve is
  "isolated": each reserve has a pair inside 315 km. The graded columns
  (`pendant`, `cheapest_link_rkm`) and the threshold scan carry that
  information. Sources: `references.md`, "Week-11 network".
- **Linchpin labels are from shortest-path betweenness (Decision 19).** One
  route for each node pair; all node pairs of a set count the same at any
  distance; P3 gives betweenness to a reserve that lies between two others;
  the numbers 3, 0.9 and 2/3 are judgement values. Two labels depend on a
  choice: **Madhav** is rank 1 only with the cross-group link Sariska–Rajaji
  in the graph (`cross_group_dependent`; rank 5 without it), and no source
  was found that gives Madhav a high centrality; **Sanjay Dubri** is not a
  linchpin on `noghm` and `road50` (not stable). Current-flow centrality, the
  measure of Dutta et al. (2016), was not built.
- **Nodes follow the contiguity rule of Decision 17 (author choice g1,
  2026-10-04).** Contiguous means a shared footprint cell. Guru Ghasidas-Tamor
  Pingla and Sanjay Dubri are described as contiguous in the sources, but the
  KML polygons are 1.59 km apart, so they are two nodes — and both are
  baseline linchpins (ranks 2 and 3 of set 1). Biligiri Ranganatha Temple is
  named in the sources as part of the Bandipur block, but it is 10.1 km from
  Sathyamangalam, so it is a separate, pendant node. The KML polygons are
  national-park and sanctuary outlines (see "Boundary basis"), so a gap
  between two polygons does not show a gap between two notified reserves. The rule was fixed
  before the paths and was not changed after the results.
- **Block members share one value.** The metrics table has one row per
  reserve (56) but the values are per node (47). The 8 linchpin nodes are 13
  reserve rows. Count by `node_id`.
- **A pinch point is a position in the network, not a measure of the effect
  of a road (Decision 20).** A pinch point is a site where a barrier road
  meets a modelled path that is a bridge edge, or that two or more edges
  share. The rule uses the graph of Decision 19 and nothing more: no traffic
  volume, no road width, no record of animals on roads. It is not the pinch
  point of circuit-theory mapping (a narrow part of a corridor with high
  current flow); a least-cost path has no width. The tiers give no order
  inside a tier, and the road class is a description only.
- **The pinch-point label separates little.** 200 of the 365 baseline sites
  (54.8 %) are pinch points. Each crossing on a bridge edge is a pinch
  point, so the 13 bridge edges give 101 of them, and Sariska–Rajaji alone
  gives 21. Tier 1 is the only short list (3 sites). The count of pinch
  points on the edges of a node (`tbl_03`) follows the number and the length
  of its edges; it is not an order of nodes.
- **The pinch points are sensitive to the gHM multiplier (Decision 20 point
  6).** Without the multiplier (`noghm`) the site overlap is 0.520, below
  the limit of 2/3; the road variants give 0.866 and 0.820. 98 of the 200
  baseline pinch points have a variant pinch point within 5 km on all three
  variants; 3 have one on none (`n_variants_near`). The path routes
  (Decision 18) and the network (Decision 19) were robust on the same
  variants, and Decision 20 named a robust result as the more likely one;
  that forecast was wrong.
- **A road inside a node has no crossing.** A path goes from the edge of one
  node to the edge of another; no path is modelled inside a node or between
  the parts of one reserve. NH 766 through Bandipur has had a night traffic
  ban for years, and it is not in the tables: Bandipur, Nagarhole, Mudumalai
  and Sathyamangalam are one node. The same applies to the road between the
  two parts of Nawegaon-Nagzira.
- **A documented crossing place can be a crossing that is not a pinch
  point.** NH-44 at Pench (Maharashtra) has monitored crossing structures
  that tigers use (Saxena & Habib 2022). The paths in Nagpur district have
  road crossings on three links (`tbl_14_road_crossings.csv`); none is a
  pinch point, because one edge uses each and no edge there is a bridge.
  The full list of crossings is `tbl_14_road_crossings.csv`, not `tbl_03b`.
- **Pinch points on links without literature support.** 33 of the 200 pinch
  points are on sites whose edges all have `lit_flag` (Orang–Dampa,
  Anamalai–Srivilliputhur-Megamalai, Periyar–Kalakad-Mundanthurai,
  Sariska–Rajaji). The path Sariska–Rajaji has 35 crossings, 7 of them in
  Delhi, and the site with the longest span (22.6 km): a least-cost path
  through a city shows how weak this geometry-rule link is. Two of the three
  tier-1 pinch points are on a site that Orang–Dampa uses.
- **Roads are the OpenStreetMap class only.** The road layer holds two
  fields, the OSM id and the class. It has no road name, no traffic volume,
  and no tag for a bridge, a tunnel or a crossing structure: a road on a
  viaduct is a barrier cell like any other. A pinch point thus cannot be
  matched to a named road. Class tagging in OSM is not the same in all
  states (Decision 15), and a road that was built or planned after the
  extract is not in the layer.
- **Published position: a 10 km cell; state and district from two layers.**
  A crossing is one or more 1 km cells; the tables and the figure give the
  10 km cell (Decision 20 point 7). The state is from Natural Earth and the
  district from the DataMeet Census-2011 layer, so a few rows have a state
  and a district that do not agree at a border (for example a Haryana state
  with a Delhi district), and a district made after 2011 has its 2011 name.
- **The literature check of the pinch points is at the level of link and
  district, and its sources are news reports.** No source confirms a tier-1
  pinch point as a known tiger crossing place. 6 of the 21 groups have no
  source. Each group had one or two searches. Sources: `references.md`,
  "Week-12 pinch points".
- **`fig_03` at national scale.** Marks in the same 10 km cell or in
  adjacent cells overlap: the 200 pinch points are in 194 cells, and the 3
  tier-1 pinch points show as 2 marks. Tier 3 is small and pale by author
  choice. The thin lines of the links that are not bridges are faint. The
  title, the subtitle and the caption are draft text.

*(Week 13, added 2026-10-18 at the Week-13 close. Decisions 21 and 22 each
keep their own list of limitations; the items below are the ones that a
reader of the Stage-3 result needs.)*

- **Few clean tiger records, from few sources (Decision 21).** Of the 4,606
  GBIF tiger records inside India, 300 pass the rule (the 5 km set, 44
  cells of 1 km). 45 of them have an uncertainty of 1 km or less (the 1 km
  set, 17 cells), below the minimum of 25 cells for a 1 km model (Decision
  21 point 8: `no_1km_model`). One dataset, "Bengal Tiger (Panthera
  tigris) Sighting based on Photographs from Facebook in India", gives 273
  of the 300 records; its GBIF entry does not say how a position was given
  to a photograph. The 5 km set has records in 10 of the 56 reserve
  polygons, the 1 km set in 6. The clean records show where tigers were
  recorded and published on GBIF, not where tigers are, and a presence
  cell is not a count of tigers.
- **The uncertainty rule removes most records, and it trusts the
  publisher.** 2,912 tiger records have an uncertainty above 5 km and 313
  have no value. All 1,842 iNaturalist tiger records have an uncertainty of
  25 km or more (obscured positions). The value comes from the observer or
  the publisher: a small value can be wrong (one background publisher
  replaced 0 m with 30 m or 100 m), and a record with no value can be
  precise. The dataset check (Decision 21, Amendment 2) reads the GBIF
  description of a dataset, not its records.
- **The obscured set is not a 1 km presence.** 884 iNaturalist records in
  104 cells of 0.2°. A record goes into the set by inference (the dataset
  and the uncertainty value); GBIF has no field for an obscured position.
  Two random points in one 0.2° cell are about 10 km apart on average. No
  obscured background is kept (Decision 21 point 4), so the set has no
  background of the same rule.
- **The tiger records and the background do not have the same observers
  or the same years.** Most mammal records pass the uncertainty rule; the
  iNaturalist tiger records do not. 268 of the 300 records of the tiger
  5 km set are from 2018–2022. 5,355 of the 6,082 records of the matched
  1 km background are from 2006–2017, and 4,829 of the 6,082 come from two
  Valparai and Anamalai datasets. The matched set shows the observer
  difference; it does not remove it. The window is 17 years (2006–2022);
  the covariates are from 2021 and 2022.
- **The rule cannot find each wrong record.** The centroids are the
  polygon centroids of this project, not the points of a gazetteer. The
  OpenStreetMap zoo layer is not complete (coverage for India not known),
  so a captive animal at a place with no zoo tag stays. A material sample
  can be from a captive or a dead animal. The species identification and
  the datum are not checked. Decision 21, "Limitations", gives the full
  list.
- **The largest group of the tiger 1 km set is outside the reserve
  polygons.** The 18 records of the 1 km set from 2018–2022 are in one cell
  (`tbl_15_occ_window_counts.csv`). Each reserve row of
  `tbl_15_occ_by_reserve.csv` has fewer than 18 records of that set, so the
  cell is outside all reserve polygons. The cause is not known; none of
  these was checked: a buffer zone, a captive or rescue site with no zoo
  tag, one position given to many photographs. With the cell as the unit
  (Decision 22 point 3), the cell counts 1 in the surfaces.
- **The effort surface shows records, not search effort (Decision 22).**
  It shows where mammal records are, not where people looked: a survey
  with no record leaves no trace. iNaturalist gives 21,083 of the 39,057
  background records of the entry state; the cell unit makes the weight of
  one source smaller and does not remove it. The windows have 5, 7 and 5
  years, and the counts are not divided by the years. A change between the
  windows (background 5 km set: 623, 2,304 and 3,569 cells) mixes a change
  of effort with the growth of the recording platforms.
- **The tiger-record surface describes 44 cells.** One dataset gives 273
  of its 300 records, and 26 of its 44 cells have a record of 2018–2022.
  It is not a suitability surface, and it is not published.
- **The surfaces depend on the kernel choices.** 20 km is the Phase-1
  radius, not a value tested on these data. Against the 20 km surfaces,
  the Spearman rank correlation is 0.79–0.80 at 10 km and 0.90–0.91 at
  30 km (`tbl_15_kde_radius_compare.csv`), so the order of the cells
  changes with the radius. The edge correction assumes that the rate
  outside the window is the rate inside it; at 20 km, 8,843 window cells
  have less than half of the kernel mass inside the window.
- **The settlement surface uses OpenStreetMap cities and towns.** The
  layer holds about 58 % of the Census-2011 towns (a rough comparison), and
  its coverage by region is not known.
- **"In a reserve" means inside the KML polygon (task 13.8).** The
  polygons are national-park and sanctuary outlines (polygon/census ratio
  median 0.515), so a record in a buffer zone counts as outside. A position
  of the 5 km sets can be up to 5 km from the true position, so a record
  near a polygon edge can be on the wrong side of it. Pilibhit and
  Dholpur-Karauli have no polygon, and their counts are `NA`.
- **Reserve polygons overlap.** 6 pairs of polygons overlap, 20.7 km² in
  total (the largest: Bandipur–Sathyamangalam, 10.9 km²). By author choice
  o1 a record in two polygons counts in each, so the reserve rows add up
  to more than the records inside: 13 background records (all in the
  Parambikulam–Anamalai overlap) count two times. The reserve layer is not
  changed; the Stage-2 results use it.
  *(2026-11-21, d1 of task 18.1: no fix.)* All six pairs are contiguous
  pairs of Decision 17 (gap 0, cost 0, no path), and the two reserves of
  each pair are in one node of Decision 19. The two reserves of each pair
  have the same landscape complex. A 1 km cell in an overlap counts in the
  values of both reserves in `tbl_17_reserve_suitability.csv` (the centre
  rule), and a 0.2° cell can be a cell of both reserves in Decision 27.
  No source gives the legal line between the two reserves: the polygons
  are the core protected-area outlines (Decision 4).
- **Small tiger counts are suppressed.** In `tbl_15_occ_by_reserve.csv` a
  tiger count of 1 or 2 is `<3` (Decision 22 point 9). A reader cannot add
  the tiger columns. The number of tiger records inside all reserve
  polygons is not published, because it would give the sum of the
  suppressed counts.

*(Week 14, added 2026-10-25 at the Week-14 close. Decisions 23 and 24 each
keep their own list of limitations; the items below are the ones that a
reader of the Stage-3 result needs. The prediction and the reserve check
come in Week 15.)*

- **A model at about 20 km, on obscured records (Decision 23).** A
  presence cell is a 0.2° cell (about 450 km²) with one or more obscured
  iNaturalist tiger records: 104 cells. The true position of a record is
  in its cell, and not known in it. A tiger uses a part of a cell; a cell
  summary does not show which part. All presences and all background
  records are from one platform.
- **The terrain is in the model as elevation only.** The collinearity rule
  (Decision 24 point 3) removed slope and TRI (each |r| > 0.7 with
  elevation, which comes first in the fixed order) and the crop share. The
  six covariates are the mean of gHM, elevation and distance to road and
  the shares of forest, open natural and built land. The land cover is of
  2021 and gHM of 2022; the records are of 2006–2022.
- **A simple model, at the edge of the grid.** AICc selected `lq` with
  multiplier 1 (10 coefficients), and no other model was within 2. The
  multiplier is the lowest value of the grid; no value below 1 was tested.
- **What the evaluation says.** Over 5 folds of 2° blocks: a mean test
  Boyce index of 0.668 (SD 0.177; fold 3: 0.362) and a mean test AUC of
  0.749 (fold 3: 0.655). The mean OR10 is 0.165; by its definition, OR10 is
  about 0.10 when the test presence cells have the distribution of the
  training presence cells. The AUC compares presence cells with background
  cells, not with absences. The block size is a judgement value; the range
  of spatial autocorrelation was not estimated.
- **The Boyce values are not the `ecospat.boyce()` default.**
  Implementation point 3 of Decision 24 keeps repeated P/E values;
  `ecospat.boyce()` removes successive repeats by default. On made-up
  values the two rules give different values in both directions (change
  log, task 14.5). A published Boyce value says which rule it uses.
- **The background is records, not search effort.** It shows where mammal
  records are on iNaturalist; 18 of the 104 presence cells have no
  background record (`maxnet` adds them to the background).
- **Two sensitivity runs only.** Both are "robust": the settlement bias
  covariate (ρ 0.988) and the records of 2018–2022 only (71 presence cells;
  ρ 0.991). The grain, the cover rule and the covariate list were not
  tested.

*(Week 15, added 2026-11-01 at the Week-15 close. Decision 25 keeps its
own list of limitations; the items below are the ones that a reader of the
prediction and the reserve check needs.)*

- **Relative suitability, not a probability of presence (Decision 25).**
  Presence–background data need one more datum, such as the prevalence, for
  an absolute probability of presence. The five classes have equal counts
  by construction: class 5 is the top 20 % of the model cells of India,
  not "suitable land" in an absolute sense, and the map gives no share of
  suitable land.
- **One value for each 0.2° cell.** A 1 km cell takes the value of its 0.2°
  cell. A small reserve takes its value from one or two 0.2° cells (for
  example Veerangana Durgavati, 24 1 km cells; Orang, 71; Bor, 80), and
  reserves near each other share cells.
- **Cells outside the training range.** 32 of the 6,969 model cells (gHM
  below the minimum: 20; elevation below the minimum: 5, above the maximum:
  1; the open share above the maximum: 7). Their values are clamped; the
  figures hatch them. One reserve value uses such cells: Mukundara Hills,
  19 of its 316 1 km cells. By the author's choice m1 (task 15.6), the
  reserve table does not show this; the figures show the hatch. The flag
  uses each covariate alone and does not show a new combination of values.
- **Reserves at the coast and the border lose cells.** 1,564 complete-case
  1 km cells of 6 reserves are in 0.2° cells that are not model cells, and
  are left out of the reserve value: Dudhwa 28 % of its cells, Namdapha
  26 %, Valmiki 26 %, Sundarbans 25 %, Manas 9.5 %, Buxa 2.5 %.
- **r1 "agrees", with its limits (Decision 24 point 9).** ρ = 0.379 over 51
  reserves, p = 0.006. The census density is per notified total area,
  while the polygon is the core protected-area outline (Decisions 4 and 8).
  r1 is partly linked to the presences: a reserve with many tigers
  probably has many visitors and records. Five reserves with a value have
  no 2022 density and are not in r1 (among them the Sundarbans, which has
  the highest reserve value). The reading is the rule of Decision 24; it is
  not a test of the model at the scale of a reserve.
- **r2 is not published (Decision 25 point 9).** 55 of the 56 reserves with
  a value are above the median of the model cells, so a count of the
  2 × 2 table is below 3. The question of r2 (does the model rate the
  reserves with no presence cell as suitable?) has no published answer.
- **The reserve values are high as a group.** 55 of 56 are above the
  median of the model cells (0.2898); the lowest is Kamlang (0.180). The
  effort caveat (proposal §7) applies: tiger photographs are probably taken
  where visitors go, mostly in reserves, and the mammal background may not
  correct all of that effort (not tested).
- **Static figures only, so far.** No layer that a reader can zoom or
  download before the rule of the pending item "Published layers" (Week
  19 since 2026-11-07; *corrected 2026-11-14: the text said "the Week-18
  rule"*).

*(Week 16, added 2026-11-07 at the Week-16 close. Decision 26 keeps its
own list of limitations; the items below are the ones that a reader of the
Gi\* and the figures needs.)*

- **A `hot` cell is a cluster of cells with records (Decision 26).** The
  value of a cell is 0 or 1: a cell with one record and a cell with 500
  records count the same. A `hot` cell is not a cluster of tigers, and an
  effort `hot` cell is not a cluster of search effort.
- **The absence of `cold` cells at 50 km depends on the band.** At 50 km
  no cell of an effort Gi\* is `cold`; at the 75 km QA band, 1,408 cells of
  `effort_inat` are `cold`. A text must not read it as records everywhere.
  The tiger Gi\* cannot show a `cold` cell (Decision 26 point 6).
- **The band changes the `hot` cells.** 39 % of the `hot` cells of
  `effort_inat` stay `hot` with the queen neighbours, and 96 % with the
  75 km band. 50 km and the minimum of 8 neighbours are judgement values.
- **The test assumes random relabelling over the model cells.** A
  large-scale trend in effort can make many cells significant, and the
  windows overlap, so the tests are dependent (Decision 26,
  "Limitations").
- **The tiger-against-effort comparison is a count, not a test.** 85 of
  the 200 `hot` cells of the obscured set and 20 of the 52 of the 5 km set
  are also effort `hot` cells. A cell that is not effort `hot` can still
  have much effort. The 5 km set is in effect one dataset (273 of 300
  records), and 28 of its 52 `hot` cells are outside the reserve polygons
  (rule L1); the cause is not known.
- **The figure text is a draft, and it is in the image.** The titles, the
  subtitles and the captions of `fig_04`–`fig_06` are drafts of the chat,
  drawn in the PNG files; an edit needs a change of `scripts/09` and a new
  run. In `fig_06`, the grey of `not_significant` and the state fill are
  near in colour (the smallest difference of the colour-vision simulation,
  CIE76 15.2). The state lines are from Natural Earth (approximate).
- **No Gi\* layer and no suitability layer is published** before the rule
  of the pending item "Published layers" (Week 19).

*(Week 17, added 2026-11-15 at the Week-17 close. Decision 27 keeps its
own list of limitations; the items below are the ones that a reader of the
SDM-based check needs.)*

- **Two models, and no movement data (Decision 27).** "Agrees",
  "differs", "robust" and "sensitive" compare the SDM-based surface with
  the Stage-2 surface, or one transform with the other, by judgement
  values (Decision 18; 2/3). No telemetry, genetic or road-kill data
  checks either surface.
- **The SDM-based paths differ from the Stage-2 paths (point 7).** 46 of
  the 94 compared pairs are material (route 29, cost rank 25); the ρ of
  the path costs is 0.758. The two surfaces have different inputs (land
  cover, gHM and roads at 1 km; the rank of the suitability at 0.2°), so
  "differs" does not show which surface is nearer to tiger movement.
- **The result depends on the transform (the variant is "sensitive").**
  `negexp8` against `main`: 29 of 94 pairs material, ρ 0.887. No value of
  c is known for tigers.
- **The pair rule of Decision 17 differs from the effective resistance
  (point 8).** On `main`, 51 of the 106 pairs of Decision 17 are among
  the 106 pairs with the lowest effective resistance (share 0.481; the
  limit is 2/3). For 54 of the 56 reserves, the partner of lowest
  effective resistance is a pair of Decision 17. The check uses one model
  surface. The Stage-2 network (Decision 19) does not change.
- **The phase-2 paths are not corridors.** Phase 2 has a path for each
  pair of the 56 reserves, also for pairs across India (median 1,418 km on
  `main`, up to 3,784 km). They give counts and lengths only (point 8).
- **The grain is 0.2°.** A path runs through cell centres about 20 km
  apart and cannot show a corridor narrower than a cell. 12 of the 106
  pairs of Decision 17 share a model cell, so they have no SDM-based path
  and are out of the comparison of point 7.
- **The current shows the pairs as well as the surface.** Each pair adds
  1 A, so a reserve with more pairs sends more current. The share of a
  Stage-2 path inside the top 20 % of the cells by current is partly a
  result of the method (LS1).
- **The effort caveat applies.** The input is the rank of a relative
  suitability from presence and background records. Most presences are in
  reserves, so a low resistance in a reserve partly shows where people
  record tigers.
- **The figure text is a draft, and it is in the image.** The titles, the
  subtitles and the captions of `fig_07` and `fig_08` are drafts of the
  chat, drawn in the PNG files; an edit needs a change of `scripts/10`
  (STEP 17.3) and a new run. The "Sources" line is the line of `fig_04`.
  It names the inputs of the Stage-2 surface (WorldCover, gHM and
  OpenStreetMap; checked 2026-11-21, c3 of task 18.1). It does not name
  the NTCA and Natural Earth, which are in the "outlines" sentence of the
  caption. The text of the "Sources" lines is a part of Decision 28 (b).
- **No layer of Decision 27 is published** (the surfaces, the currents,
  the paths) before the rule of the pending item "Published layers" (Week
  19).

*(Week 18, added 2026-11-21 at the Week-18 close: the story site, Decision
28.)*

- **The skeleton is public with draft text.** With d1 each push that
  changes `site/**` deploys the site. Since 2026-11-21 the live site shows
  the PNG stand-ins with their drawn draft text (titles, subtitles,
  captions), draft alt texts, draft headings and titles, and placeholders
  for the author's text.
- **Text in an image.** A stand-in carries its text in the image: a
  screen reader cannot read it, the site search cannot find it, and on a
  narrow screen it becomes very small. The alt texts are short drafts (f2).
- **Links point to `main`.** A link to a CSV file or a doc shows the file
  of the branch `main` at the time of reading, not at the time of the
  deploy.
- **A copy is a second copy.** `site/figures/` and `site/tables/` repeat
  committed outputs, so `scripts/11_build_site.R` must run again after an
  output changes. The QA (STEP 18.2) checks the MD5 of each figure copy;
  for a table it checks the rows, the columns, the first column and the
  marks `<3`, not each cell.
- **The Quarto version is pinned** (1.10.18). A later version needs a new
  local render and QA before the pin changes.
- **The layout in a wide window.** The text column starts near the middle,
  with an empty area at the left (`page-layout: full` with `toc: true`); a
  layout item for Week 20.
  *(2026-11-29, ly1 of task 20.6: `grid: body-width: 1200px` in
  `site/_quarto.yml`; the empty area at the left is 26 px up to a window of
  1440 px and 193 px at 1920 px. The text lines are longer: the Story page,
  which has no TOC, is up to 1,535 px wide.)*
- **The HTML comments of the pages are public.** Quarto keeps them in the
  rendered HTML (the skeleton notes and the draft marks); the `.qmd`
  files are public in the repository too.
