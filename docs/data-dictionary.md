# Data Dictionary

Every field in every processed layer. Filled in as layers are built. Field
naming rules are in `docs/naming-conventions.md`.

---

## boundary_reserves_all_7755.gpkg  *(Week 3 — built)*

Built by `scripts/02_prepare_boundaries.R` from the NTCA DSS KML (Decision 4).
Each reserve is built from its constituent protected-area polygon(s) named in
`data/raw/ntca/reserve_pa_crosswalk.csv`, then dissolved to one geometry per
`unit_id`. Geometry is the core-PA polygon and is used for **mapping and
connectivity only**. Area comes from the census, not the polygon.

**Overlaps (found 2026-10-18, task 13.8):** 6 pairs of reserve polygons
overlap, 20.7 km² in total — Bandipur–Sathyamangalam 10.921 km²,
Parambikulam–Anamalai 5.530, Periyar–Srivilliputhur-Megamalai 3.007,
Manas–Buxa 0.851, Pakke–Nameri 0.335, Bandipur–Mudumalai 0.091. A point can
therefore be in two reserves. Probably the KML outlines of neighbouring
protected areas overlap at their shared edge (not verified). Not changed in
Week 13 (open item).

**Coverage (as built 2026-10-02):** 56 of 58 reserves have geometry: 55 from
their own KML polygons, and Amrabad from the state split (Decision 17, D1a —
`scripts/02` STEP 4b splits the Nagarjunsagar-Srisailam polygon at the Andhra
Pradesh–Telangana boundary: 2,372.7 km² stays `unit_id` 1, 2,701.2 km² in 2
polygons becomes Amrabad, `unit_id` 51). 2 reserves have no polygon (Pilibhit,
Dholpur-Karauli) and are written as geometry-absent rows
(`geometry_present = FALSE`) so the census still joins. *(Weeks 3–9: 55 with
geometry, 3 absent.)*

**Build note (why this is not a simple 55/58 name match):** the KML holds 705
national-park / sanctuary polygons, not tiger-reserve entities. A tiger reserve
is built from one or more constituent PAs (for example Corbett = Corbett NP +
Sonanadi WLS). The match is on standardised **name + state** together, because
name alone is not unique (two "Pench", two "Rajiv Gandhi"). See the change log
in `docs/methodology.md`.

| Field | Type | Meaning |
|---|---|---|
| `unit_id` | integer | Stable reserve ID (primary join key). Stored as **real** in the GeoPackage (R reads it as double); compare it as a number or convert with `as.integer()` |
| `unit_name` | character | Reserve display name |
| `unit_name_std` | character | Standardised name (lower-case, PA-type words and punctuation removed) for cross-source joins |
| `state` | character | State name |
| `landscape_complex` | character | One of `LANDSCAPE_COMPLEXES` |
| `area_km2` | numeric | Reserve area (core+buffer), km². **Provisional in Week 3** — see `area_provisional`. **Not** derived from the polygon geometry (Decision 4) |
| `area_provisional` | logical | `TRUE` in this layer for all 58: it keeps the Week-3 placeholder. The Week-5 overwrite from the NTCA census is written to `stats_reserve_census_7755.gpkg` (`scripts/03`), where it is `FALSE`. The values are equal (Week 5 changed none) |
| `area_source` | character | Provenance of `area_km2`. This layer: `wikipedia_ntca_2022_PLACEHOLDER`. The stats layer: `ntca_notification` |
| `n_parts` | integer | Number of KML PA polygons dissolved into this reserve (0 for geometry-absent reserves). A state-split part keeps its parent's count |
| `match_status` | character | Crosswalk match class: `matched`, `multi` (2+ constituent PAs), `review` (hand-check), `gap` (no KML geometry), or `state_split` (a part of a KML polygon split at a state boundary — Decision 17, D1a; `BOUNDARY_SPLIT_STATUS`; units 1 and 51) |
| `geometry_present` | logical | `TRUE` if the reserve has geometry; `FALSE` for the 2 gaps (3 before 2026-10-02) |
| `source` | character | Boundary geometry source: `ntca` (KML) |
| `poly_km2` | numeric | QA only. Area of the KML polygon geometry, km². `NA` for geometry-absent reserves |
| `poly_census_ratio` | numeric | QA only. `poly_km2 / area_km2`. Expected below 1 (the core-PA polygon under-states the legal total). A value above ~1.1 flags a coarse/over-extended source polygon — geometry is for mapping only, so no census metric is affected. `NA` for geometry-absent reserves |

**QA columns (`poly_km2`, `poly_census_ratio`) are diagnostics, not analysis
inputs.** They make the Decision-4 area gap visible per reserve. As built
(2026-10-02, 56 reserves), the polygon/census ratio has a median of 0.515; the
highest is Amrabad (1.03). *(Corrected 2026-10-02: earlier text said "median
near 0.58"; the data give 0.51 for the 55 reserves before the split.)* Before
the split, Nagarjunsagar-Srisailam had ratio 1.54 because its KML polygon held
the undivided reserve, Amrabad included (Decision 17). See
`docs/methodology.md` (change log + limitations).

## Diagnostic layer — boundary_kml_unattributed_7755.gpkg  *(Week 3, interim)*

The 156 unnamed KML placemarks (no `DESIG`, no `Corridor` field). They are
spatial duplicates of the named PA polygons and are **not** reserve inputs. Kept
for inspection so nothing is silently dropped.

| Field | Type | Meaning |
|---|---|---|
| `kml_row` | integer | Row index within the unattributed set |
| `note` | character | Fixed note: duplicate of a named PA; not a reserve input |

## boundary_states_7755.gpkg  *(Week 3 — built)*

India state polygons (Natural Earth admin-1), reprojected to EPSG:7755. 36
features. Fields are the Natural Earth admin-1 attributes as supplied.

## boundary_corridors_7755.gpkg  *(Week 9 — built, task 9.2a)*

The 59 NTCA corridor **polygons** from the DSS KML (Decision 4), written by
`scripts/02_prepare_boundaries.R` STEP 6. They are the KML placemarks with a
`Corridor` field and no `DESIG` field. Set aside in Week 3; written from Week 9
for the connectivity track (Decision 11 relevance check; Week-10 least-cost
paths). They are corridor polygons, not centrelines, and not reserve inputs.

| Field | Type | Meaning |
|---|---|---|
| `corridor_id` | integer | Row number in KML order (stable while the KML is unchanged) |
| `kml_name` | character | Placemark `<name>`; `NA` where blank (the Week-3 KML inspection found the corridor placemarks have a blank name) |
| `corridor_label` | character | KML SimpleData `Corridor` field as written; `NA` where blank. No name is invented |
| `state` | character | KML SimpleData `state_name`; `NA` where blank |
| `source` | character | `ntca` |

## census_reserve_long.csv  *(Week 4 — entry format; raw)*

The census figures are **entered in long format**, one row per (reserve, census
round), then pivoted to the wide `stats_reserve_census_7755.gpkg` on join in
Week 5 (Decision 6 fixes the series to 2014/2018/2022; Decision 7 fixes missing
handling). Long entry keeps provenance per figure and makes `NA` handling
explicit. Stored under `data/raw/ntca/`. Field naming: `pop` is unsuffixed here
because the year is its own column; the `pop_<year>` suffix rule
(naming-conventions §5) applies to the wide layer after the pivot.

| Field | Type | Meaning |
|---|---|---|
| `unit_id` | integer | Join key to reserves (authoritative) |
| `unit_name` | character | Reserve display name (convenience only) |
| `year` | integer | Census round: 2014, 2018, or 2022 |
| `pop` | numeric | Within-reserve SECR estimate midpoint (the entered value) |
| `pop_low` | numeric | Lower SE limit — 2014 only (Table 2.2 gives limits); blank otherwise |
| `pop_high` | numeric | Upper SE limit — 2014 only; blank otherwise |
| `se` | numeric | Standard error as printed — 2018/2022 (they give SE, not limits); blank for scat-DNA minimums |
| `figure_type` | character | `within_reserve_SECR_midpoint` (2014) or `within_reserve_SECR_point` (2018/2022) |
| `spatial_unit` | character | `within_reserve` — never the "utilising" column (Decision 6) |
| `source` | character | `ntca` (controlled vocab, naming-conventions §5) |
| `source_table` | character | `Table 2.2`, `Table 3.4`, or `Table I.3.3` |
| `source_page` | character | Physical PDF page(s) of the source table |
| `entered_by` | character | Initials of whoever keyed the row |
| `entered_date` | character | ISO date the row was keyed |
| `census_status` | character | `measured` or `not_estimated_post2022_notification` |
| `notes` | character | scat-DNA (`*`), MaxEnt (`#`), spelling, or QA notes |

**Entry conventions:** 2014 → `pop` = `Tiger Population`, `pop_low`/`pop_high` =
Lower/Upper SE Limit. 2018 → `pop` = "Tigers within the Tiger Reserve" Number,
`se` = its SE. 2022 → `pop` = "Tiger Number Within Tiger Reserves" value, `se` =
its SE. A `-` or `0` in the report is a real within-reserve zero — enter `0` and
note it, do not leave blank. Reserves absent from a round have **no row** for
that round (Decision 7); never-estimated reserves get one flag row with
`pop = NA`.

## stats_reserve_census_7755.gpkg  *(Week 5 — built; growth metrics Week 6 — built)*

Built by `scripts/03_prepare_census.R`. The wide census (pivoted from
`census_reserve_long.csv`) LEFT-joined onto `boundary_reserves_all_7755.gpkg`
by `unit_id`, so it carries **all 58 reserves** and **inherits every reserve
boundary field** plus the census columns. Per Decision 6 the series is
**2014/2018/2022 only** (no `pop_2006`/`pop_2010`). Per Decision 7, missing
(reserve, round) cells are `NA` — no carry-forward or interpolation. Per
Decision 8, `area_km2` is the **NTCA-notified core+buffer total** (from
`outputs/tables/tbl_05_area_source_map.csv`), never the KML polygon.

**As built (Week 5):** `area_km2` overwritten from the notified total for all 58
(`area_provisional = FALSE`, `area_source = ntca_notification`); `density_2022`
and `baseline_year` computed.

**As built (Week 6):** `scripts/04_growth_metrics.R` appended `change_abs`,
`change_pct`, `aagr`, and `growth_zero_flag` (Decision 9). Growth is over each
reserve's own `baseline_year` → 2022 span (Decision 7). Non-`NA` counts: 49
`change_abs`; 48 `change_pct`/`aagr` (the extra `NA` is Mukundara Hills, zero
baseline, `growth_zero_flag = TRUE`). Real 2022 zeros (Kamlang, Sahyadri, Dampa,
Satkosia, Kawal) carry a valid −100% / −100 %·yr⁻¹, not `NA`. No `Inf`/`NaN`.

| Field | Type | Meaning |
|---|---|---|
| `unit_id` | integer | Stable reserve ID (primary join key) |
| `unit_name` | character | Reserve display name |
| `unit_name_std` | character | Standardised name (from the boundary layer) |
| `state` | character | State name |
| `landscape_complex` | character | One of `LANDSCAPE_COMPLEXES` |
| `area_km2` | numeric | Reserve area (core+buffer), km². **Notified total (Decision 8)**, not the polygon |
| `area_provisional` | logical | `FALSE` once `area_km2` is the notified total (all 58 in Week 5) |
| `area_source` | character | `ntca_notification` (Decision 8). Placeholder tag only if a reserve ever lacks a notified area |
| `pop_2014`, `pop_2018`, `pop_2022` | numeric | Within-reserve SECR estimate per round; `NA` where the reserve has no figure that round (incl. Sundarbans 2022, within-blank) |
| `density_2022` | numeric | Tigers per 100 km², 2022 = `pop_2022 / area_km2 * 100`. `NA` where `pop_2022` or area is `NA`; `0` for a real within-reserve zero. **Per total notified area** (not core-only, so it will not match a core-based NTCA density) |
| `baseline_year` | integer | Earliest round with a non-`NA` `pop` (2014 for 45 reserves; 2018 for 5; 2022 for 3). `NA` for the 5 never-estimated reserves |
| `census_status` | character | `measured` (53) or `not_estimated_post2022_notification` (5 mapped-but-not-measured) |
| `n_parts` | integer | KML PA polygons dissolved into this reserve (from the boundary layer; 0 for geometry-absent; a state-split part keeps its parent's count) |
| `match_status` | character | Crosswalk match class (from the boundary layer; includes `state_split` for units 1 and 51) |
| `geometry_present` | logical | `TRUE` if the reserve has geometry; `FALSE` for the 2 gaps (3 before 2026-10-02) |
| `source` | character | Boundary geometry source: `ntca` (KML) |
| `poly_km2` | numeric | QA only. KML polygon area, km². `NA` for geometry-absent reserves |
| `poly_census_ratio` | numeric | QA only. `poly_km2 / area_km2`, **recomputed in 5.4 against the notified area**. `NA` for geometry-absent reserves |
| `change_abs` | numeric | `pop_2022 − pop_baseline` over the reserve's own span. `NA` if only one round (2022-only) or an endpoint is `NA` (Sundarbans, the 5 flagged). A real endpoint `0` keeps a valid value |
| `change_pct` | numeric | `change_abs / pop_baseline × 100`. `NA` where `change_abs` is `NA` **or** the baseline is `0` (Decision 9, flagged below). A real decline to 0 in 2022 is `−100`, not `NA` |
| `aagr` | numeric | Average annual growth rate over the reserve's own span, `(pop_2022 / pop_baseline)^(1 / (2022 − baseline_year)) − 1`, as a percent. Same `NA` set as `change_pct`; a real decline to 0 in 2022 is `−100` %·yr⁻¹. Spans differ (8 yr from a 2014 baseline, 4 yr from 2018), so `aagr` is comparable across reserves where `change_pct` is not |
| `growth_zero_flag` | logical | **Decision 9.** `TRUE` iff the reserve has a real two-round span and `pop_baseline == 0`, i.e. the case where `change_pct`/`aagr` are `NA` because the ratio is undefined (Mukundara Hills only, as built). `FALSE` otherwise — including single-round/missing-endpoint `NA`s and real 2022-zero declines. Lets a reader tell a ratio-undefined `NA` from a missing-data `NA` |

**QA tables written by `scripts/03` (Week 5):** `tbl_06_census_wide_check.csv`
(pivot), `tbl_07_census_join_check.csv` (join), `tbl_08_area_overwrite_check.csv`
(area before/after), `tbl_09_density_check.csv` (density).

## census_reserve_long_2006_2010.csv  *(Week 4 — SECONDARY / context only)*

2006 and 2010 reserve-anchored figures from the NTCA reports' **prose** (those
rounds have no per-reserve table). A **different spatial unit** (reserve +
surrounds / block / landscape) and **different method** (double sampling), so
these are **not** joined into `stats_reserve_census_7755.gpkg` and **not** part
of the growth series (Decision 6). Kept for the 7-reserve Phase-1 comparison and
narrative context. Stored under `data/raw/ntca/`.

| Field | Type | Meaning |
|---|---|---|
| `unit_id` | integer | Join key to reserves |
| `unit_name` | character | Reserve display name |
| `year` | integer | 2006 or 2010 |
| `pop` | numeric | Reserve-anchored population midpoint (blank where the reserve is named but no figure is isolable) |
| `pop_low`, `pop_high` | numeric | Stated range where given |
| `spatial_unit` | character | `reserve_and_surrounds`, `block_or_complex`, `landscape`, or `reserve_prose` — what the figure actually covers |
| `source` | character | `ntca` |
| `source_page` | character | Physical PDF page(s) |
| `attribution_confidence` | character | `high` (named reserve, clear figure), `medium` (reserve-anchored block), `low` (multi-reserve landscape total) |
| `entered_by`, `entered_date` | character | Provenance of the entry |
| `notes` | character | Attribution reasoning / caveats |

## tbl_02_regional_rollup.csv  *(Week 7 — built)*

Written by `scripts/05_growth_analysis.R` (STEP 4). The per-reserve growth layer
rolled up to **two units** — landscape complex and state — stacked into one long
table with a `unit_level` column. 23 rows as built: 5 landscape complexes + 18
states. Roll-up rule (recorded inline in `scripts/05` STEP 2): absolute fields
are summed over non-`NA` reserves only, with a **coverage count per field**; the
ratio fields are **recomputed on the summed pops**, never averaged from
per-reserve percentages. The contributor set for the ratio is the reserves with a
valid two-round span that are not `growth_zero_flag` (same set in numerator and
denominator). Regional `aagr` is annualised over a `pop_baseline`-weighted mean
span; `change_pct` is the primary regional ratio.

Reconciliation (7.6, verified): the landscape total, the state total, and the
per-reserve `na.rm` sum agree for every pop round and for `change_abs`
(pop_2014 1586, pop_2018 1958, pop_2022 2257, change_abs +651; n_measured 53).

| Field | Type | Meaning |
|---|---|---|
| `unit_level` | character | `landscape_complex` or `state` — which roll-up this row belongs to |
| `region` | character | The landscape complex (one of `LANDSCAPE_COMPLEXES`) or state name |
| `n_reserves` | integer | All reserves assigned to the region (the denominator) |
| `n_measured` | integer | Reserves with `census_status == "measured"` (have census data at all; the 5 mapped-but-not-measured are excluded) |
| `pop_2014`, `pop_2018`, `pop_2022` | numeric | Sum of within-reserve `pop_<year>` over reserves with a non-`NA` figure that round. `NA` if no reserve in the region has a figure that round |
| `n_pop_2014`, `n_pop_2018`, `n_pop_2022` | integer | Coverage count per round: reserves contributing to each `pop_<year>` sum |
| `change_abs` | numeric | Sum of per-reserve `change_abs` over reserves with a valid span. Grouping-invariant: the landscape total, state total, and per-reserve total all equal +651 |
| `n_change_abs` | integer | Reserves contributing to `change_abs` (valid two-round span) |
| `change_pct` | numeric | Regional % change **on the summed pops**: `(Σpop_2022 − Σpop_baseline) / Σpop_baseline × 100` over the ratio contributor set. `NA` where the region has no contributor. Never an average of per-reserve % |
| `aagr` | numeric | Regional average annual growth: `(Σpop_2022 / Σpop_baseline)^(1 / span_region) − 1`, as a percent. Secondary to `change_pct` (carries the mixed-span caveat) |
| `span_region` | numeric | `pop_baseline`-weighted mean span (years) over the ratio contributors — the single span the regional `aagr` is annualised over. `NA` where no contributor |
| `n_ratio` | integer | Reserves in the ratio recompute (valid two-round span, not `growth_zero_flag`). Ordering per region: `n_reserves ≥ n_measured ≥ n_pop_2022 ≥ n_ratio` |

## Output figures — fig_01, fig_02  *(Week 7 — built)*

Not data layers; recorded here so the growth-track outputs are documented in one
place. Both from `scripts/05_growth_analysis.R`; both carry the effort/detection
caveat in the caption (proposal success criterion).

- **`outputs/figures/fig_01_growth_ranking.png`** — reserves ranked by
  `change_pct` (default; `RANK_METRIC` switches to `change_abs`/`aagr`), faceted
  by landscape complex, bars filled by growth sign (site palette). Reserves with
  a `NA` ratio (single-round, missing endpoint, or `growth_zero_flag`) are
  excluded from the bars **and** counted in each facet strip ("N not ranked").
  The Sundarbans facet (0 ranked reserves) is dropped from the plot and reported
  in the console.
- **`outputs/figures/fig_02_growth_animation.gif`** — 3-frame choropleth
  (2014/2018/2022, Decision 6). Each reserve is filled by that round's within-
  reserve tiger count, binned with fixed breaks (`POP_BREAKS`) so a colour means
  the same count in every frame. `transition_manual` holds each round as a
  discrete frame (fixed geometry). Three classes stay distinct: a `NA`-pop cell
  is grey **"No estimate"** (never 0); a real within-reserve 0 is a near-white
  **"0 (real)"** class on the ramp (Decision 9); the geometry-absent reserves
  (Pilibhit, Dholpur-Karauli; Amrabad too before the 2026-10-02 split) are
  named off-map and never drawn.

## cov_stack_1km_7755.tif  *(Week 8 — built)*

Built by `scripts/06_build_covariate_stack.R` (Stage 2 input). One aligned,
analysis-ready **multi-band** raster on a single 1 km EPSG:7755 template, so the
Week-9 resistance surface and the Week-13+ SDM read the identical grid. All bands
resampled onto one template (task 8.2/8.3): WorldCover **nearest** (categorical),
gHM / terrain **bilinear** (continuous); distance-to-road derived on the grid
(task 8.4). Cross-band **common NA mask** (Decision 10): a cell is present only
where **all six bands** are non-`NA`. Week-8 build: 3,010,738 complete-case
cells (98.15% of the 3,067,565-cell India grid). **Week-9 changes:** the gHM
gap-fill (Decision 11, `scripts/06` STEP 8.4b) and the source fixes for land
cover (unmasked tile cache, Decision 12) and terrain (unmasked raw DEM,
Decision 13), both masked on the template, raised this to **3,067,467** of
3,067,565 India-grid cells (98 dropped: 91 water cells beyond the gHM fill and
7 no-class cells at WorldCover tile corners). Decision 10 closed 2026-09-26.
The current figures are always in
`tbl_10_covariate_stack_qa.csv` — read them there, not here.

**Storage (fixed 2026-09-26):** the file is written as 32-bit float (`FLT4S`)
for all six bands, and read back and verified after every write. Builds before
`build_tag` `d13f` were written as `INT1U` and are **not usable** from disk
(gHM and distance-to-road 0; elevation and TRI cut to 0–254).

**Grid:** EPSG:7755, 1 km, 3093 × 2864 = 8,858,352 template cells (extent snapped
to whole `GRID_CELL_M`; 5 km collar). Band order is fixed (`STACK_BANDS`) so later
scripts index by name, never by position.

| Band | Type | Units / domain | Source (Week-2 layer) | Resample |
|---|---|---|---|---|
| `landcover` | categorical | ESA WorldCover 2021 class code (10–100; 11 classes present, modal 40 = cropland) | Since Decision 12: the 88 unmasked 1 km tiles in `data/raw/worldcover/tiles_1km/`, merged, then masked to India on the template (Week 8: `cov_landcover_worldcover2021_1km_7755.tif`) | nearest |
| `ghm` | continuous | Global Human Modification 2022, 0–1 (India mean 0.377) | `cov_ghm2022_1km_7755.tif` | bilinear |
| `elev` | continuous | Elevation, metres. Water cells probably carry sea-floor depths from the source tiles (minimum −434.2 m in the `d13` build — read the current value in `tbl_10`; treatment is a Week-14 decision) *(2026-10-25, Decision 24 z1: the terrain means of the 0.2° model cells do not use water cells, and an elevation below 0 m becomes 0 m; the stack does not change)* | Since Decision 13: raw DEM `data/raw/terrain/dem_india_aws_z7_4326.tif`, via the `scripts/01` path without its mask, then masked on the template (Week 8: `cov_terrain_1km_7755.tif`, band `elevation`) | bilinear |
| `slope` | continuous | Slope, degrees (derived on the native DEM, then 1 km) | As `elev` (band `slope`) | bilinear |
| `tri` | continuous | Terrain Ruggedness Index (derived on the native DEM, then 1 km) | As `elev` (band `tri`) | bilinear |
| `dist_road_m` | continuous | Distance to nearest major road, metres, after the common mask. `d13f` build: min 0, max 279,692.7 m ≈ 279.7 km, mean 2,044.3 m (read the current values in `tbl_10`) | `cov_distroad_1km_7755.tif` (this script) | derived on grid |

**Not applied here:** the land-cover resistance values (`WORLDCOVER_RESISTANCE`,
Decision 14) and the barrier road classes (Decision 15). `scripts/07` applies them
to build `resist_tiger_<surface>_7755.tif`. The stack holds covariate values only.

## cov_distroad_1km_7755.tif  *(Week 8 — built, interim)*

Written by `scripts/06_build_covariate_stack.R` (task 8.4). Distance-to-road
covariate; feeds the stack's `dist_road_m` band. Single band on the 1 km EPSG:7755
template. **Inline road-class basis** (covariate only, not a Decision): all five
major OSM classes + `_link` ramps (motorway, trunk, primary, secondary, tertiary),
885,669 features — tertiary **kept** (the barrier-class question is Week 9).
Derived by rasterise-then-`terra::distance` (`touches = TRUE`), computed on the
full template then masked to India. Kept **un-common-masked** (its own gHM-free
footprint) so a Week-9 gap-fill can re-stack without re-deriving it. As built
(2026-09-26 re-run): 3,067,565 valid cells (= the India grid), min 0, max
279,693 m (~279.7 km), mean 2,045 m. The stack band has the 98 India cells
of the Decision-10 common mask removed (`d13f` build, `tbl_10`): max 279,692.7 m
(the same as this layer after rounding), mean 2,044.3 m. *(Week-8 stack band:
max 278.9 km, mean 2,019 m, because the mask then removed the 56,827 India
cells where gHM was `NA`.)*

| Band | Type | Units | Meaning |
|---|---|---|---|
| `dist_road_m` | continuous | metres | Distance from the cell centre to the nearest major-road cell (0 on a road cell) |

## tbl_10_covariate_stack_qa.csv  *(Week 8 — built; 6 columns added 2026-09-26)*

Written by `scripts/06_build_covariate_stack.R` (STEP 8.6,
`write_table(nn = 10, ...)`) — per-band QA for the stack (task 8.6). One row per
band. Six columns were added on 2026-09-26: `n_valid_before` and
`n_dropped_by_mask` (fix pass, so the Decision-10 coverage cost is a saved
figure), `n_filled` (Decision 11), `lc_source` (Decision 12), `terrain_source`
(Decision 13) and `build_tag`. The denominator of `pct_of_india` is the full
India footprint on the grid (3,067,565 cells); the numerator is the after-mask
count, so `pct_of_india` is equal on every row. Week 8: 98.15. `d13f` build:
100 — 3,067,467 of 3,067,565 cells (99.997 %), rounded to 2 decimals.

**Edge offset (data note; corrected 2026-09-26).** `dist_road_m`, `landcover`
(since Decision 12) and terrain (since Decision 13) are masked to India on the
template, so their `n_valid_before` is at most the India-grid count (3,067,565).
gHM is the only band still taken from a `scripts/01` layer masked on the
`scripts/01` grid; the resample onto the snapped template shifts its edge by
about one cell, so it can hold cells outside India and miss cells inside it at
the same time, and its difference from the India count is only a **net**
figure. Before Decisions 12/13, landcover had 1,791 cells outside India and no
class in 1,778 India cells (net +13 — an earlier note called this a "+13
halo", which was wrong); terrain was net +20 and lacked values at the same
edge cells. The India-footprint loss is always the `dist_road_m`
row's `n_dropped_by_mask`.

| Field | Type | Meaning |
|---|---|---|
| `band` | character | Band name (one of `STACK_BANDS`) |
| `lc_source` | character | Land-cover source of this build: `tile_cache` since Decision 12 (same value on every row). Absent in earlier builds |
| `terrain_source` | character | Terrain source of this build: `raw_dem` since Decision 13 (same value on every row). Absent in earlier builds |
| `build_tag` | character | Label of this build (`BUILD_TAG` in `scripts/06`; `d13` after Decision 13, `d13f` after the FLT4S write fix; same value on every row). `scripts/07` names its STEP-9.2 outputs `postfill_<build_tag>`. Absent in earlier builds |
| `n_filled` | numeric | gHM cells filled by the Decision-11 fill (`scripts/06` STEP 8.4b); `0` for every other band, and `0` for gHM when `GHM_GAP_FILL` is `FALSE`. Added Week 9. `scripts/07` uses it to label its outputs pre-fill / post-fill |
| `n_valid_before` | numeric | Non-`NA` cells in the band **before** the common mask (Decision 10). For gHM this is **after** the Decision-11 fill, when it ran. The band with the lowest value is the binding NA layer (gHM in the Week-8 build) |
| `n_dropped_by_mask` | numeric | `n_valid_before − n_valid`: cells the common mask removed from this band. Never negative (hard stop) |
| `n_valid` | integer | Non-`NA` cells in the stacked band **after** the common mask. Equal across bands (hard stop). Week 8: 3,010,738; `d13f` build: 3,067,467 |
| `pct_of_india` | numeric | `n_valid` as % of India-grid cells, rounded to 2 decimals. Week 8: 98.15; `d13f` build: 100 (98 India cells dropped) |
| `min`, `max` | numeric | Band min / max (categorical band: class-code range) |
| `range_ok` | logical | `TRUE` if `[min,max]` sits inside the band's physical sanity range; a `FALSE` warns, does not stop |
| `stack_stat` | character | Summary of the **stacked** band — `mean=…` for continuous, `modal=…; n_class=…` for `landcover` |
| `source_stat` | character | Same summary for the **source** layer (before the common mask), for the alignment spot-check. Close agreement confirms values were not corrupted. Small gaps come from the cells the common mask removes (56,827 in Week 8; 98 in the `d13f` build) and, for gHM, from the Decision-11 fill (the gHM source is the unfilled layer) |

## cov_landcover_worldcover2021_aligned_1km_7755.tif  *(Week 9 — built, interim)*

Written by `scripts/06_build_covariate_stack.R` STEP 8.3 (Decision 12). WorldCover
2021 land cover on the stack template, masked to India on the template, **before**
the common mask. Built from the 88 unmasked 1 km tiles in
`data/raw/worldcover/tiles_1km/`. Read by `scripts/07` STEP 9.2 to classify
dropped cells. Equal to the stack's `landcover` band wherever the stack has a
value.

| Band | Type | Meaning |
|---|---|---|
| `worldcover_2021` | categorical | WorldCover 2021 class code; `NA` outside India or where no tile has a class |

## cov_commonmask_dropped_<state>_1km_7755.tif  *(Week 9 — built, interim)*

Written by `scripts/07_connectivity.R` STEP 9.2a. `<state>` is `prefill`,
`postfill`, `postfill_d12`, or `postfill_<build_tag>` (for example
`postfill_d13`), set from `tbl_10` `n_filled`, `lc_source` and `build_tag`, so
every version is kept. The
India-grid cells that the Decision-10 common mask removed from the stack
(56,827 pre-fill; 1,869 post-fill and `postfill_d12`; 98 in `postfill_d13`), on
the stack grid. Kept for the Decision-11 check and for Week 10, where these cells are
`NA` in any stack-derived surface.

| Band | Type | Meaning |
|---|---|---|
| `dropped_lc_class` | categorical | WorldCover 2021 class of a dropped India cell (before the mask); `0` = India cell with no WorldCover class; `NA` = not dropped, or outside India |

## tbl_11_ghm_gap_relevance_<state>.csv  *(Week 9 — built, task 9.2)*

Written by `scripts/07_connectivity.R` STEP 9.2c. `<state>` is `prefill`,
`postfill`, `postfill_d12`, or `postfill_<build_tag>` (from `tbl_10`). Each
earlier table is the evidence for the decision that followed it and is never
overwritten (pre-fill → Decision-11 fill; post-fill → Decision 12;
postfill_d12 → Decision 13). One row per footprint unit under
the **Decision-11** rule. Shares the number `tbl_11` with the Week-9
resistance QA table (naming §6: numbers group, slugs identify). Sorted:
material units first, then by dropped land cells.

| Field | Type | Meaning |
|---|---|---|
| `unit_type` | character | `reserve` (KML polygon), `buffer` (the `GAP_BUFFER_M` ring outside a reserve polygon), or `corridor` (NTCA corridor polygon) |
| `unit_id` | integer | Reserve `unit_id` for `reserve`/`buffer`; `corridor_id` for `corridor` |
| `unit_name` | character | Reserve name; buffer = reserve name + ring width; corridor = `corridor_label`, or `corridor_<id> (no label)` |
| `state` | character | State (from the source layer) |
| `landscape_complex` | character | Reserve landscape complex; `NA` for corridors |
| `n_india_cells` | integer | India-grid cells the unit touches |
| `n_land` | integer | Of those, cells with WorldCover ≠ `GAP_WATER_CLASS` (80); no-class cells count as land |
| `n_water` | integer | Cells with WorldCover = 80 (permanent water) |
| `n_dropped_land` | integer | Land cells removed by the common mask (the counted quantity) |
| `n_dropped_water` | integer | Water cells removed by the common mask (reported, not counted) |
| `pct_dropped_land` | numeric | `n_dropped_land / n_land × 100`; `NA` if `n_land` is 0 |
| `material` | logical | Decision 11: `pct_dropped_land ≥ GAP_MIN_PCT` (5) **or** `n_dropped_land ≥ GAP_MIN_CELLS` (25). `NA` for unchecked rows |
| `checked` | logical | `FALSE` for the geometry-absent reserves (listed, not counted): 3 in the Week-9 tables, 2 in a `_split` table |
| `note` | character | Unit-level caveat (geometry absent; over-extended polygon, for example Nagarjunsagar-Srisailam in the Week-9 tables) |

## resist_tiger_<surface>_7755.tif  *(Week 9 — built, tasks 9.5–9.7)*

Written by `scripts/07_connectivity.R` STEP 9.7 (`FLT4S`, read-back verified).
Four files, one per surface: `baseline`, `noghm`, `road15`, `road50`
(`RESIST_VARIANTS`). On the stack grid; a value on every complete-case cell
(Decision 10) and `NA` elsewhere. Continuous 1 km surface: the sensitive-data
publish floor (≥ 1 km) is met.

| Band | Type | Meaning |
|---|---|---|
| `resistance` | continuous | Movement resistance, 1 (easiest) to `RESIST_MAX` (100). Built as: WorldCover class value (Decision 14) → Sundarban water override (class 80 → 10 inside the Sundarbans reserve + 10 km ring) → × (1 + k × gHM), **except water** (Decision 16) → cap at 100 → on barrier-road cells, max(value, road value) (Decision 15) |

| Surface | k (gHM) | Road value | Changes against the baseline |
|---|---|---|---|
| `baseline` | 4 | 30 | — |
| `noghm` | 0 | 30 | no gHM multiplier (Decision 14) |
| `road15` | 4 | 15 | weaker road barrier (Decision 15) |
| `road50` | 4 | 50 | stronger road barrier (Decision 15) |

## tbl_11_resistance_qa.csv  *(Week 9 — built, task 9.8)*

Written by `scripts/07_connectivity.R` STEP 9.8. One row per resistance surface.
Shares `tbl_11` with the gap-relevance tables (naming §6).

| Field | Type | Meaning |
|---|---|---|
| `surface` | character | `baseline`, `noghm`, `road15`, `road50` |
| `file` | character | Output raster file name |
| `ghm_k` | numeric | gHM multiplier k used |
| `road_value` | numeric | Barrier-road value used |
| `n_cells` | numeric | Complete-case footprint cells (the surface must cover all) |
| `n_na_in_footprint` | numeric | Footprint cells with no value — must be 0 (hard stop) |
| `n_outside_footprint` | numeric | Values outside the footprint — must be 0 (hard stop) |
| `min`, `max`, `mean` | numeric | Surface statistics; min ≥ 1 and max ≤ 100 (hard stops) |
| `pct_at_max` | numeric | % of footprint cells at `RESIST_MAX` |
| `pct_ge_road_value` | numeric | % of footprint cells at or above this surface's road value |
| `n_road_cells` | numeric | Barrier-road cells in the footprint (`touches = TRUE`) |
| `n_road_raised` | numeric | Road cells whose value the maximum rule raised to the road value |
| `n_water_override` | numeric | Water cells set by the Sundarban water override |
| `n_ghm_exempt` | numeric | Footprint cells exempt from the gHM multiplier (water; Decision 16). Absent in the first build |

The first build (before Decision 16) is kept as `tbl_11_resistance_qa_pred16.csv`
(same fields, without `n_ghm_exempt`): the evidence for Decision 16.

## tbl_12_reserve_pairs.csv  *(Week 10 — built, task 10.4)*

Written by `scripts/07_connectivity.R` STEP 10.1 (Decision 17 points 1, 6 and
8). One row per reserve pair. The same pairs are used on all four surfaces:
no resistance value enters this table. 56 reserves (Pilibhit and
Dholpur-Karauli have no geometry, Decision 17 G1).

**How the pairs are made.** Every footprint cell (the non-NA cells of the
baseline surface) is allocated to the nearest reserve polygon by straight-line
distance: the polygon edges are densified to 250 m and used as generator
points, so the distance is exact to within 125 m. The cells of each reserve
(`touches = TRUE`) take their own reserve first; a cell shared by two reserves
goes to the lower `unit_id`. Two reserves are a candidate pair if their zones
share at least one cell edge; a candidate is kept if the polygon gap is at most
315 km (`LCP_PAIR_MAX_GAP_KM`).

**As built (2026-10-03):** 132 candidates, 26 above the cap, **106 pairs**; 3
connected sets (34, 13 and 9 reserves); no reserve without a pair; gap median
106.8 km, maximum 310.8 km; 9 contiguous; 2 cross-group.

| Field | Type | Meaning |
|---|---|---|
| `pair_id` | integer | 1 to n, in order of `from_unit_id`, then `to_unit_id` |
| `from_unit_id`, `to_unit_id` | integer | The two reserves; `from_unit_id` < `to_unit_id` |
| `from_name`, `to_name` | character | Reserve names |
| `from_group`, `to_group` | character | `network_group` of each reserve (`NETWORK_GROUPS`: `northeast`, `western_ghats`, `north`, `central`) |
| `gap_km` | numeric | Straight-line gap between the two reserve polygons, km (2 decimals); at most 315 |
| `contiguous` | logical | `TRUE` if the two reserves share a footprint cell (Decision 17 point 6, amended 2026-10-02). Such a pair gets cost 0 and an empty path, and Decision 18 excludes it |
| `cross_group` | logical | `TRUE` if the two network groups differ. The pair is kept (Decision 17 point 8) |
| `zone_shared_edges` | integer | QA: number of cell edges the two allocation zones share (at least 1) |

## lcp_reserve_network_7755.gpkg  *(Week 10 — layer `baseline` built, task 10.5; layers `noghm`, `road15`, `road50` built, task 10.7)*

Written by `scripts/07_connectivity.R` STEP 10.2 (Decision 17 points 2–6). One
layer per surface (`baseline`; the variant layers `noghm`, `road15`, `road50`
follow in STEP 10.4), each with one LINESTRING per pair of
`tbl_12_reserve_pairs.csv`. The line runs through the cell centres, from the
exit cell of the source reserve to the entry cell of the target reserve. A
contiguous pair has an empty line. Each layer is read back and compared after
it is written.

**As built, `baseline` (2026-10-03):** 106 pairs — 97 paths, 9 contiguous, 0
with no path. Cost median 577.3, maximum 5,814.2 resistance-km. Path length
median 163.3 km, maximum 619.4 km. Length/gap median 1.34, range 0.63–4.18. 26
paths cross another reserve; 21 pairs are not in the network (point 2).

**As built, variant layers (2026-10-03, STEP 10.4):** same pairs and fields;
each layer 97 paths, 9 contiguous, 0 with no path. Pairs not in the network:
`noghm` 19, `road15` 22, `road50` 19.

| Field | Type | Meaning |
|---|---|---|
| `pair_id` | integer | Join key to `tbl_12_reserve_pairs.csv` |
| `surface` | character | `baseline`, `noghm`, `road15` or `road50` (= the layer name) |
| `from_unit_id`, `to_unit_id` | integer | The two reserves; the search runs from `from_unit_id` |
| `from_name`, `to_name` | character | Reserve names |
| `from_group`, `to_group`, `cross_group` | character / logical | Network groups and the cross-group flag (from the pair table) |
| `contiguous`, `gap_km` | logical / numeric | From the pair table |
| `path_status` | character | `path`; `contiguous` (cost 0, empty line, no search); or `no_path` (no route through non-NA cells — kept, not dropped) |
| `cost_rkm` | numeric | Least cost-distance, resistance-km (Decision 17 point 3). 0 for contiguous; NA for `no_path` |
| `path_km` | numeric | Length of the line, km. 0 for contiguous |
| `path_gap_ratio` | numeric | `path_km` / `gap_km`, for `path` rows. It can be below 1 for a very short gap: the line joins cell centres, and an edge cell can extend past the polygon |
| `n_cells` | integer | Cells on the path, including the exit and entry cells |
| `exit_cell`, `entry_cell` | integer | Cell numbers (1 km EPSG:7755 grid) where the path leaves the source and reaches the target |
| `via_unit_ids` | character | Other reserves whose cells the path crosses, `;`-separated (cells shared with an end reserve do not count). Empty if none |
| `redundant_via_unit_ids` | character | The via reserves C for which A–C and C–B are both pairs (Decision 17 point 2) |
| `in_network` | logical | `FALSE` if `redundant_via_unit_ids` is not empty, or if `path_status` is `no_path`; else `TRUE`. Week 11 uses only `TRUE` rows |

## tbl_12_lcp_validation.csv  *(Week 10 — built, task 10.5b)*

Written by `scripts/07_connectivity.R` STEP 10.2b (Decision 17 point 4, plus
V-add). One row per check. The table is written before the pass test; any
failed row then stops the script.

- (a) `a_synthetic`: 7 small grids with hand-computed costs.
- (b) `b_terra_costDist`: the engine at 8 neighbours against
  `terra::costDist()` (`maxiter = 1000`), edge to edge, with the source cells
  set to 0 in both runs, on a window around the pair.
- (c) `c_gdistance`: the engine at 16 neighbours in end-cell mode against
  `gdistance`, point to point between the exit and entry cells of the baseline
  path, on the same window.

Pairs for (b) and (c), from the pairs with a path: the shortest gap, the gap
nearest the median, the longest gap, and the highest `path_gap_ratio` (V-add).
Window = bounding box of the path and both reserves + 100 km.

**As built (2026-10-03):** 15 rows, all pass. Pairs 31 Guru Ghasidas-Tamor
Pingla – Sanjay Dubri (shortest gap), 28 Achanakmar – Bandhavgarh (median), 3
Namdapha – Pakke (longest), 59 Bandhavgarh – Panna (highest ratio). Largest
relative difference 1.5e-15; path overlap 1.000 on every pair.

| Field | Type | Meaning |
|---|---|---|
| `check` | character | `a_synthetic`, `b_terra_costDist` or `c_gdistance` |
| `rule` | character | Why the pair was picked: `min_nonzero_gap`, `median_gap`, `max_gap`, `max_path_gap_ratio` (joined with `+` if one pair meets two); `synthetic` for (a) |
| `case` | character | Name of the synthetic case (check a only) |
| `pair_id`, `from_name`, `to_name`, `gap_km` | integer / character / numeric | The pair (checks b and c) |
| `neighbours` | integer | 8 or 16 |
| `knight_rule` | character | `crossed_cells` or `end_cells` (16-neighbour rows) |
| `window_cells` | integer | Cells in the window (49 for the synthetic grids) |
| `engine`, `reference` | numeric | Cost from our engine and from the reference (hand value, `terra` or `gdistance`), resistance-km |
| `rel_diff` | numeric | abs(engine − reference) / max(1, reference) |
| `path_overlap` | numeric | Check (c): share of the engine's path cells that the `gdistance` path also uses. Reported, not tested: tied routes can differ |
| `pass` | logical | Synthetic: hand value matched; (b), (c): `rel_diff` ≤ 1e-6 (`LCP_VALIDATE_TOL_REL`) |
| `note` | character | Any warning from `terra::costDist()` (for example no convergence); empty if none |

## tbl_12_lcp_qa.csv  *(Week 10 — built, tasks 10.6–10.7; all four surfaces)*

Written by `scripts/07_connectivity.R` STEP 10.3 (`baseline` rows) and
rewritten by STEP 10.4 with all four surfaces (`lcp_qa_paths()`). One row
per pair and surface: 4 × 106 = 424 rows. The checks recompute cost and length from the raster
values, step by step, without the graph. Each check is `TRUE`/`FALSE`, or `NA`
where it does not apply (for example the start check on a contiguous pair).
The table is written first; then any failed pair stops the script. The crop
fallback is not used (`LCP_CROP = FALSE`), so there is no window-edge check.

**As built (2026-10-03):** 424 of 424 rows pass; on every surface 106 of
106 pairs are accounted for (97 paths, 9 contiguous, 0 with no path).

| Field | Type | Meaning |
|---|---|---|
| `pair_id`, `surface`, `from_name`, `to_name` | integer / character | The pair and the surface |
| `path_status`, `gap_km`, `cost_rkm`, `path_km`, `path_gap_ratio`, `in_network` | — | Copied from the paths layer (information) |
| `in_pair_table` | logical | The pair and its two reserves match `tbl_12_reserve_pairs.csv` |
| `status_ok` | logical | `path_status` is `path`, `contiguous` or `no_path`, and `contiguous` agrees with the pair table |
| `empty_ok` | logical | The line is empty if and only if the pair is contiguous or has no path |
| `footprint_ok` | logical | Every path cell is non-NA on the surface |
| `start_ok`, `end_ok` | logical | The first path cell is a cell of the source reserve and equals `exit_cell`; the last is a cell of the target reserve and equals `entry_cell` |
| `steps_ok` | logical | Every step is a valid 16-neighbour step |
| `cost_ok` | logical | The cost recomputed from the raster (Decision 17 point 3, crossed-cells rule) equals `cost_rkm` (relative 1e-9); 0 for a contiguous pair |
| `length_ok` | logical | The length recomputed from the steps equals `path_km`, and the line has one vertex per path cell |
| `network_ok` | logical | `in_network` agrees with `redundant_via_unit_ids` and `path_status` (Decision 17 point 2) |
| `qa_pass` | logical | No check is `FALSE` |

## tbl_12_lcp_variant_comparison.csv  *(Week 10 — built, task 10.7)*

Written by `scripts/07_connectivity.R` STEP 10.4 (Decision 18). One row per
compared pair and variant: the 97 pairs that are not contiguous × 3 variants =
291 rows. Each variant is compared with the baseline only.

| Field | Type | Meaning |
|---|---|---|
| `pair_id`, `variant`, `from_name`, `to_name`, `gap_km` | — | The pair and the variant (`noghm`, `road15`, `road50`) |
| `share_base_in_variant` | numeric | Share of the baseline path length within 5 km of the variant path |
| `share_variant_in_base` | numeric | Share of the variant path length within 5 km of the baseline path |
| `route_overlap` | numeric | The smaller of the two shares (Decision 18 point 2) |
| `route_overlap_1km`, `_2km`, `_5km`, `_10km` | numeric | The same symmetric overlap at 1, 2, 5 and 10 km (descriptive, point 7) |
| `cost_base`, `cost_variant` | numeric | Cost-distance, resistance-km |
| `rank_base`, `rank_variant` | numeric | Percentile rank of the cost among the compared pairs, (rank − 1)/(n − 1), ties = average rank |
| `rank_change` | numeric | `rank_variant` − `rank_base` |
| `material_route` | logical | `route_overlap` < 0.5 (point 3) |
| `material_rank` | logical | abs(`rank_change`) ≥ 0.25 (point 4) |
| `material_pair` | logical | `material_route` or `material_rank` (point 5) |
| `path_length_ratio` | numeric | Variant path length / baseline path length (descriptive) |
| `in_network_base`, `in_network_variant`, `in_network_changed` | logical | Network membership under point 2 on each surface, and whether it changed (descriptive) |
| `via_base`, `via_variant`, `via_changed` | character / logical | Reserves the path crosses on each surface, and whether they changed (descriptive) |

## tbl_12_lcp_variant_summary.csv  *(Week 10 — built, task 10.7)*

Written by `scripts/07_connectivity.R` STEP 10.4 (Decision 18 points 5–6).
One row per variant.

**As built (2026-10-03):** `noghm` 0.186 material, ρ 0.985 — robust;
`road15` 0.113, ρ 0.995 — robust; `road50` 0.093, ρ 0.997 — robust. Choice
labels: gHM multiplier robust; road value robust.

| Field | Type | Meaning |
|---|---|---|
| `variant` | character | `noghm`, `road15` or `road50` |
| `tests` | character | The choice the variant tests: gHM multiplier (Decision 14) or road value (Decision 15) |
| `pairs_compared`, `contiguous_excluded` | integer | 97 and 9 as built |
| `share_material_route`, `share_material_rank`, `share_material_pair` | numeric | Shares of the compared pairs |
| `spearman_rho` | numeric | Spearman rank correlation of baseline and variant costs |
| `median_route_overlap` | numeric | Median of `route_overlap` (descriptive) |
| `in_network_changed`, `via_changed` | integer | Pairs whose network membership / crossed reserves changed (descriptive) |
| `label` | character | `robust` if `share_material_pair` ≤ 0.20 and `spearman_rho` ≥ 0.9, else `sensitive` (fixed in Decision 18) |
| `choice_label` | character | The label of the tested choice. For the road value: `robust` only if both `road15` and `road50` are robust |

## tbl_12_lcp_ntca_overlap.csv  *(Week 10 — built, task 10.8)*

Written by `scripts/07_connectivity.R` STEP 10.5 (Decision 17 point 9;
`lcp_ntca_overlap()`). One row per pair (106), **baseline paths only**.
Descriptive, **not a validation**: the NTCA corridors (Qureshi et al. 2014)
come from a different method. **No buffer** (Decision 17 fixes none): a path
that runs 1 km beside a corridor counts as outside it. Overlapping corridors
count once (the union of the polygons).

**As built (2026-10-03):** 97 paths; share inside corridors median 0.064, mean
0.128; 42 paths with share 0; 55 paths cross at least one corridor.

| Field | Type | Meaning |
|---|---|---|
| `pair_id`, `from_name`, `to_name` | — | The pair |
| `path_status`, `path_km` | character / numeric | From the `baseline` layer |
| `km_in_corridor` | numeric | Path length inside any corridor polygon, km. NA for contiguous pairs |
| `share_in_corridor` | numeric | `km_in_corridor` / `path_km`. NA for contiguous pairs |
| `n_corridors_crossed` | integer | Corridor polygons the path intersects |
| `corridor_ids` | character | Their `corridor_id`s, `;`-separated |

## tbl_12_lcp_ntca_corridors.csv  *(Week 10 — built, task 10.8)*

Written by STEP 10.5 with the table above. One row per NTCA corridor polygon
(59). Same caveats (descriptive; no buffer; baseline paths only).

**As built (2026-10-03):** 31 of 59 corridors crossed by at least one baseline
path.

| Field | Type | Meaning |
|---|---|---|
| `corridor_id`, `corridor_label`, `state` | — | From `boundary_corridors_7755.gpkg` (labels as written in the KML) |
| `area_km2` | numeric | Polygon area, km² |
| `crossed` | logical | At least one baseline path intersects the polygon |
| `n_paths` | integer | Baseline paths that intersect it |
| `pair_ids` | character | Their `pair_id`s, `;`-separated |

## tbl_13_network_links.csv  *(Week 11 — built, task 11.2)*

Written by `scripts/07_connectivity.R` STEP 11.1 (Decision 19 points 1–3;
`R/00_functions_network.R`). One row per **baseline** pair with
`in_network == TRUE` (85 as built). Pairs that are not in the network are not
in this table (see `tbl_12_lcp_qa.csv`).

**As built (2026-10-04):** 85 rows — 9 `block`, 0 `within_block`, 73 `edge`,
3 `parallel`; 13 bridges; 44 edges in the minimum spanning forest.

| Field | Type | Meaning |
|---|---|---|
| `pair_id`, `surface`, `from_unit_id`, `from_name`, `to_unit_id`, `to_name`, `from_group`, `to_group`, `cross_group`, `contiguous`, `gap_km`, `path_km` | — | From the `baseline` layer of `lcp_reserve_network_7755.gpkg` |
| `cost_rkm` | numeric | Cost-distance, resistance-km. The edge weight (a distance: a higher value is a longer path). 0 for a contiguous pair |
| `from_node_id`, `to_node_id` | integer | The nodes of the two reserves. A node is a block of contiguous reserves or one reserve; `node_id` = the lowest `unit_id` in the node (Decision 19 point 2) |
| `link_role` | character | `block` — contiguous pair, makes a block, not an edge; `within_block` — not contiguous, both reserves in one block, not an edge; `edge` — the lowest-cost pair between two nodes (a tie: the lowest `pair_id`); `parallel` — another pair between the same two nodes, not an edge (Decision 19 point 3) |
| `is_bridge` | logical | Without this edge, its set divides (`igraph::bridges()`). `NA` if the row is not an edge |
| `in_mst` | logical | The edge is in the minimum spanning forest by cost; these are the joining edges of the threshold scan. `NA` if the row is not an edge |

## tbl_13_network_metrics.csv  *(Week 11 — built, tasks 11.3–11.4)*

Written by `scripts/07_connectivity.R` STEP 11.2 and written again by STEP
11.3 with the variant columns (Decision 19 points 4–7, 9, 10). **One row per
network reserve (56), but the values are per node (47):** the reserves of one
block share the values of their node. Count nodes by `node_id`, not by rows.
All metric columns without a suffix are for the baseline surface.

**As built (2026-10-04):** 8 linchpin nodes (13 reserve rows); 12 cut nodes;
no isolated node; 6 pendant nodes; 1 `cross_group_dependent` node (Madhav); 7
stable linchpin nodes.

| Field | Type | Meaning |
|---|---|---|
| `unit_id`, `unit_name`, `network_group` | — | The reserve and its reporting group (`NETWORK_GROUPS`) |
| `node_id`, `node_name`, `block_size` | integer / character / integer | The node of the reserve; the reserve names of the node joined with " + "; the number of reserves in the node |
| `set_id`, `set_size`, `set_reserves` | integer | The connected set of the node (1 = the largest), its size in nodes, and in reserves |
| `degree` | integer | Number of edges of the node |
| `betweenness_raw` | numeric | Weighted shortest-path betweenness, undirected, end points not counted (`igraph::betweenness()`, weight = `cost_rkm`) |
| `betweenness_norm` | numeric | `betweenness_raw` ÷ ((n − 1)(n − 2) / 2), n = nodes in the node's own set. 0 to 1. `NA` if the set has fewer than 3 nodes |
| `betweenness_rank` | integer | Rank of `betweenness_norm` in the set; 1 = highest; tied values take the lowest rank number |
| `linchpin` | logical | `betweenness_rank` ≤ 3 and `betweenness_norm` > 0 (Decision 19 point 6; 3 is a judgement value) |
| `cut_node` | logical | Articulation point: without the node, its set divides. Not a condition for `linchpin` |
| `isolated` | logical | `degree` 0 |
| `pendant` | logical | `degree` 1 |
| `cheapest_link_rkm` | numeric | Lowest edge weight of the node, resistance-km. `NA` at degree 0 |
| `cheapest_link_rank` | integer | Rank over all nodes; 1 = the highest `cheapest_link_rkm` |
| `set_id_nocross`, `set_size_nocross` | integer | The set of the node in the second run, without the pairs that have `cross_group == TRUE` (Decision 19 point 9; baseline only) |
| `betweenness_norm_nocross`, `betweenness_rank_nocross`, `linchpin_nocross` | numeric / integer / logical | The same metrics in the second run |
| `cross_group_dependent` | logical | `linchpin` and not `linchpin_nocross` |
| `betweenness_norm_noghm`, `_road15`, `_road50` | numeric | `betweenness_norm` on each variant surface (Decision 19 point 10) |
| `linchpin_noghm`, `_road15`, `_road50` | logical | `linchpin` on each variant surface |
| `stable_linchpin` | logical | A linchpin on the baseline and on all three variants |

## tbl_13_network_threshold_scan.csv  *(Week 11 — built, task 11.3)*

Written by `scripts/07_connectivity.R` STEP 11.2 (Decision 19 point 8). One
row per baseline edge (73), in cost order (a tie: the lowest `pair_id`).
**Descriptive: no threshold is chosen and no link is removed.**

**As built (2026-10-04):** 44 joining edges; 3 sets at the end. The last
joins are Similipal–Sundarbans (2,691), Valmiki–Dudhwa (4,186) and
Sariska–Rajaji (5,637 resistance-km).

| Field | Type | Meaning |
|---|---|---|
| `step` | integer | Position in cost order |
| `pair_id`, `from_name`, `to_name` | — | The pair that the edge traces to |
| `threshold_rkm` | numeric | The cost of this edge, resistance-km |
| `n_sets` | integer | Number of sets when only the edges up to this one are in the graph (47 with no edge) |
| `largest_set_nodes` | integer | Size of the largest set at this step, nodes |
| `joins_sets` | logical | The edge joins two sets at this step (= `in_mst` in the link table) |

## tbl_13_network_variant_comparison.csv  *(Week 11 — built, task 11.4)*

Written by `scripts/07_connectivity.R` STEP 11.3 (Decision 19 point 10). One
row per variant. Each variant graph is built by the same rules as the
baseline and is compared with the baseline only.

**As built (2026-10-04):** `noghm` ρ 0.941, 7 of 8 retained — robust;
`road15` ρ 0.979, 8 of 8 — robust; `road50` ρ 0.995, 7 of 8 — robust. The
sets are the same on all three. Labels by choice (console; no column): gHM
multiplier robust; road value robust.

| Field | Type | Meaning |
|---|---|---|
| `variant` | character | `noghm`, `road15` or `road50` |
| `tests` | character | The choice that the variant tests: gHM multiplier (Decision 14) or road value (Decision 15) |
| `n_edges_baseline`, `n_edges_variant` | integer | Edges of the two graphs |
| `n_edges_changed` | integer | Node pairs with an edge on one surface only, or an edge from a different `pair_id` (descriptive) |
| `sets_same` | logical | The nodes divide into the same sets |
| `n_nodes_compared` | integer | Nodes with `betweenness_norm` on both surfaces |
| `rho` | numeric | Spearman rank correlation of `betweenness_norm`, baseline against variant (tied values take their average rank) |
| `n_linchpins_baseline`, `n_linchpins_retained`, `linchpin_retention` | integer / integer / numeric | Baseline linchpins; those that are linchpins on the variant; their ratio |
| `cut_nodes_same` | logical | The cut-node set is the same (descriptive) |
| `linchpins_lost`, `linchpins_gained` | character | Node names, `;`-separated (descriptive) |
| `label` | character | `robust` if `sets_same` and `rho` ≥ 0.9 and `linchpin_retention` ≥ 2/3, else `sensitive` (fixed in Decision 19; 0.9 and 2/3 are judgement values) |

## tbl_13_network_qa.csv  *(Week 11 — built, task 11.5)*

Written by `scripts/07_connectivity.R` STEP 11.4 (Decision 19 point 11;
process choice q1). One row per check (91 as built). The table is written
first; then any failed check stops the script.

**As built (2026-10-04):** 91 of 91 pass — test graph 1; `baseline` 27;
`noghm`, `road15`, `road50` 19 each; all 6.

| Field | Type | Meaning |
|---|---|---|
| `surface` | character | `test graph` (the hand-computed self-test), `baseline`, `noghm`, `road15`, `road50`, or `all` |
| `check` | character | What was checked: the 10 construction checks of a surface; 7 result checks on its metrics; the betweenness identity (the sum of betweenness in a set = the nodes between the ends of the shortest paths, from `igraph::all_shortest_paths()`); the edge weights against the layer; for the baseline, the blocks, bridges, second run and scan; for `all`, `stable_linchpin`, the labels and the row counts of the tables on disk |
| `value` | character | The value that the check found |
| `pass` | logical | Result of the check |

## lcp_pair_zones_1km_7755.tif  *(data/interim; Week 10, task 10.4 — QA only)*

The allocation zones of STEP 10.1 on the 1 km EPSG:7755 grid. Value =
`unit_id` of the nearest reserve; `NA` off the footprint. `INT2U`. Not an
analysis output; kept to check the pairs by eye.

## cov_roadbarrier_class_1km_7755.tif  *(data/interim; Week 12 — built, task 12.2)*

Written by `scripts/07_connectivity.R` STEP 12.1 (Decision 20 point 1;
`R/00_functions_pinch.R`) when `RUN_ROAD_CELLS` is `TRUE`; read from disk
when it is `FALSE`. The barrier-road cells of Decision 15 on the surface
grid, with the highest road class in each cell. `INT1U`, read-back verified.
The cells are the cells that STEP 9.6 raised to the road value: the same
classes (`ROAD_BARRIER_CLASSES`, each `_link` ramp in its parent class) and
the same rasterise rule (`touches = TRUE`), masked to the footprint. They
come from geometry, so one raster serves all four surfaces. A guard stops
the script if the cell count is not `n_road_cells` of
`tbl_11_resistance_qa.csv`.

**As built (2026-10-10):** 535,592 road cells (17.5 % of the 3,067,467
footprint cells) from 444,234 barrier-road features. By value: 1 motorway
9,240; 2 trunk 155,723; 3 primary 168,278; 4 secondary 202,351.

| Band | Type | Meaning |
|---|---|---|
| `rank_motorway_trunk_primary_secondary` | integer, 1–4 | `road_class_top` as a rank: the highest barrier class that touches the cell, in the order of `PINCH_ROAD_CLASS_ORDER` (1 = motorway, 2 = trunk, 3 = primary, 4 = secondary). `NA` on a cell that is not a barrier-road cell, and outside the footprint. The band name records the class order; the guard compares it with the config. The class is a description, not a traffic volume, and it is in no rule (Decision 20) |

## tbl_14_road_crossings.csv  *(Week 12 — built, tasks 12.3–12.4)*

Written by `scripts/07_connectivity.R` STEP 12.2 and written again by STEP
12.3 with `site_id` (Decision 20 points 2, 3 and 7;
`R/00_functions_pinch.R`). One row per road crossing of a **baseline**
in-network path (`link_role` `edge` or `parallel`). A crossing is one
unbroken run of barrier-road cells in the cell list of a path; the cell list
holds the path cells and the two middle cells of each knight step. A
crossing is a modelled place, not an observed one. **The table gives the
position only as a 10 km grid cell** (sensitive-data policy §3); the 1 km
cells are in `lcp_road_crossings_7755.gpkg`.

**As built (2026-10-10):** 556 crossings on 74 of 76 paths (two paths have
none); 765 road cells; cells per crossing median 1, maximum 7; `edge` 545,
`parallel` 11; motorway 10, trunk 234, primary 171, secondary 141.

| Field | Type | Meaning |
|---|---|---|
| `crossing_id` | character | `<pair_id>-<run number along the path>`, from the source reserve of the path |
| `site_id` | integer | The site of the crossing (`tbl_14_pinch_points.csv`) |
| `pair_id`, `surface`, `from_unit_id`, `from_name`, `to_unit_id`, `to_name`, `from_node_id`, `to_node_id`, `link_role`, `is_bridge` | — | The link, from `tbl_13_network_links.csv`. `is_bridge` is `NA` for a `parallel` link |
| `lit_flag` | logical | The link is in `PINCH_LIT_FLAG_PAIRS`: no literature support, or a described barrier (Decision 20 point 2) |
| `run_no` | integer | Number of the crossing along the path |
| `n_cells` | integer | Barrier-road cells in the run. A high value shows a path that goes along a road |
| `road_class_top` | character | The highest road class in the run (motorway, trunk, primary, secondary). A description; not a traffic volume; in no rule |
| `in_reserve_unit_ids` | character | `unit_id`s of the reserves whose footprint cells the run holds, `;`-separated; empty if none. The cells count (Decision 20 point 3) |
| `grid10_id` | integer | Cell number of the 10 km publish grid (the analysis grid aggregated by 10 from its top-left corner; 310 rows × 287 columns) that holds the middle cell of the run |
| `grid10_x_km`, `grid10_y_km` | numeric | Centre of that 10 km cell, EPSG:7755, km |
| `state` | character | State of the middle cell (Natural Earth, `boundary_states_7755.gpkg`) |
| `district`, `district_code` | character | District of the middle cell and its 2011 census code (DataMeet Census-2011 layer; the names are not unique). State and district come from two layers and can disagree at a border |

## tbl_14_pinch_points.csv  *(Week 12 — built, tasks 12.4–12.5)*

Written by `scripts/07_connectivity.R` STEP 12.3 (Decision 20 points 4, 5
and 7). **One row per site** of the baseline surface — pinch points and
other sites; filter on `pinch_point`. A site is a connected set of crossings
joined at a distance of at most 5 km (`PINCH_SITE_MERGE_KM`, cell centres).
Sorted by `pinch_tier`, then `site_id`. STEP 12.4 writes the table again
with the variant columns.

**"Pinch point" here** = a site on a bridge edge of the network, or a site
that two or more edges use. It is **not** the pinch point of circuit-theory
mapping (a narrow part of a corridor with high current flow): a least-cost
path has no width.

**As built (2026-10-10):** 365 sites; 200 pinch points (tier 1: 3, tier 2:
98, tier 3: 99); `on_bridge` 101, `shared` 102. 98 of the 200 pinch points
have `n_variants_near` 3; 3 have 0.

| Field | Type | Meaning |
|---|---|---|
| `site_id` | integer | 1 to n, in the order of the lowest 1 km cell number of each site |
| `surface` | character | `baseline` |
| `pinch_point` | logical | `on_bridge` or `shared` (Decision 20 point 5) |
| `pinch_tier` | integer | 1 = both flags; 2 = `on_bridge` only; 3 = `shared` only; `NA` = not a pinch point. Sites in one tier have no order between them |
| `on_bridge` | logical | A bridge edge (Decision 19) uses the site: `n_bridges` ≥ 1 |
| `shared` | logical | `n_edges` ≥ 2 (`PINCH_SHARED_MIN_EDGES`) |
| `n_crossings`, `n_links`, `n_edges`, `n_bridges` | integer | Crossings in the site; different links (`pair_id`s); of those, `edge` links; of those, bridge edges. A `parallel` link is a link but not an edge |
| `n_cells`, `span_km` | integer / numeric | Distinct road cells of the site; the longest distance between two of its cell centres (0 for one cell). A long span is a chain of joined crossings |
| `road_class_top` | character | The highest road class in the site (a description, not in the rule) |
| `in_reserve_unit_ids` | character | Reserves whose footprint cells the site holds |
| `lit_flag`, `lit_flag_any` | logical | The site has an edge and each of its edges has `lit_flag`; one or more of its edges has it |
| `pair_ids`, `edge_pair_ids`, `bridge_pair_ids` | character | `pair_id`s of the links, the edges and the bridge edges of the site, `;`-separated |
| `links` | character | The links by name, `; `-separated |
| `grid10_id`, `grid10_x_km`, `grid10_y_km` | integer / numeric | The 10 km cell that holds the mean of the distinct cell centres of the site (a mean on a grid line goes to the cell to the east or south) |
| `state`, `district`, `district_code` | character | Of the mean position |
| `near_pinch_noghm`, `near_pinch_road15`, `near_pinch_road50` | logical | A pinch point of that variant surface is within 5 km of the site (`PINCH_COMPARE_D_KM`; cell centres). Written by STEP 12.4 |
| `n_variants_near` | integer | The number of variants (0 to 3) with a pinch point near the site. A count, not a label |

## tbl_14_pinch_link_summary.csv  *(Week 12 — built, task 12.4)*

Written by `scripts/07_connectivity.R` STEP 12.3 (process choice C1). One row
per baseline link with crossings computed (76: 73 `edge`, 3 `parallel`). No
position.

| Field | Type | Meaning |
|---|---|---|
| `pair_id`, `surface`, `from_unit_id`, `from_name`, `to_unit_id`, `to_name`, `from_node_id`, `to_node_id`, `link_role`, `is_bridge`, `cost_rkm`, `path_km` | — | The link, from `tbl_13_network_links.csv` |
| `lit_flag` | logical | The link is in `PINCH_LIT_FLAG_PAIRS` |
| `n_crossings`, `n_road_cells` | integer | Crossings of the path; barrier-road cells in its cell list |
| `n_sites` | integer | Sites that the path uses |
| `n_pinch_points`, `n_pinch_tier1`, `n_pinch_tier2`, `n_pinch_tier3` | integer | Of those sites, the pinch points, and by tier. A site counts for each link that uses it, so the column totals are above the number of sites |

## tbl_14_pinch_variant_comparison.csv  *(Week 12 — built, task 12.5)*

Written by `scripts/07_connectivity.R` STEP 12.4 (Decision 20 point 6). One
row per variant surface; each variant is compared with the baseline only. No
position. The crossings, sites and pinch points of a variant come from its
own paths, edges and bridges.

**As built (2026-10-10):** `noghm` site overlap 0.520, sensitive; `road15`
0.866, robust; `road50` 0.820, robust. By choice: gHM multiplier sensitive;
road value robust.

| Field | Type | Meaning |
|---|---|---|
| `variant`, `tests` | character | `noghm`, `road15` or `road50`; the choice that the variant tests (gHM multiplier, Decision 14; road value, Decision 15) |
| `n_paths`, `n_bridge_edges` | integer | In-network paths with crossings computed on the variant; bridge edges of its graph |
| `n_crossings`, `n_sites`, `n_pinch_points`, `n_pinch_tier1`, `n_pinch_tier2`, `n_pinch_tier3` | integer | Results on the variant surface |
| `n_pinch_points_baseline` | integer | Pinch points on the baseline (the same in each row) |
| `share_base` | numeric | Baseline pinch points with a variant pinch point within 5 km ÷ baseline pinch points |
| `share_variant` | numeric | Variant pinch points with a baseline pinch point within 5 km ÷ variant pinch points |
| `site_overlap` | numeric | min(`share_base`, `share_variant`). `NA` if a surface has no pinch point |
| `site_overlap_5km`, `site_overlap_10km` | numeric | The same overlap at 5 km and 10 km (descriptive; no limit) |
| `all_sites_share_base`, `all_sites_share_variant`, `all_sites_overlap` | numeric | The same at 5 km for all sites, not only pinch points (descriptive) |
| `n_base_tier12_not_near` | integer | Baseline tier-1 and tier-2 pinch points with no variant pinch point within 5 km |
| `base_tier12_not_near_by_link` | character | Those sites counted by their link list; entries divided by " \| " |
| `label` | character | `robust` if `site_overlap` ≥ 2/3 (`PINCH_COMPARE_ROBUST_MIN_OVERLAP`); else `sensitive`. Fixed in Decision 20 before any crossing |
| `choice_label` | character | The label of the choice: `robust` only if each variant that tests the choice is robust |

## tbl_14_pinch_qa.csv  *(Week 12 — built, task 12.6)*

Written by `scripts/07_connectivity.R` STEP 12.5 (the QA list of Decision
20). One row per check. The table is written first; then any `FALSE` in
`pass` stops the script. No position.

**As built (2026-10-10):** 74 rows, 74 pass — `test case` 3, `roads` 6,
`baseline` 15, `noghm` 12, `road15` 12, `road50` 12, `all` 14.

| Field | Type | Meaning |
|---|---|---|
| `surface` | character | `test case` (the hand-made self-tests of STEPs 12.2–12.4), `roads` (the road-cell guard of STEP 12.1), `baseline`, `noghm`, `road15`, `road50`, or `all` (the comparison; the tables and the 1 km file on disk) |
| `check` | character | What is checked |
| `value` | character | The value that the check found (for example "765 road cells in the lists, 765 crossing cells") |
| `pass` | logical | `TRUE` if the check holds |

## tbl_03_reserve_network.csv  *(Week 12 — built, task 12.7; publishable)*

Written by `scripts/07_connectivity.R` STEP 12.6 (Decision 20 point 7). The
publishable network table. **One row per network reserve (56), but the values
are per node (47):** the reserves of one block share the values of their
node. Count nodes by `node_id`, not by rows. All values are for the baseline
surface. **No position.** The publish check `assert_publishable_table()`
(`R/00_functions_sensitive.R`) runs before the file is written.

**"Pinch point" here** = a place where a barrier road meets a modelled
least-cost path, at a site on a bridge edge of the network or a site that
two or more edges use (Decision 20 point 5). It is **not** the pinch point of
circuit-theory mapping. A path and a crossing are modelled, not observed.

**How the counts are made:** a site on an edge counts for the two nodes of
the edge; a site that two edges of one node use counts one time for that
node. The node counts do not add up to the number of sites. The count is not
an order of nodes: a node with more edges or longer edges can have more
crossings.

**As built (2026-10-10):** 56 rows, 47 nodes; 42 nodes with a pinch point on
an edge; 7 nodes with a tier-1 pinch point.

| Field | Type | Meaning |
|---|---|---|
| `unit_id`, `unit_name`, `state`, `network_group` | — | The reserve, its state (reserve layer) and its reporting group |
| `node_id`, `node_name`, `block_size` | integer / character / integer | As in `tbl_13_network_metrics.csv` |
| `set_id`, `set_size` | integer | The connected set of the node (1 = the largest) and its size in nodes |
| `degree` | integer | Number of edges of the node |
| `betweenness_norm`, `betweenness_rank` | numeric / integer | As in `tbl_13_network_metrics.csv`; `betweenness_norm` to 4 decimal places |
| `linchpin` | logical | `betweenness_rank` ≤ 3 and `betweenness_norm` > 0 (Decision 19 point 6; 3 is a judgement value — read with `set_size`) |
| `cross_group_dependent` | logical | A linchpin only when the cross-group links are in the graph |
| `stable_linchpin` | logical | A linchpin on the baseline and on all three variants |
| `cut_node`, `pendant`, `isolated` | logical | Without the node, its set divides; `degree` 1; `degree` 0 |
| `cheapest_link_rkm`, `cheapest_link_rank` | numeric / integer | Lowest edge weight of the node (resistance-km, 1 decimal place); rank over all nodes, 1 = the highest value |
| `n_bridge_edges` | integer | Edges of the node that are bridges |
| `n_crossings` | integer | Road crossings on the edges of the node |
| `n_sites` | integer | Sites that the edges of the node use (pinch points and other sites) |
| `n_pinch_points` | integer | Of those, pinch points; = the sum of the three tier columns |
| `n_pinch_tier1`, `n_pinch_tier2`, `n_pinch_tier3` | integer | Pinch points by tier: 1 = on a bridge edge and shared; 2 = on a bridge edge only; 3 = shared only |

## tbl_03b_pinch_points.csv  *(Week 12 — built, task 12.7; publishable)*

Written by `scripts/07_connectivity.R` STEP 12.6 (Decision 20 point 7). The
publishable pinch-point table, companion to `tbl_03`. **One row per baseline
pinch point, all tiers** (author choice 2026-10-10), sorted by `pinch_tier`,
then `site_id`. The rows are the pinch points of `tbl_14_pinch_points.csv`;
the fields have the same meaning as there. **Position: the 10 km grid cell
with state and district only** (sensitive-data policy §3); the publish check
`assert_publishable_table()` runs before the file is written.

**"Pinch point" here** — see `tbl_03_reserve_network.csv`. Sites in one tier
have no order between them. The road class is a description; it is not in
the rule.

**As built (2026-10-10):** 200 rows — tier 1: 3, tier 2: 98, tier 3: 99.

| Field | Type | Meaning |
|---|---|---|
| `site_id` | integer | Key to `tbl_14_pinch_points.csv` and `tbl_14_road_crossings.csv` |
| `pinch_tier` | integer | 1 = both flags; 2 = `on_bridge` only; 3 = `shared` only |
| `on_bridge`, `shared` | logical | A bridge edge uses the site; two or more edges use it |
| `n_edges`, `n_bridges` | integer | Edges that use the site; of those, bridge edges |
| `links` | character | The links of the site by name, `; `-separated |
| `road_class_top` | character | The highest road class in the site |
| `in_reserve_unit_ids` | character | Reserves whose footprint cells the site holds |
| `lit_flag`, `lit_flag_any` | logical | Each edge of the site has `lit_flag` (no literature support, or a described barrier); one or more has it |
| `state`, `district`, `district_code` | character | Of the site position (Natural Earth states; DataMeet Census-2011 districts) |
| `grid10_id`, `grid10_x_km`, `grid10_y_km` | integer / numeric | The 10 km cell of the site and its centre (EPSG:7755, km) |
| `near_pinch_noghm`, `near_pinch_road15`, `near_pinch_road50` | logical | A pinch point of that variant surface is within 5 km of the site |
| `n_variants_near` | integer | The number of variants (0 to 3) with a pinch point near the site. A count, not a label |

## tbl_03_notes.md  *(Week 12 — built, task 12.10; publishable)*

Written by `scripts/07_connectivity.R` STEP 12.6 (part 12.6e), next to
`tbl_03_reserve_network.csv` and `tbl_03b_pinch_points.csv`. **A note file,
not a data table** (Decision 20 point 5: each table says what a pinch point
is here; a CSV file has no place for a note; author choice 2026-10-10). The
script writes it again on each run: do not edit it by hand.

- **Contents:** what a pinch point is in these tables (and that it is not
  the pinch point of circuit-theory mapping); barrier road, site and bridge
  link; the three tiers; the limits (modelled paths, India-only surface,
  10 km position, the variant result, the linchpin label, the node counts);
  the counts of the run.
- **Source of each value:** a config value (`PINCH_*`, `NET_LINCHPIN_TOP_N`)
  or a count of the run. ASCII text. No position.
- **As built (2026-10-10):** 32 lines.

## Output figure — fig_03  *(Week 12 — built, task 12.8)*

Not a data layer. **`outputs/figures/fig_03_reserve_network.png`**, written by
`scripts/07_connectivity.R` STEP 12.7 (Decision 20 point 7). A static map at
national scale, 11 × 10.6 in at 200 dpi (2200 × 2120 pixels). Settings:
`PINCH_FIG_*` in `R/00_config.R`.

- **Nodes** (47), at the centroid of the reserve polygons of the node: a
  linchpin on all four surfaces (filled circle); a linchpin only with the
  cross-group links in the graph (`cross_group_dependent`; filled diamond); a
  linchpin that is not `stable_linchpin` (open circle); other node; pendant
  node; a ring for a cut node. Each linchpin has a number; the list on the
  map gives the names by set.
- **Lines:** the 73 baseline edge paths (`link_role` `edge`). The bridge
  links are thick and dark. The lines are modelled least-cost paths, not
  observed movement; they are drawn in this static figure only
  (sensitive-data policy §3).
- **Pinch points** (200, all tiers; author choice 2026-10-10): triangles at
  the centre of the 10 km cell, read from `tbl_03b_pinch_points.csv` only.
  Tier 1 is large with an outline; tier 2 is medium; tier 3 is small and
  pale. Marks in the same cell or in adjacent cells overlap: the 200 pinch
  points are in 194 cells, and the 3 tier-1 pinch points show as 2 marks.
- **Caption:** the paths are modelled; the surface is India-only; what a
  pinch point is here (not the pinch point of circuit-theory mapping); the
  limit of the linchpin label; the variant result; the reserves that are not
  in the network; the data sources. **The title, the subtitle and the
  caption are draft text of the drafting chat; the author keeps the draft
  for now (2026-10-10).** Each number in them is read from the objects of
  the run.
- **Colours:** the site symbology of `scripts/05` (same hex values) and
  mixes of them. Each class has a shape or a size of its own.

## Output figures — fig_04, fig_05, fig_06  *(Week 16 — built, task 16.4)*

Not data layers. Written by `scripts/09_model_suitability.R` STEP 16.2
(Decision 25 points 3 to 6; Decision 26 point 7). Static maps at national
scale, 11 × 10.6 in at 200 dpi (2200 × 2120 pixels), in the frame of
`fig_03`. Settings: `SDM_PUB_*`, `GISTAR_PUB_*` and `FIG_*` in
`R/00_config.R`; the functions in `R/00_functions_fig.R`.

- **`outputs/figures/fig_04_suitability_classes.png`:** the 6,969 model
  cells in five classes of equal size by rank (viridis). The legend gives
  the classes by rank and no model value.
- **`outputs/figures/fig_05_suitability_value.png`:** the model output
  (cloglog, 0 to 1) on a continuous viridis scale. The legend label is
  `SDM_PUB_VALUE_LABEL`.
- **On `fig_04` and `fig_05`:** a diagonal hatch on the 32 cells outside
  the training range of one or more covariates, and a key box for it.
- **`outputs/figures/fig_06_effort_gistar.png`:** the `effort_inat` Gi\* at
  50 km by class (`hot`, `cold`, `not_significant`, `few_neighbours`;
  `FIG_GISTAR_COLOURS`), with the count of each class in the legend. No
  tiger record.
- **On all three:** the reserve outlines (the core polygons; a white line
  under the ink line), the state lines (white), and blank land where a
  cell is not a model cell. No point, no presence mark, no background
  mark.
- **Inputs (k1 of task 16.2):** `fig_04` and `fig_05` read the prediction
  layer, the grid layer, the reserve layer and the state layer; `fig_06`
  reads `hot_effort_inat_cell02.csv`, the grid layer, the reserve layer
  and the state layer. The caption values come from five `tbl_16` tables,
  `tbl_18_gistar.csv` and the two GBIF DOI files. The console prints each
  read.
- **Caption:** the items of Decision 25 point 5 (`fig_04`, `fig_05`) and
  of Decision 26 point 7 (`fig_06`). **The title, the subtitle and the
  caption are draft text of the chat (d1); the author's edit is open.**
  Each number in them is read from a table or a layer of the run.

## Output figures — fig_07, fig_08  *(Week 17 — built, task 17.5)*

Not data layers. Written by `scripts/10_check_sdm_connectivity.R` STEP 17.3
(Decision 27 points 9 and 10; task 17.5). Static maps at national scale,
11 × 10.6 in at 200 dpi (2200 × 2120 pixels), in the frame of
`fig_04`–`fig_06` (`fig_frame_paths()` in `R/00_functions_fig.R`; FR1,
SZ1). Settings: `SDMRES_FIG*` and `FIG_*` in `R/00_config.R`.

- **`outputs/figures/fig_07_sdm_current.png`:** the phase-1 total current
  of the `main` surface (94 pairs) on the 6,969 model cells, in five
  classes of equal size by rank (inferno; PL1, FC1). The legend gives the
  classes by rank and no value. The 97 Stage-2 baseline paths in cyan on
  an ink casing (L7a).
- **`outputs/figures/fig_08_sdm_paths.png`:** the 94 phase-1 paths of the
  `main` surface (purple, solid) and the 97 Stage-2 baseline paths (grey,
  dashed, drawn on top; L8a) on the state fill; no cells (F2; R3).
- **On both:** the hatch of the 32 cells outside the training range and
  its key box; the reserve outlines; the state lines (white). No point, no
  presence mark, no background mark.
- **Inputs (the read guard of k1 of task 16.2):** the grid layer, the
  state layer and the two GBIF DOI files. The paths, the currents and the
  reserves come from the objects of STEPs 17.1–17.2 in memory; the Stage-2
  layer is read with the fields of the comparison only. The console prints
  each read.
- **Caption:** the items of Decision 27 point 10 and the labels of point 7.
  **The title, the subtitle and the caption are draft text of the chat;
  the author's edit is open.** Each number in them is read from a table or
  a layer of the run.

## lcp_road_crossings_7755.gpkg  *(data/processed; Week 12 — built, tasks 12.3–12.5; gitignored)*

Written by `scripts/07_connectivity.R` STEPs 12.2 and 12.3 (layer `baseline`)
and STEP 12.4 (layers `noghm`, `road15`, `road50`; the same fields without
`is_mid`). **One point per crossing cell, at the
1 km cell centre. This file holds 1 km positions: it is never published and
never committed** (Decision 20 point 7; sensitive-data policy §3). It is for
checks by eye in a GIS.

**As built (2026-10-10):** `baseline` 765 points; `noghm` 608; `road15` 856;
`road50` 687.

| Field | Type | Meaning |
|---|---|---|
| `crossing_id`, `pair_id`, `surface`, `site_id` | — | Keys to `tbl_14_road_crossings.csv` and `tbl_14_pinch_points.csv` |
| `seq` | integer | Position of the cell in its run |
| `cell` | integer | Cell number of the 1 km EPSG:7755 grid |
| `class_rank`, `road_class` | integer / character | The highest road class of the cell (`cov_roadbarrier_class_1km_7755.tif`) |
| `is_vertex` | logical | `TRUE` if the cell is a path vertex; `FALSE` if it is a middle cell of a knight step |
| `reserve_unit_ids` | character | Reserves whose footprint holds the cell |
| `is_mid` | logical | The middle cell of the run (the position that the table generalises) |

## occ_tiger_gbif_clean_7755.gpkg  *(data/processed; Week 13 — built, task 13.3; gitignored)*

Written by `scripts/08_prepare_occurrences.R` STEP 13.2 (Decision 21). One
point per tiger record that passes the nine rule steps, at its GBIF position
in EPSG:7755. **Precise positions (policy tier T2): never published and never
committed.** The 1 km set is `uncert_set == "1km"`; the 5 km set is all
records (Decision 21 point 3).

**As built (2026-10-17):** 300 records — 45 with `uncert_set` `1km` (17
cells), 255 with `5km` (the 5 km set: 300 records in 44 cells).

*(Replaces the placeholder entry of 2026-09-06, which had the fields
`gbif_id`, `coord_uncert_m`, `obscured` and `source`. The obscured records are
a separate layer.)*

| Field | Type | Meaning |
|---|---|---|
| `gbifID` | character | GBIF occurrence key |
| `datasetKey` | character | GBIF dataset key |
| `basisOfRecord` | character | GBIF record type (one of `OCC_BASIS_KEEP`) |
| `year` | integer | Year of the record (2006–2022) |
| `uncert_m` | numeric | `coordinateUncertaintyInMeters`, above 0 and ≤ 5,000 |
| `uncert_set` | character | `1km` (≤ 1,000 m) or `5km` (above 1,000 m, ≤ 5,000 m) |
| `cell_1km` | integer | Cell number of `cov_stack_1km_7755.tif` (a complete-case cell) |

## occ_tiger_gbif_obscured_7755.gpkg  *(data/processed; Week 13 — built, task 13.3; gitignored)*

Written by `scripts/08` STEP 13.2. The obscured set of Decision 21 point 4:
the iNaturalist tiger records that step 6 removes with an uncertainty of
25,000 m or more (`OCC_OBSCURED_MIN_UNCERT_M`). The point is the public
position, a random point in a 0.2° cell. Policy tier T1. **Never a 1 km
presence.** Steps 7 to 9 are not applied.

**As built (2026-10-17):** 884 records in 104 cells of 0.2°.

| Field | Type | Meaning |
|---|---|---|
| `gbifID`, `datasetKey`, `year` | — | As in the clean layer |
| `uncert_m` | numeric | `coordinateUncertaintyInMeters` (25,000 m or more) |
| `cell02_lon_deg`, `cell02_lat_deg` | numeric | South-west corner (degrees, WGS 84) of the 0.2° cell that holds the public position |

## effort_background_tgs_clean_7755.gpkg  *(data/processed; Week 13 — built, task 13.4; gitignored)*

Written by `scripts/08` STEP 13.3. The Mammalia background after the same nine
steps, values and order (Decision 21 point 7).

**As built (2026-10-17):** 23,901 records — 20,905 with `uncert_set` `1km`
(4,554 cells), 2,996 with `5km`; 6,082 records of the 1 km set with
`ds_match` (417 cells).

| Field | Type | Meaning |
|---|---|---|
| `gbifID`, `datasetKey`, `basisOfRecord`, `year` | — | As in the clean tiger layer |
| `order`, `family` | character | GBIF backbone order and family (can be empty) |
| `uncert_m`, `uncert_set`, `cell_1km` | — | As in the clean tiger layer |
| `ds_match` | logical | `TRUE` if the dataset holds one or more records of the tiger 1 km set (`OCC_BG_MATCH_MIN_TIGER`); the matched background |

## effort_background_inat_cell02_7755.gpkg  *(data/processed; Week 14 — built, task 14.2; gitignored)*

Written by `scripts/08` STEP 13.3 (since 2026-10-25; process choice w2 of
task 14.2). The background of the Week-14 model (Decision 23 r2): the clean
records of the iNaturalist dataset (`SDM_BG_DATASET_KEY`), all Mammalia
except the tiger, in two parts, each with the 0.2° cell of its GBIF
coordinates (`occ_cell02()`; a coordinate on an edge goes to the cell north
or east of it). Read by `scripts/09`.

**As built (2026-10-25):** 16,806 records — part `obscured` 7,029 records
in 825 cells of 0.2°; part `uncert` 9,777 records (7,238 with `uncert_set`
`1km`, 2,539 with `5km`).

| Field | Type | Meaning |
|---|---|---|
| `gbifID`, `datasetKey`, `order`, `family`, `year`, `uncert_m` | — | As in the clean background layer |
| `part` | character | `obscured`: removed at step 6 and in the obscured set by the rule of Decision 21 point 4 (the obscured background; Week 13 only counted it). `uncert`: a record of the clean background with `uncert_set` in `SDM_BG_UNCERT_SETS` (the 5 km background). A record is in one part only |
| `uncert_set` | character | `1km` or `5km` for part `uncert`; `NA` for part `obscured` |
| `cell02_lon_deg`, `cell02_lat_deg` | numeric | South-west corner (degrees, WGS 84) of the 0.2° cell of the GBIF coordinates |

## sdm_grid_cell02_7755.gpkg  *(data/processed; Week 14 — built, task 14.4; gitignored)*

Written by `scripts/09` STEP 14.1 (Decision 23 points 2 and 3; process
choices g1 and k1). One polygon per 0.2° cell of the iNaturalist obscuring
grid that holds the centre of one or more complete-case 1 km cells of
`cov_stack_1km_7755.tif`. The polygon is the 0.2° cell in WGS 84, with each
edge cut every 0.01°, converted to EPSG:7755. **No presence or background
flag** (no tiger position; tier T0). The switch `RUN_GRID` of `scripts/09`
writes it again.

**As built (2026-10-25):** 7,450 cells; 6,969 model cells.

| Field | Type | Meaning |
|---|---|---|
| `id` | integer | Cell id = `iy` × 100000 + `ix` (`sdm_cell_id()`). A position at 0.2°: never in a table |
| `ix`, `iy` | integer | Column and row of the cell: the south-west corner is (`ix` × 0.2°, `iy` × 0.2°) |
| `n_cc` | integer | Number of complete-case 1 km cells with their centre in the cell (the record rule, `occ_cell02()`) |
| `area_km2` | numeric | Area of the polygon in EPSG:7755 units (km²) |
| `share` | numeric | `n_cc` × 1 km² ÷ `area_km2` (can be a little above 1) |
| `model` | logical | `share` ≥ `SDM_CELL_MIN_COVER` (0.5): a model cell (Decision 23 v1) |

## sdm_cellid_1km_7755.tif  *(data/processed; Week 14 — built, task 14.4; gitignored)*

Written by `scripts/09` STEP 14.1 (process choice k1). The grid of
`cov_stack_1km_7755.tif`: one band `cell02_id`, INT4S. Each complete-case
1 km cell holds the `id` of its 0.2° cell (all cells of the grid, model or
not); `NA` elsewhere. For the covariate summaries of the model cells
(STEP 14.2). Read back after the write; a guard checks the count of each id
against `n_cc` of the grid.

**As built (2026-10-25):** 3,067,467 cells with a value (the complete-case
count of `tbl_10`), 7,450 different ids.

## sdm_covariates_cell02.csv  *(data/processed; Week 14 — built, task 14.5; gitignored)*

Written by `scripts/09` STEP 14.2 (Decision 24 points 1, 2 and 10; process
choice q1). One row per model cell (Decision 23 point 3), ordered by `id`:
the summaries over the complete-case 1 km cells of the cell
(`sdm_cellid_1km_7755.tif`). **No presence or background flag** (no tiger
position; tier T0). It holds the 0.2° cell id, so it stays under `data/`;
no table holds a row of it. The switch `RUN_COVARIATES` of `scripts/09`
writes it again. With `FALSE`, STEP 14.2 reads it, and a guard checks that
each model cell is in it once and that its `n_cc` values give the count of
STEP 14.1.

**As built (2026-10-25):** 6,969 rows.

| Field | Type | Meaning |
|---|---|---|
| `id` | integer | Cell id, as in `sdm_grid_cell02_7755.gpkg`. A position at 0.2°: never in a table |
| `n_cc` | integer | Complete-case 1 km cells of the model cell |
| `ghm_mean` | numeric | Mean of `ghm` over the complete-case cells |
| `elev_mean` | numeric | Mean of `elev` (m) over the cells that are not water (class 80), with each value below 0 m set to 0 m (Decision 24 z1) |
| `slope_mean`, `tri_mean` | numeric | Mean of `slope` (degrees) and of `tri` over the cells that are not water |
| `droad_km_mean` | numeric | Mean of `dist_road_m` ÷ 1,000 (km) over the complete-case cells |
| `lc_forest`, `lc_open`, `lc_crop`, `lc_built` | numeric | Share of the complete-case cells (water included) in the land-cover groups of `SDM_LC_GROUPS`: classes 10 and 95; 20, 30 and 90; 40; 50 |
| `settl_mean` | numeric | Mean of `kde_settlement_citytown_1km_7755.tif` over the complete-case cells. The bias covariate of the sensitivity run `bias_settlement`; not a candidate |
| `z1_water_excl` | integer | Water 1 km cells not used in the terrain means |
| `z1_elev_floored` | integer | 1 km cells used in `elev_mean` with a value raised to 0 m |
| `water_only` | logical | `TRUE` if the model cell has water cells only; its terrain means then use the water cells (Decision 24 z1) |

## tiger_sdm_maxnet_cell02_<date>.rds  *(data/processed; Week 14 — built, task 14.5; gitignored)*

Written by `scripts/09` STEP 14.2 with `save_model(..., species = "tiger",
model = "sdm_maxnet_cell02", dir = DIR_PROCESSED)` (Decision 24 point 11;
naming §6). It is made from the tiger records, so it stays under `data/`
(Decision 22 point 9). A list of three parts:

- `model` — the main `maxnet` object: the coefficients and the summary
  statistics, not the data rows;
- `settings` — `decision`, `outcome`, `covariates` (the kept covariates),
  `classes`, `regmult`, `aicc` (the AICc table), `eval_type`,
  `n_presence_cells`, `n_background_cells`;
- `versions` — `maxnet`, `glmnet`, R.

Before the save, `sdm_object_ok()` stops the run if a part of the object
(at any depth) has the length or the number of rows of the data rows. After
the save, the file is read back and its coefficients are compared. Each run
of `scripts/09` writes the file again (process choice w1); a run on another
date writes one more file.

**As built (2026-10-25):** `tiger_sdm_maxnet_cell02_20261025.rds`; `lq`,
multiplier 1; 104 presence cells, 1,486 background cells.

*(2026-11-01, task 15.3: this file is the model file of the record
(`SDM_PRED_MODEL_FILE`, Decision 25 a1). With the switch `RUN_FIT` =
`FALSE` (process choice w1 of task 15.2), `scripts/09` skips STEP 14.2 and
writes no model file; STEP 14.3 and STEP 15.1 read this file. With `TRUE`,
STEP 14.2 writes one more dated file, and STEP 14.3 checks that its
coefficients are those of this file.)*

## sdm_prediction_cell02.csv  *(data/processed; Week 15 — built, task 15.3; gitignored)*

Written by `scripts/09` STEP 15.1 (Decision 25 points 1 to 3; process
choice l1 of task 15.2). The prediction of the model file of the record over
the model cells: cloglog, with clamping. One row per model cell, ordered by
`id`. No geometry; the figures join it to `sdm_grid_cell02_7755.gpkg` by
`id`. **No presence or background field.** It holds the 0.2° cell id, so it
stays under `data/`; no table holds a row of it. Written, then read back and
checked (`sdm_pred_layer_checks()`). Each run of STEP 15.1 writes it again.

**As built (2026-11-01):** 6,969 rows; 32 rows with `out_of_range` =
`TRUE`.

| Field | Type | Meaning |
|---|---|---|
| `id` | integer | Cell id, as in `sdm_grid_cell02_7755.gpkg`. A position at 0.2°: never in a table |
| `value` | numeric | The model output, cloglog with clamping (Decision 25 a1). Relative; not a probability of presence |
| `rank` | integer | 1 = the highest value; a tie goes to the lower `id` first (Decision 25 point 3) |
| `class` | integer | 1 to 5 (`SDM_PUB_N_CLASSES`): 5 − floor(5 × (`rank` − 1) / 6,969). Class 5 holds the highest 20 % (1,394 cells), the top set of the sensitivity rule |
| `out_of_range` | logical | `TRUE` if one or more covariates of the cell is below `varmin` or above `varmax` of the model object (Decision 25 b2). A value equal to a limit is inside. By the definition, no presence or background cell is `TRUE` (a guard of STEP 15.1 checks it) |

## hot_<gistar>_cell02.csv  *(data/processed; Week 16 — built, task 16.3; gitignored)*

Written by `scripts/09` STEP 16.1 (Decision 26 with Amendment 1; process
choice n1 of task 16.2). Four files, one for each Gi\*:
`hot_effort_inat_cell02.csv`, `hot_tiger_obscured_cell02.csv`,
`hot_effort_all_cell02.csv` and `hot_tiger_5km_cell02.csv`. One row per
model cell, ordered by `id`, at the main band (`GISTAR_BAND_KM`, 50 km).
No geometry; a figure joins a layer to `sdm_grid_cell02_7755.gpkg` by
`id`. **The two tiger layers are never published or committed** (Decision
23 point 8; `tiger_5km` comes from precise positions, tier T2;
`tiger_obscured` from obscured records, tier T1). No presence or background
field. The QA bands (queen, 75 km) are not written. Written, then read back
and checked (`gistar_layer_checks()`). Each run of STEP 16.1 writes them
again.

**As built (2026-11-07):** 6,969 rows in each file. The classes are in
`tbl_18_gistar.csv`.

| Field | Type | Meaning |
|---|---|---|
| `id` | integer | Cell id, as in `sdm_grid_cell02_7755.gpkg`. A position at 0.2°: never in a table |
| `value` | integer | 1 if the cell holds one or more records of the input (Decision 26 point 2), otherwise 0. The number of records is not a weight |
| `n_nb` | integer | The neighbours of the cell: the model cells with a great-circle distance of 50 km or less between the cell centres (Amendment 1). The cell itself is not counted |
| `n_win` | integer | The cells in the window: `n_nb` + 1 (the cell itself is in its window) |
| `k` | integer | K_i: the cells with `value` 1 in the window |
| `gistar` | numeric | G\*_i, the standard form (Decision 26 point 6). A statistic; the class uses the p-value |
| `p_hot`, `p_cold` | numeric | The exact p under random relabelling: P(K ≥ `k`) and P(K ≤ `k`), K hypergeometric (6,969 cells, the cells with `value` 1, `n_win` cells) |
| `p_two` | numeric | min(1, 2 × min(`p_hot`, `p_cold`)) |
| `p_adj` | numeric | `p_two` adjusted by Benjamini–Hochberg over the cells with a class. `NA` for `few_neighbours` |
| `class` | character | `hot` (`p_adj` ≤ 0.05 and `k` above its expectation), `cold` (≤ 0.05 and below it), `not_significant`, or `few_neighbours` (fewer than 8 neighbours; k1) |

## resist_sdm_<surface>_cell02.csv  *(data/processed; Week 17 — built, task 17.3; gitignored)*

Written by `scripts/10_check_sdm_connectivity.R` STEP 17.1 (Decision 27
points 1 and 2; n1 of task 17.2). Two files: `main` (linear) and `negexp8`
(the negative exponential, c = 8) (`SDMRES_SURFACES`). One row per model
cell, ordered by `id`. No geometry; the later STEPs join it to
`sdm_grid_cell02_7755.gpkg` by `id`. **No presence or background field.**
It holds the 0.2° cell id, so it stays under `data/`; no table holds a row
of it. Written, then read back and checked (`circ_surface_checks()`). Each
run of STEP 17.1 writes it again.

**As built (2026-11-14):** 6,969 rows each.

| Field | Type | Meaning |
|---|---|---|
| `id` | integer | Cell id, as in `sdm_grid_cell02_7755.gpkg`. A position at 0.2°: never in a table |
| `x` | numeric | The input of Decision 27 point 1: (6,969 − `rank`) / 6,968, with `rank` from `sdm_prediction_cell02.csv`. 1 for the highest value, 0 for the lowest |
| `resistance` | numeric | 1 to 100 (`SDMRES_R_MIN`, `SDMRES_R_MAX`). `main`: 1 + 99 × (1 − x); `negexp8`: 100 − 99 × (1 − exp(−8x)) / (1 − exp(−8)). A cell outside the training range keeps its value (Decision 27 k1) |

## lcp_sdm_network_7755.gpkg  *(data/processed; Week 17 — layers `main_phase1` and `negexp8_phase1` built, task 17.4; `main_phase2` and `negexp8_phase2` built, task 17.6b; gitignored)*

Written by `scripts/10` STEP 17.2 (Decision 27 points 4 to 6). One layer per
surface and phase; one LINESTRING per pair of Decision 17, through the 0.2°
cell centres in EPSG:7755, from the exit cell of the first reserve to the
entry cell of the second (edge to edge). A pair contiguous at 0.2° has an
empty line. Each layer is read back and checked (`lcp_write_layer()`). A
modelled path: never published at a position finer than a 10 km cell
(policy §3); no layer on the site (Decision 27 point 10).

**As built (2026-11-14):** `main_phase1` and `negexp8_phase1`, 106 features
each (94 paths, 12 contiguous at 0.2°).

**Phase 2** (`scripts/10` STEP 17.5; Decision 27 points 6 and 8; R5 and F2a
of task 17.6b): one LINESTRING per pair of the 56 reserves with a polygon,
from the lower `unit_id` to the higher one. The phase-2 layers have
`p2_id`, `decision17` and `pair_id_decision17` in place of `pair_id` and
`contiguous_decision17`. **As built (2026-11-15):** `main_phase2` and
`negexp8_phase2`, 1,540 features each (1,528 paths, 12 contiguous at 0.2°,
no pair with no path).

| Field | Type | Meaning |
|---|---|---|
| `pair_id` | integer | Phase 1: join key to `tbl_12_reserve_pairs.csv` |
| `p2_id` | integer | Phase 2: the pair, 1 to 1,540, in the order of the unit ids (R5) |
| `surface`, `phase` | character | `main` or `negexp8`; `phase1` or `phase2` |
| `from_unit_id`, `from_name`, `to_unit_id`, `to_name` | integer / character | The two reserves (phase 1: from the pair table; phase 2: `from_unit_id` < `to_unit_id`); the search runs from `from_unit_id` |
| `contiguous_decision17` | logical | Phase 1: `contiguous` of Decision 17 |
| `decision17` | logical | Phase 2: TRUE if the pair is a pair of Decision 17, in either direction |
| `pair_id_decision17` | integer | Phase 2: the `pair_id` of that pair in `tbl_12_reserve_pairs.csv`; NA if `decision17` is FALSE |
| `status` | character | `path`, `contiguous_02` (the two reserves share a model cell) or `no_path` (Decision 27 point 3) |
| `reff` | numeric | The effective resistance of the pair (resistance-km); 0 for `contiguous_02`, `Inf` for `no_path` |
| `cost_rkm` | numeric | The least cost (resistance-km); 0 for `contiguous_02`, `Inf` for `no_path` |
| `path_km` | numeric | The length of the line in EPSG:7755 (km); 0 for `contiguous_02` |
| `n_path_cells` | integer | The model cells of the path, with the exit and entry cells |
| `n_hatched_cells` | integer | The cells of the path outside the training range (Decision 27 k1) |
| `redundancy` | numeric | `cost_rkm` / `reff` (1 or more); `NA` with no path |

## circ_current_<surface>_<phase>_cell02.csv  *(data/processed; Week 17 — `phase1` built, task 17.4; `phase2` built, task 17.6b; gitignored)*

Written by `scripts/10` STEP 17.2 (Decision 27 point 4, Z1). One row per
model cell, ordered by `id`. The total current of the pairs of the phase (1 A
each); the cells of the two reserves of a pair carry 0 for that pair. No
geometry. It holds the 0.2° cell id, so it stays under `data/`; no table holds
a row of it. Written, then read back and checked.

**As built (2026-11-14):** `circ_current_main_phase1_cell02.csv` and
`circ_current_negexp8_phase1_cell02.csv`, 6,969 rows each. *(2026-11-15,
task 17.6b, STEP 17.5: `circ_current_main_phase2_cell02.csv` and
`circ_current_negexp8_phase2_cell02.csv`, 6,969 rows each; the 1,528
solved pairs of phase 2, 1 A each.)*

| Field | Type | Meaning |
|---|---|---|
| `id` | integer | Cell id, as in `sdm_grid_cell02_7755.gpkg`. A position at 0.2°: never in a table |
| `current` | numeric | The sum over the pairs of the node current (half the sum of the absolute currents of the links of the cell), in units of the 1 A of a pair; 0 or more |

## osm_zoos_7755.gpkg  *(data/raw/osm; Week 13 — built, task 13.3; gitignored)*

Written by `scripts/01` Block 6 (zoo block). OpenStreetMap features with
`tourism` = zoo within 1 km of India, from the cached Geofabrik file. Input of
Decision 21 step 8. **As built (2026-10-11):** 154 features (63 points, 91
areas).

| Field | Type | Meaning |
|---|---|---|
| `osm_ref` | character | `node/<id>`, `way/<id>` or `relation/<id>` |
| `feature` | character | `point` or `area` |
| `name` | character | OSM name (can be empty) |
| `tourism` | character | `zoo` |

## GBIF registry cache — data/raw/gbif/dataset_meta/<datasetKey>.json  *(Week 13; gitignored)*

Written by `occ_dataset_meta()` (`scripts/08` STEPs 13.2 and 13.3): the GBIF
registry entry of each dataset with a kept record, as JSON text, read one time
from `https://api.gbif.org/v1/dataset/<datasetKey>`. A later run reads the
file and needs no network. Input of the dataset check (Decision 21,
Amendment 2).

## tbl_15_occ_raw_counts.csv  *(Week 13 — built, task 13.2)*

Written by `scripts/08` STEP 13.1 (stage `counts`). Counts of the RAW entry
state; no record removed. 165 rows. Long table.

| Field | Type | Meaning |
|---|---|---|
| `set` | character | `tiger` or `background` |
| `field` | character | `records` (file rows and the entry-state counts), `occurrenceStatus`, `basisOfRecord`, `year` (classes by the Decision-21 window), `issue_flag_remove` / `issue_flag_report` / `issue_flag_other` (records with the flag, by its rule), `issue_summary`, `coord_test`, `uncertainty_m` (classes by the Decision-21 limits), `dataset_group`, `inat_uncertainty_m`, `datasetKey` |
| `value` | character | The value or the class; `(none)` = no value |
| `n` | integer | Records. For a field with one value per record, the rows add up to the entry state (checked); the flag rows do not |

## tbl_15_occ_cleaning.csv  *(Week 13 — built, tasks 13.3–13.4)*

Written by `scripts/08` STEP 13.2 (tiger rows) and again by STEP 13.3 (tiger
and background rows). The attrition of Decision 21: each record is counted at
the first step that it fails. 20 rows (10 per set).

| Field | Type | Meaning |
|---|---|---|
| `set` | character | `tiger` or `background` |
| `step_order` | integer | 0 = entry state; 1–9 = `OCC_STEP_ORDER` |
| `step` | character | `entry_state` or the step name |
| `records_in`, `removed`, `records_out` | integer | Records before the step, removed at it, after it. The rows add up (checked) |

## tbl_15_occ_cleaning_by_dataset.csv  *(Week 13 — built, tasks 13.3–13.4)*

The same by GBIF dataset. Long table: 13 items per dataset; 819 rows (25 tiger
datasets, 38 background datasets).

| Field | Type | Meaning |
|---|---|---|
| `set`, `datasetKey` | character | Set and GBIF dataset key |
| `item` | character | `entry_state`; `removed_<step>` (9); `kept_1km`; `kept_5km` (records with `uncert_set` `5km`, above 1 km); `obscured` (a part of `removed_uncert`) |
| `n` | integer | Records. Per dataset, `entry_state` = the nine `removed_` items + `kept_1km` + `kept_5km` (checked) |

## tbl_15_occ_sets.csv  *(Week 13 — built, tasks 13.3–13.4; process choice s1)*

One row per set and subset. 7 rows.

| Field | Type | Meaning |
|---|---|---|
| `set` | character | `tiger` or `background` |
| `subset` | character | `1km`; `5km` (all kept records: the 5 km set); `matched_1km` (background only); `obscured` |
| `records` | integer | Records |
| `n_cells` | integer | Distinct cells: 1 km cells; for `obscured`, cells of 0.2° |
| `point8_outcome` | character | Tiger `1km` row only: the outcome of Decision 21 point 8 (`no_1km_model` as built); empty elsewhere |

## tbl_15_occ_dataset_check.csv  *(Week 13 — built, tasks 13.3–13.4; Decision 21, Amendment 2)*

One row per set and dataset with a kept record. 30 rows (6 tiger, 24
background). Titles from the GBIF registry; no position.

| Field | Type | Meaning |
|---|---|---|
| `set`, `datasetKey`, `title` | character | Set, dataset key, dataset title |
| `n_1km` | integer | Kept records with `uncert_set` `1km` |
| `n_5km` | integer | Kept records with `uncert_set` `5km` — **above 1 km only**, not the whole 5 km set |
| `words_found` | character | Word parts of `OCC_DATASET_FLAG_WORDS` in the registry text (`; ` between) |
| `hit`, `cleared`, `stop` | logical | One or more words; the key is in `OCC_DATASET_CLEARED`; `hit` and not `cleared` (a stop) |

## tbl_15_background_taxa.csv  *(Week 13 — built, task 13.4)*

The clean background by order and family: the evidence for the pending item
"target-group scope". 46 rows. Sorted by `records_5km`.

| Field | Type | Meaning |
|---|---|---|
| `set` | character | `background` |
| `order`, `family` | character | GBIF backbone names; `(none)` = no value |
| `records_1km` | integer | Kept records with `uncert_set` `1km` |
| `records_5km` | integer | All kept records (the 5 km set) |
| `records_matched_1km` | integer | `1km` records with `ds_match` TRUE |

## kde_<surface>_<years>_1km_7755.tif  *(data/processed; Week 13 — built, task 13.6; gitignored)*

Written by `scripts/08` STEP 13.4 (Decision 22). Five single-band surfaces on
the grid of `cov_stack_1km_7755.tif` (EPSG:7755, 1 km, 3093 × 2864).

- **Method:** a complete-case 1 km cell with one or more inputs counts 1 (the
  unit); quartic kernel with a support radius of 20 km (`KDE_RADIUS_M`;
  standard deviation 7,071 m, `KDE_SIGMA_M`); uniform edge correction on the
  window of the 3,067,467 complete-case cells.
- **Value:** units per km². `NA` outside the complete-case cells. 32-bit
  float (`FLT4S`), read back with a tolerance of 1e-8.
- **As built (2026-10-18).** The current values are in
  `tbl_15_kde_summary.csv`; read them there.

| File | Band | Input | Units |
|---|---|---|---|
| `kde_effort_2006_2022_1km_7755.tif` | `effort` | clean background, 5 km set (23,901 records), 2006–2022 | 5,512 cells |
| `kde_tiger_2006_2022_1km_7755.tif` | `tiger` | clean tiger records, 5 km set (300 records), 2006–2022. **Never published, never committed** (Decision 22 point 9) | 44 cells |
| `kde_settlement_citytown_1km_7755.tif` | `settlement` | OpenStreetMap `place` = city or town (4,597 points) | 4,588 cells |
| `kde_effort_2006_2010_1km_7755.tif` | `effort` | background 5 km set, 2006–2010 (5,706 records) | 623 cells |
| `kde_effort_2018_2022_1km_7755.tif` | `effort` | background 5 km set, 2018–2022 (9,504 records) | 3,569 cells |

An effort window surface is built only if its window has 100 units or more
(`KDE_WINDOW_MIN_UNITS`); if not, STEP 13.4 removes the file of an earlier
run.

## QA surfaces and edge masses  *(data/interim; Week 13 — built, task 13.6; gitignored)*

Written by `scripts/08` STEP 13.4 (process choice q2). Not an input to any
later step.

- `kde_<surface>_<years>_r10km_1km_7755.tif` and `..._r30km_...`: the three
  surfaces of 2006–2022 (effort, tiger, settlement) at the QA radii of
  Decision 22 c2 (`KDE_RADII_QA_M`). The tiger QA surfaces are never
  published.
- `kde_edgemass_r<R>km_1km_7755.tif` (R = 10, 20, 30), band `edge_mass`: the
  kernel mass of the disc of a cell that falls on window cells, in (0, 1] on
  the window, `NA` elsewhere. Window cells with a mass below 0.5
  (`KDE_EDGE_FLAG_MASS`): 2,815 at 10 km, 8,843 at 20 km, 15,702 at 30 km.

## tbl_15_occ_window_counts.csv  *(Week 13 — built, task 13.6)*

Written by `scripts/08` STEP 13.4 (Decision 22 point 6). Six sets, three
windows and all years: 24 rows. Counts only; no position.

| Field | Type | Meaning |
|---|---|---|
| `set` | character | `tiger` or `background` |
| `subset` | character | As in `tbl_15_occ_sets.csv`: `1km`, `5km`, `obscured` (tiger), `matched_1km` (background) |
| `window` | character | `baseline` (2006–2010), `middle` (2011–2017), `current` (2018–2022) — `KDE_WINDOWS` — or `all` |
| `year_min`, `year_max` | integer | First and last year of the window |
| `records` | integer | Records with a year in the window. The three windows add up to `all` (checked) |
| `units` | integer | Distinct units of those records: 1 km cells, or cells of 0.2° for the obscured set. The units of the windows do not add up to `all` (a cell can be in two windows) |
| `unit_type` | character | `cell_1km` or `cell_0.2deg` |

The counts are not divided by the number of years of a window (5, 7 and 5).

## tbl_15_kde_summary.csv  *(Week 13 — built, task 13.6)*

Written by `scripts/08` STEP 13.4. One row per surface and radius: 11 rows.
Statistics only; no position.

| Field | Type | Meaning |
|---|---|---|
| `surface` | character | `effort`, `tiger` or `settlement` |
| `role` | character | `main` (20 km, `data/processed/`), `window` (effort of one window, 20 km, `data/processed/`) or `qa` (10 or 30 km, `data/interim/`) |
| `year_min`, `year_max` | integer | Years of the inputs; `NA` for the settlement surface |
| `radius_km` | numeric | Support radius of the kernel |
| `units` | integer | Units (cells) |
| `built` | logical | `FALSE` for a window surface below `KDE_WINDOW_MIN_UNITS` (none as built) |
| `value_min`, `value_max` | numeric | Smallest and largest value, units per km² |
| `integral` | numeric | Sum of value × cell area over the window. Near the number of units, but not equal to it, because of the edge correction |
| `area_above0_km2` | numeric | Area of the cells with a value above 0 |
| `cells_mass_low` | numeric | Window cells with an edge mass below `KDE_EDGE_FLAG_MASS` at this radius (the same for each surface of a radius) |
| `file` | character | File name (no folder); empty if not built |

## tbl_15_occ_qa.csv  *(Week 13 — built, task 13.7)*

Written by `scripts/08` STEP 13.5 (the QA lists of Decisions 21 and 22; plan
task 13.7). One row per check. The table is written first; then any `FALSE`
in `pass` stops the script. No position.

**As built (2026-10-18):** 171 rows, 171 pass — `test case` 27, `tiger` 16,
`background` 18, `obscured` 8, `tables` 22, `surfaces` 65, `publish` 15.
*(2026-10-25, the run of task 14.2: 172 rows, 172 pass — `publish` 16. The
new row is the publish check of `tbl_15_occ_by_reserve.csv` (task 13.8); it
runs only after a run has written that table.)*

| Field | Type | Meaning |
|---|---|---|
| `group` | character | `test case` (the hand-made cases: `occ_self_test()`, 11 checks; `kde_self_test()`, 16 checks), `tiger` and `background` (each rule of Decision 21 checked again on the kept records), `obscured`, `tables` (the `tbl_15` tables on disk), `surfaces` (the files of STEP 13.4), `publish` |
| `check` | character | What is checked |
| `value` | character | What the check found (counts and statistics only, for example "0 of 300 records fail") |
| `pass` | logical | `TRUE` if the check holds |

## tbl_15_kde_radius_compare.csv  *(Week 13 — built, task 13.7)*

Written by `scripts/08` STEP 13.5 (Decision 22 point 5; process choice s2).
One row per surface and QA radius: 6 rows. Descriptive; no rule uses it.

| Field | Type | Meaning |
|---|---|---|
| `surface` | character | `effort`, `tiger` or `settlement` |
| `radius_km` | numeric | The QA radius (10 or 30) |
| `spearman` | numeric | Spearman rank correlation with the surface at `KDE_RADIUS_M` (20 km) |
| `cells_compared` | integer | Cells where one or both surfaces are above 0 |

## tbl_15_occ_by_reserve.csv  *(Week 13 — built, task 13.8; publishable)*

Written by `scripts/08` STEP 13.6 (plan task 13.8; Decision 22 point 9). One
row per reserve: 58 rows, ordered by `unit_id`. A record is in a reserve if
its position is in the reserve polygon of `boundary_reserves_all_7755.gpkg`
(an edge counts). A record in two overlapping polygons counts in each
(process choice o1; 13 background records as built, none of the tiger).
The polygon is the core protected-area outline, so a record in a buffer zone
is outside. No position.

| Field | Type | Meaning |
|---|---|---|
| `unit_id` | integer | Reserve key (naming §5) |
| `unit_name`, `state`, `landscape_complex` | character | From the reserve layer |
| `geometry_present` | logical | `FALSE` for the 2 reserves with no polygon (Pilibhit, Dholpur-Karauli); their counts are `NA` |
| `tiger_1km_records`, `tiger_1km_cells` | character | Clean tiger records of the 1 km set in the polygon, and their distinct 1 km cells. **A count of 1 or 2 is the text `<3`** (Decision 22 point 9); 0 or 3 and more as a number |
| `tiger_5km_records`, `tiger_5km_cells` | character | The same for the 5 km set (all 300 clean records) |
| `background_5km_records`, `background_5km_cells` | integer | Clean background records (the 5 km set) in the polygon, and their distinct 1 km cells. Not suppressed (no tiger position) |

The exact tiger counts are not written to any file (process choice p1).

## tbl_16_sdm_counts.csv  *(Week 14 — built, task 14.4)*

Written by `scripts/09` STEP 14.1 (Decision 23 points 3 to 6; process
choice t1). One long table of counts: the grid, the presence cells, the
background cells, the limits and the outcome. Counts and statistics only:
no cell id, no corner. If `SDM_GRAIN_OUTCOME` is set and a run gives
another outcome, the table is not written.

**As built (2026-10-25):** 21 rows; outcome `planned_model`.

| Field | Type | Meaning |
|---|---|---|
| `group` | character | `grid`, `presence`, `background` or `test` |
| `item` | character | What is counted. `grid`: `complete_case_1km_cells`, `cells_with_complete_case_centres`, `model_cells`, `complete_case_1km_cells_in_model_cells`. `presence`: `records`, `cells_all`, `cells_not_model`, `records_not_model`, `cells_model` (the test value of point 4). `background`: `obscured_records`, `obscured_cells_all`, `obscured_cells_model`, `uncert_records`, `uncert_cells_all`, `uncert_cells_model`, `cells_model` (the test value of point 6), `cells_model_with_presence`. `test`: `min_presence_cells`, `full_presence_cells`, `min_background_cells`, `background_to_presence_ratio` |
| `value` | numeric | The count, or the limit, or the ratio |
| `grain_outcome` | character | The outcome of Decision 23 points 4 and 6 on the `test` rows (`SDM_OUTCOME_VALUES`); empty on the other rows |

## tbl_16_sdm_covariates.csv  *(Week 14 — built, task 14.5)*

Written by `scripts/09` STEP 14.2 (Decision 24 points 1 to 3; process
choice t1). One row per candidate covariate and one for `settl_mean`.
Statistics over the 6,969 model cells only: no cell id, no corner.

**As built (2026-10-25):** 10 rows; 6 candidates kept.

| Field | Type | Meaning |
|---|---|---|
| `covariate` | character | The name, as in `sdm_covariates_cell02.csv` |
| `role` | character | `candidate` (the nine of `SDM_COVARIATES`) or `bias_run` (`settl_mean`) |
| `kept` | logical | `TRUE` if the collinearity rule kept the candidate (point 3); `NA` for `bias_run` |
| `min`, `mean`, `max` | numeric | Over the model cells |
| `z1_water_1km_cells` | integer | Water 1 km cells not used in the means (the terrain covariates; 0 for the others) |
| `z1_floored_1km_cells` | integer | 1 km cells with the elevation raised to 0 m (`elev_mean`; 0 for the others) |
| `z1_water_only_cells` | integer | Model cells with water cells only (the terrain covariates; 0 for the others) |

## tbl_16_sdm_covariate_cor.csv  *(Week 14 — built, task 14.5)*

Written by `scripts/09` STEP 14.2 (Decision 24 point 3). One row per pair of
the nine candidates, in the order of `SDM_COV_PRIORITY`: Pearson r over the
6,969 model cells. Which candidate is kept is in
`tbl_16_sdm_covariates.csv`.

**As built (2026-10-25):** 36 rows; 7 with `above_limit`.

| Field | Type | Meaning |
|---|---|---|
| `var_a`, `var_b` | character | The pair; `var_a` comes first in the order |
| `r` | numeric | Pearson r |
| `above_limit` | logical | \|r\| > `SDM_COR_MAX` (0.7) |

## tbl_16_sdm_aicc.csv  *(Week 14 — built, task 14.5)*

Written by `scripts/09` STEP 14.2 (Decision 24 point 4). One row per model of
the grid: `SDM_FC_GRID` × `SDM_REGMULT_GRID`, in the grid order.

**As built (2026-10-25):** 12 rows; selected `lq`, multiplier 1.

| Field | Type | Meaning |
|---|---|---|
| `classes` | character | `lq`, `lqh` or `lqph` |
| `regmult` | numeric | Regularisation multiplier, 1 to 4 |
| `status` | character | `fitted`; `no_aicc` (K ≥ n − 1); `failed` (the fit stopped) |
| `k` | integer | Non-zero coefficients (`betas`) |
| `loglik` | numeric | LL of point 4: the sum of the logs of the scaled raw output at the presence cells |
| `aicc` | numeric | AICc of point 4; `NA` if the status is not `fitted` |
| `delta_aicc` | numeric | `aicc` − the lowest `aicc` |
| `selected` | logical | The model of the selection rule (one row `TRUE`) |

## tbl_16_sdm_cv.csv  *(Week 14 — built, task 14.5)*

Written by `scripts/09` STEP 14.2 (Decision 24 point 7; implementation
points 2 to 5). Rows: the folds `1` to `5`; `mean` and `sd` over the folds
with the status `fitted`; `main`, the main model (its training presence
cells and training AUC only). The table gives the test presence cells of
each fold; it gives no position of a block or a fold.

**As built (2026-10-25):** 8 rows; 5 of 5 folds fitted.

| Field | Type | Meaning |
|---|---|---|
| `fold` | character | `1`–`5`, `mean`, `sd` or `main` |
| `blocks` | integer | 2° blocks in the fold (`NA` on the other rows) |
| `test_presence_cells`, `test_background_cells` | integer | Presence and background cells of the test blocks |
| `train_presence_cells` | integer | Presence cells of the other folds (`main`: all presence cells) |
| `status` | character | `fitted`, `failed` or `no_presence`; on `mean` and `sd`: "n of 5 folds" |
| `boyce` | numeric | The continuous Boyce index of the test presence cells (implementation point 3) |
| `auc_test` | numeric | The test presence cells against the test background cells (AUC from ranks; a tie counts 1/2) |
| `or10` | numeric | The share of the test presence cells below the 10th percentile (type 7) of the training presence cells |
| `auc_train` | numeric | The training presence cells against the training background cells; `main`: all presence cells against all background cells |
| `auc_diff` | numeric | `auc_train` − `auc_test` |

## tbl_16_sdm_sensitivity.csv  *(Week 14 — built, task 14.5)*

Written by `scripts/09` STEP 14.2 (Decision 24 point 10; implementation
points 6 to 8). One row per sensitivity run.

**As built (2026-10-25):** 2 rows; both `robust`.

| Field | Type | Meaning |
|---|---|---|
| `run` | character | `bias_settlement` or `window_2018_2022` |
| `status` | character | `run`, `failed`, or `not run: <outcome>` (a limit of Decision 23 not met) |
| `presence_cells`, `background_cells` | integer | The cells of the run on the model cells |
| `classes` | character | The feature classes of the run |
| `regmult` | numeric | The multiplier of the run |
| `rho` | numeric | Spearman ρ with the main model (cloglog, the 6,969 model cells) |
| `top_overlap` | numeric | The share of the top 1,394 cells of the main model that are also in the top 1,394 of the run (implementation point 6) |
| `label` | character | `robust` (ρ ≥ 0.9 and the share ≥ 2/3) or `sensitive` |

## tbl_16_sdm_qa.csv  *(Week 14 — built, task 14.6)*

Written by `scripts/09` STEP 14.3 (Decisions 23 and 24, "Consequences";
process choices c1, m1, h1, p1, s1). One row per check. Written first; then
a `FALSE` in `pass` stops the script. The step reads files only: the three
layers, the grid, the cell-id raster, the stack, the settlement surface,
the covariate table, the model file of the run, the `tbl_16` tables,
`tbl_10`, the reserve layer (`unit_name`, for check s1) and `.gitignore`.
Counts, names and statistics only; check (b) scans this table for cell ids
before it is written.

**As built (2026-10-25):** 133 rows; 133 pass.

*(2026-11-01, task 15.3, process choices w1 and c1 of task 15.2: check m1
reads the model file of the record (`SDM_PRED_MODEL_FILE`); with `RUN_FIT`
= `TRUE`, one more row checks the coefficients of the fit of the run
against that file (134 rows). The publish checks scan the six tables of
STEPs 14.1–14.2 only. As built (2026-11-01), with `RUN_FIT` = `FALSE`: 133
rows; 133 pass.)*

| Field | Type | Meaning |
|---|---|---|
| `group` | character | `test case`, `presence`, `background`, `grid`, `covariates`, `model`, `cv`, `sensitivity` or `publish` |
| `check` | character | What is checked. For `test case`: the STEP and the name of the hand-made check |
| `value` | character | What the check found: a count, "n of m records fail", the largest relative difference of the second path, or the names that were compared |
| `pass` | logical | `TRUE` if the check passes. Two values agree if their difference is `SDM_QA_REL_TOL` × max(1, \|value\|) or less |

## tbl_16_sdm_prediction.csv  *(Week 15 — built, task 15.3)*

Written by `scripts/09` STEP 15.1 (Decision 25 points 2 and 3; Decision 24
point 8; process choice t1 of task 15.2). One long table of statistics: the
gate, the value, the classes and the cells outside the training range.
Statistics only: no cell id, no corner. If the gate is closed, the table
holds the three gate rows only, and the script stops (no layer).

**As built (2026-11-01):** 36 rows; the gate is open (mean test Boyce
index 0.668).

| Field | Type | Meaning |
|---|---|---|
| `group` | character | `gate`, `cells`, `value`, `class` or `range` |
| `item` | character | `gate`: `mean_test_boyce`, `gate_value`, `result`. `cells`: `model_cells`. `value`: `min`, `median` (the median of r2, Decision 24 point 9), `max`. `class`: `class_<k>_cells`, `class_<k>_value_min`, `class_<k>_value_max` for k = 5 to 1, and `cells_tied_across_breaks`. `range`: `cells_outside`, and `<covariate>_below_min`, `<covariate>_above_max` for each kept covariate |
| `value` | numeric | The statistic: a count, a cloglog value, or the Boyce index and the gate value. `NA` on the row `result` |
| `reading` | character | What the row is: for `result`, the reading of the gate; for a class, its share of the model cells and its ranks |

## tbl_16_sdm_reserve_check.csv  *(Week 15 — built, task 15.4)*

Written by `scripts/09` STEP 15.2 (Decision 24 point 9; Decision 25 points
8 and 9; process choice t1 of task 15.2). One long table: the reserve
counts, r1, r2 and the counts of z1. Statistics only: no reserve name, no
reserve column, no cell id (check s1 of task 14.6; a guard of STEP 15.2).
The r2 counts and share are in the table only if each count of the 2 × 2
table is 3 or more (Decision 25 point 9, y1); otherwise one row says so.

**As built (2026-11-01):** 14 rows; r1 "agrees"; r2 not published; z1 0.

| Field | Type | Meaning |
|---|---|---|
| `group` | character | `reserves`, `cells`, `r1`, `r2` or `z1` |
| `item` | character | `reserves`: `all`, `with_polygon`, `with_value`, `with_value_and_density`. `cells`: `cells_1km_used`, `cells_1km_no_value` (summed over the reserves; a cell in two polygons counts in each). `r1`: `rho`, `n`, `p_value`, `result`. `r2`: `result`, and only if published `reserves_no_presence_cell`, `of_these_above_median`, `share`. `z1`: `kind_a`, `kind_b`, `total` |
| `value` | numeric | The count or the statistic; `NA` on a row `result` |
| `reading` | character | What the row is; for `result`, the reading (r1: `agrees` or `no agreement shown`; r2: published or not) |

## tbl_17_reserve_suitability.csv  *(Week 15 — built, task 15.4; publishable)*

Written by `scripts/09` STEP 15.2 (Decision 25 point 7; process choices n1
and k1 of task 15.2). One row per reserve of `boundary_reserves_all_7755.gpkg`
(58), ordered by `unit_id`. The reserve value is a mean of the published
model output over the reserve polygon (the core protected-area outline,
Decision 4). **No presence column**, and no column from which a presence
state follows (Decision 25 point 9). Checked before the write
(`sdm_reserve_table_checks()`, `assert_publishable_table()`).

**As built (2026-11-01):** 58 rows; 56 with a value.

| Field | Type | Meaning |
|---|---|---|
| `unit_id` | integer | Reserve key (naming §5) |
| `unit_name`, `state`, `landscape_complex` | character | From the reserve layer |
| `cloglog_mean` | numeric | The reserve value: the mean of the model output (cloglog, with clamping) over the complete-case 1 km cells whose centre is in the polygon or on its edge, each with the value of its 0.2° cell (Decision 24 point 9; Decision 25 point 8). Relative; not a probability of presence. `NA` for a reserve with no polygon or no 1 km cell with a value |
| `cloglog_rank` | integer | The rank of `cloglog_mean` over the reserves with a value: 1 = the highest; a tie gets the lowest rank number (`SDM_PUB_RANK_TIES`). `NA` with no value |
| `density_2022` | numeric | Tigers per 100 km² of the notified total area (Decision 8; `stats_reserve_census_7755.gpkg`). `0` is a real zero |
| `n_1km_cells_used` | integer | The 1 km cells of the reserve value. `NA` for a reserve with no polygon |
| `n_1km_cells_no_value` | integer | The complete-case 1 km cells inside the polygon in a 0.2° cell that is not a model cell (left out of the mean). `NA` for a reserve with no polygon |

## tbl_16_sdm_pred_qa.csv  *(Week 15 — built, task 15.5)*

Written by `scripts/09` STEP 15.3 (Decision 25, "Consequences"; process
choices q1 and c1 of task 15.2). One row per check. Written first; then a
`FALSE` in `pass` stops the script. A second path: the `sdm_qa_*`
functions of task 15.5, which call no function of STEPs 15.1–15.2. The
step reads files only. Counts and statistics only: no reserve name and no
cell id (the table checks itself before it is written); no r2 count when
r2 is not published.

**As built (2026-11-01):** 84 rows; 84 pass.

| Field | Type | Meaning |
|---|---|---|
| `group` | character | `test case`, `prediction`, `classes`, `reserves`, `r1`, `r2`, `z1`, `info` or `publish` |
| `check` | character | What is checked. For `test case`: the STEP and the name of the hand-made check. The row of `info` is the information count of task 15.5 (the reserves with valued 1 km cells outside the training range) and always passes |
| `value` | character | What the check found: a count, the largest relative difference of the second path, or the names that were compared |
| `pass` | logical | `TRUE` if the check passes (tolerance `SDM_QA_REL_TOL`) |

## tbl_18_gistar.csv  *(Week 16 — built, task 16.3; publishable)*

Written by `scripts/09` STEP 16.1 (Decision 26 point 7; process choice t1
of task 16.2). Long format. Counts and statistics only: no cell id, no
position and no reserve name. The table checks itself before it is
written: the tiger rows hold only the counts of Decision 26 point 7, and a
landscape-complex name is only in the `landscape` rows of `tiger_5km` (the
reserve-name scan of the `tbl_16` tables would count "sundarbans" as the
reserve name "Sundarbans").

**As built (2026-11-07):** 92 rows.

| Field | Type | Meaning |
|---|---|---|
| `gistar` | character | `all` (a property of the grid), `effort_inat`, `tiger_obscured`, `effort_all` or `tiger_5km` |
| `band` | character | `-` (no band), `band50_km` (the main band), `queen` or `band75_km` (the QA bands) |
| `group` | character | `settings`, `neighbours` (`all` only), `input` (the effort Gi\* only), `class`, `qa_band`, `compare` (the tiger Gi\*, at 50 km) or `landscape` (`tiger_5km`, at 50 km; rule L1) |
| `item` | character | For `class`: the class (a tiger Gi\*: `hot`, `cold` and `few_neighbours` only). For `qa_band`: `hot_same_class_share` or `cold_same_class_share` (the share of the cells of that class at 50 km that keep it at the QA band). For `compare`: `hot_also_effort_hot` and its share. For `landscape`: a landscape complex, or `outside_reserve_polygons` |
| `value` | numeric | A count, a share, or a setting. `NA` for a share with no cell of the class |
| `reading` | character | A short text on the row; it holds no name |

## tbl_18_gistar_qa.csv  *(Week 16 — built, task 16.5)*

Written by `scripts/09` STEP 16.3 (the QA list of Decision 26
"Consequences"; process choices f1, t1, k1, q1 and r2 of task 16.2). One
row per check. Written first; then a `FALSE` in `pass` stops the script. A
second path: the `gistar_qa_*` functions of task 16.5, which call no
`gistar_*` function of STEP 16.1. The step reads its inputs from disk;
from memory it takes the r2 cells of STEP 16.1 (which it checks against
the points of the clean layers) and the read record and the drawn tables
of STEP 16.2. Counts and statistics only: no cell id, no position and no
reserve name (the table checks itself before it is written); for a tiger
Gi\*, no input count.

**As built (2026-11-07):** 113 rows; 113 pass.

| Field | Type | Meaning |
|---|---|---|
| `group` | character | `test case`, `inputs`, `neighbours`, `gistar`, `permutation`, `table`, `figures`, `publish` or `info` |
| `check` | character | What is checked. For `test case`: the STEP and the name of the hand-made check. A row of `info` is a fact (the records not on a model cell by part; the records on a cell edge; the distances nearest to each band) and always passes |
| `value` | character | What the check found: a count, the largest relative difference of the second path, or the names of the files or the objects |
| `pass` | logical | `TRUE` if the check passes (tolerance `SDM_QA_REL_TOL`) |

## tbl_19_sdmres_surface.csv  *(Week 17 — built, task 17.3)*

Written by `scripts/10` STEP 17.1 (Decision 27 points 1 to 3; n1 of task
17.2). Counts and statistics only: no cell id, no position and no reserve
name; `assert_publishable_table()` (no prefix) runs before the write.

**As built (2026-11-14):** 52 rows.

| Field | Type | Meaning |
|---|---|---|
| `group` | character | `input`, `surface`, `graph`, `reserves` or `pairs` |
| `item` | character | The statistic. `surface`: `r_min`, `r_q25`, `r_median`, `r_mean`, `r_q75`, `r_max`, the range over the cells outside the training range, and the link resistance (`link_r_*`, resistance-km). `graph`: the nodes, the rook and diagonal links, the link length on the sphere (km) and the connected sets. `reserves`: the model cells of the reserves (centre rule) and the 1 km counts. `pairs`: the status of the 106 pairs of Decision 17 (contiguous at 0.2°, no path, to compare) |
| `surface` | character | `main` or `negexp8` for the group `surface`; empty otherwise |
| `value` | numeric | The count or the statistic |
| `reading` | character | A short note (the unit or the Decision point) |

## tbl_19_sdmres_pairs.csv  *(Week 17 — built, task 17.4)*

Written by `scripts/10` STEP 17.2 (Decision 27 points 4 to 6; n1 of task
17.2). One row per pair of Decision 17 and surface (phase 1): the fields of
the layer `lcp_sdm_network_7755.gpkg` without the geometry and `phase`. Reserve
names and values; no position and no cell id (`assert_publishable_table()`,
no prefix).

**As built (2026-11-14):** 212 rows (106 pairs × 2 surfaces).

| Field | Type | Meaning |
|---|---|---|
| `pair_id`, `surface`, `from_unit_id`, `from_name`, `to_unit_id`, `to_name`, `contiguous_decision17`, `status`, `reff`, `cost_rkm`, `path_km`, `n_path_cells`, `n_hatched_cells`, `redundancy` | — | As in `lcp_sdm_network_7755.gpkg` |

## tbl_19_sdmres_compare.csv  *(Week 17 — built, task 17.5)*

Written by `scripts/10` STEP 17.3 (Decision 27 point 7; TB1, CC1 and R4 of
task 17.5). One row per surface and Stage-2 baseline path: `main` against
the Stage-2 baseline paths; `negexp8` against `main`. Reserve names and
values; no position and no cell id (`assert_publishable_table()`, no
prefix). The column names are those of `tbl_12_lcp_variant_comparison.csv`
where the meaning is the same.

**As built (2026-11-14):** 194 rows (97 Stage-2 paths × 2 surfaces; 94
compared on each).

| Field | Type | Meaning |
|---|---|---|
| `pair_id`, `from_name`, `to_name`, `gap_km` | — | The pair (`tbl_12_reserve_pairs.csv`) |
| `surface` | character | `main` or `negexp8`: the paths of the row |
| `reference` | character | `stage2_baseline` (for `main`) or `main` (for `negexp8`): the paths that the row is compared with |
| `compared` | logical | TRUE if both have a path (a pair of point 7). FALSE: contiguous at 0.2° or no path; the columns of Decision 18 are NA |
| `share_base_in_variant`, `share_variant_in_base` | numeric | Share of the reference path within 20 km of the path of the row, and the reverse |
| `route_overlap` | numeric | The smaller of the two shares (Decision 18 point 2; d = 20 km) |
| `route_overlap_5km`, `_10km`, `_20km`, `_40km` | numeric | The same overlap at 5, 10, 20 and 40 km (descriptive) |
| `cost_base`, `cost_variant` | numeric | The path cost of the reference and of the row, resistance-km (for `main`, two different scales; point 7 compares ranks) |
| `rank_base`, `rank_variant`, `rank_change` | numeric | Percentile rank of the cost among the compared pairs, (rank − 1)/(n − 1), ties = average rank, with the costs rounded to 12 significant digits first (NT1 of task 17.6); the change |
| `material_route`, `material_rank`, `material_pair` | logical | `route_overlap` < 0.5; abs(`rank_change`) ≥ 0.25; either of the two |
| `path_length_ratio` | numeric | Path length of the row / path length of the reference |
| `top_current_share` | numeric | Share of the length of the Stage-2 baseline path inside the top 20 % of the model cells (1,394) by the phase-1 total current of the row's surface (descriptive; a value for each of the 97 Stage-2 paths) |

## tbl_19_sdmres_compare_summary.csv  *(Week 17 — built, task 17.5)*

Written by `scripts/10` STEP 17.3 (Decision 27 point 7; TB1). One row per
surface. The shares, ρ, the label and the descriptive values use the
compared pairs (R4).

**As built (2026-11-14):** `main` against the Stage-2 baseline paths:
0.489 of the pairs material, ρ 0.758 — "differs"; `negexp8` against
`main`: 0.309, ρ 0.887 — "sensitive".

| Field | Type | Meaning |
|---|---|---|
| `surface`, `reference` | character | As in `tbl_19_sdmres_compare.csv` |
| `stage2_paths`, `pairs_compared`, `contiguous_02_excluded`, `no_path_excluded` | integer | 97, 94, 3 and 0 as built |
| `share_material_route`, `share_material_rank`, `share_material_pair` | numeric | Shares of the compared pairs |
| `spearman_rho` | numeric | Spearman ρ of the two path costs (rounded to 12 significant digits first; NT1) |
| `median_route_overlap` | numeric | Median of `route_overlap` (descriptive) |
| `label` | character | `main`: `agrees` if `share_material_pair` ≤ 0.20 and `spearman_rho` ≥ 0.9, else `differs`; `negexp8`: `robust` or `sensitive` by the same limits (Decision 27 point 7) |
| `rho_reff_stage2_cost` | numeric | Spearman ρ of the effective resistance of the surface and the Stage-2 `cost_rkm` (descriptive) |
| `partial_rho_reff_stage2_cost_gap` | numeric | The same, given `gap_km`: the Pearson partial correlation of the ranks (descriptive) |
| `median_redundancy` | numeric | Median of path cost / effective resistance (descriptive) |
| `median_top_current_share` | numeric | Median of `top_current_share` (descriptive) |
| `top_current_cells` | integer | The number of the top cells (1,394) |

## tbl_19_sdmres_qa.csv  *(Week 17 — built, task 17.6)*

Written by `scripts/10` STEP 17.4 (the QA of phase 1; QS1, QE1, QP1, QO1,
QT1 and QF of task 17.6). The form of `tbl_18_gistar_qa.csv`: written
before the stop on a failure. No cell id, no reserve name, no position
(check (b)).

**As built (2026-11-14):** 196 rows, 196 pass: 103 hand-made checks of
STEPs 17.1–17.4 (`test case`), 89 checks of the second path, 4
information rows.

| Field | Type | Meaning |
|---|---|---|
| `group` | character | `test case`, `inputs`, `surface`, `graph`, `reserves`, `pairs`, `circuit`, `current`, `paths`, `comparison`, `figures`, `publish`, `info` |
| `check` | character | What the row checks (or, for `info`, the fact) |
| `value` | character | A count, a largest difference or a fact; no cell id and no reserve name |
| `pass` | logical | TRUE if the check passes (`info`: always TRUE) |

## tbl_19_sdmres_phase2.csv  *(Week 17 — built, task 17.6b)*

Written by `scripts/10` STEP 17.5 (Decision 27 points 6 and 8; R5, R6 and
T2a of task 17.6b), with `RUN_PHASE2 = TRUE`. One row per surface and
phase-2 pair: the fields of the phase-2 layers of
`lcp_sdm_network_7755.gpkg` without the geometry and `phase`, and the
columns of point 8. Reserve names and values; no position and no cell id
(`assert_publishable_table()`, no prefix).

**As built (2026-11-15):** 3,080 rows (1,540 pairs × 2 surfaces).

| Field | Type | Meaning |
|---|---|---|
| `p2_id`, `from_unit_id`, `from_name`, `to_unit_id`, `to_name`, `decision17`, `pair_id_decision17`, `surface`, `status`, `reff`, `cost_rkm`, `path_km`, `n_path_cells`, `n_hatched_cells`, `redundancy` | — | As in the phase-2 layers of `lcp_sdm_network_7755.gpkg` |
| `rank_reff` | integer | The rank of the pair on its surface (1 = the lowest effective resistance): `reff` rounded to 12 significant digits (NT1), then the lower `from_unit_id`, then the lower `to_unit_id` (R6). 0 (`contiguous_02`) first |
| `in_lowest` | logical | `rank_reff` ≤ 106 (the number of the pairs of Decision 17; point 8) |
| `lowest_of_from`, `lowest_of_to` | logical | TRUE if the pair is the partner of lowest `rank_reff` of its `from_unit_id` (or of its `to_unit_id`); one TRUE for each reserve on each surface |

## tbl_19_sdmres_phase2_summary.csv  *(Week 17 — built, task 17.6b)*

Written by `scripts/10` STEP 17.5 (T2a). The long form of
`tbl_19_sdmres_surface.csv`. Counts and statistics only: no cell id, no
position and no reserve name.

**As built (2026-11-15):** 48 rows. Point 8 on `main`: share 0.4811,
"differs"; `negexp8`: 0.5755 (no label).

| Field | Type | Meaning |
|---|---|---|
| `group` | character | `pairs`, `pair_rule`, `reff`, `paths` or `current` |
| `item` | character | `pairs`: the reserves, the phase-2 pairs, the pairs of Decision 17 (and those from the higher id), contiguous at 0.2°, no path, solved. `pair_rule`: `lowest_pairs` (106), `decision17_in_lowest`, `share`, `reserves_lowest_partner_not_decision17` and, on `main` only, `label_agrees` (1 or 0). `reff`: min, quartiles, max (resistance-km; solved pairs). `paths`: the count; length min, median, max (km); the median redundancy; the paths with a hatched cell and the hatched cells on the paths (k1). `current`: the cells with and without current; the median and the largest current |
| `surface` | character | `main` or `negexp8`; empty for the group `pairs` |
| `value` | numeric | The count or the statistic |
| `reading` | character | A short note; for `label_agrees`, the label (`agrees` or `differs`) |

## tbl_19_sdmres_phase2_qa.csv  *(Week 17 — built, task 17.6b)*

Written by `scripts/10` STEP 17.5 (the QA of phase 2; Q2a of task 17.6b).
The form of `tbl_19_sdmres_qa.csv`: written before the stop on a failure.
No cell id, no reserve name, no position (check (b)).

**As built (2026-11-15):** 62 rows, 62 pass: 30 hand-made checks (9 of
STEP 17.5, 21 of the engines of STEP 17.4), 29 checks, 3 information
rows.

| Field | Type | Meaning |
|---|---|---|
| `group` | character | `test case`, `inputs`, `pairs`, `decision17`, `sample`, `paths`, `pair rule`, `summary`, `publish`, `info` |
| `check`, `value`, `pass` | — | As in `tbl_19_sdmres_qa.csv` |

## tbl_20_site_qa.csv  *(Week 18 — built, task 18.6)*

Written by `scripts/11` STEP 18.2 (the QA of the render `site/_site/`;
choices q1 and x1 of task 18.6): a second path that reads the HTML pages
with `xml2`. STEP 18.2 runs only when `site/_site/` is newer than the site
files. The table is written before the stop on a failure. Check names,
counts and file names; no position and no cell id.

**As built (2026-11-21):** 45 rows, 45 pass: 23 hand-made checks (`test
case`: 14 of STEP 18.1, 9 of STEP 18.2) and 22 checks of the render.
*(2026-11-27, task 19.4: 57 rows, 57 pass — 29 hand-made checks (19 of
STEP 18.1, 10 of STEP 18.2) and 28 checks of the render; the new groups
`b frames` and `l map QA`; `i widgets` has two rows.)*
*(2026-11-28, task 20.2: 58 rows, 58 pass — 30 hand-made checks (20 of
STEP 18.1, 10 of STEP 18.2) and 28 checks of the render; the rows of `b
frames` and `l map QA` count 3 map files.)*
*(2026-11-29, task 20.3: 59 rows, 59 pass — 31 hand-made checks (21 of
STEP 18.1, 10 of STEP 18.2) and 28 checks of the render; 6 map files.)*
*(2026-11-29, task 20.4: 60 rows, 60 pass — 32 hand-made checks (22 of
STEP 18.1, 10 of STEP 18.2) and 28 checks of the render; 8 map files. im1:
the first row of `b images` checks that the count of the images is the
count of the figures that are not on `SITE_MAPS` (value "0 of 0 ;
expected 0").)*
*(2026-11-29, task 20.5: 72 rows, 72 pass — 35 hand-made checks (22 of
STEP 18.1, 13 of STEP 18.2) and 37 checks of the render. fa1: four more
rows of `b frames` (the class and the lazy load of the map frames; the
chart frame; the CSS rule of `_quarto.yml` on each page with a map frame;
no rule in a `.qmd` file). pz1: the new group `m sizes` — one row for each
page with frames (value: the frames, the raw bytes and the gzip bytes;
report only) and one row for `_site/` (at most 1 GB).)*

| Field | Type | Meaning |
|---|---|---|
| `group` | character | `test case`, `a pages`, `b images`, `b frames`, `c alt text`, `d tables`, `e links`, `f _site`, `g site/`, `h positions`, `i widgets`, `j tables list`, `k version`, `l map QA` *(`b frames` and `l map QA` since 2026-11-27)*, `m sizes` *(since 2026-11-29, pz1 of task 20.5)* |
| `check` | character | What the row checks |
| `value` | character | A count (for example `8 of 8`), the items that fail, or a fact (`k version`: the pinned Quarto version) |
| `pass` | logical | TRUE if the check passes |

## tbl_21_map_qa.csv  *(Week 19 — built, task 19.4)*

Written by `scripts/12` STEP 19.2 (K1 (ii) of Decision 29 point 13; nm1 of
task 19.2): a second path that reads the JSON of each saved map or chart
file in `site/widgets/`, and the source layers and `tbl_01` again. The
table is written before the stop on a failure. Check names, counts, file
names and the MD5 of each file; no coordinate and no cell id.
*(2026-11-28, sp1 of task 20.1: STEP 20.4 writes the table, with the rows
of STEP 19.2 and its own; STEP 19.2 only prints its rows.)*

**As built (2026-11-27):** 52 rows, 52 pass: 24 hand-made checks (`test
case`: 15 of STEP 19.1, 9 of STEP 19.2), 8 checks of
`fig_01_growth_ranking.html` and 20 checks of
`fig_02_growth_animation.html`.
*(2026-11-28, task 20.2: 104 rows, 104 pass — 46 hand-made checks (17 of
STEP 19.1, 10 of STEP 19.2, 11 of STEP 20.1, 8 of STEP 20.4), 8 checks of
`fig_01`, 21 of `fig_02` (the new check of the caveat line), 28 of
`fig_03_reserve_network.html` and 1 row with `file` = `sources` (the
vertices of the two reserve layers, ro1).)*
*(2026-11-29, task 20.3: 188 rows, 188 pass — 65 hand-made checks (17 of
STEP 19.1, 10 of STEP 19.2, 11 of STEP 20.1, 11 of STEP 20.2, 16 of STEP
20.4), 8 of `fig_01`, 21 of `fig_02`, 28 of `fig_03`, 1 of the sources, 22
of `fig_04_suitability_classes.html`, 22 of `fig_05_suitability_value.html`
and 21 of `fig_06_effort_gistar.html`; the new groups `cells` and
`hatch`.)*
*(2026-11-29, task 20.4: 252 rows, 252 pass — 81 hand-made checks (17 of
STEP 19.1, 10 of STEP 19.2, 11 of STEP 20.1, 11 of STEP 20.2, 9 of STEP
20.3, 23 of STEP 20.4), 8 of `fig_01`, 21 of `fig_02`, 28 of `fig_03`, 1
of the sources, 22 of `fig_04`, 22 of `fig_05`, 21 of `fig_06`, 25 of
`fig_07_sdm_current.html` and 23 of `fig_08_sdm_paths.html`; no new
group.)*
*(2026-11-29, task 20.5: 257 rows, 257 pass — 85 hand-made checks (4 more
of STEP 20.4, the case of R13); `fig_03_reserve_network.html` has 29
checks: the new row of R13 (group `pinch points`; r1, ro1) gives the count
of the pinch points more than 0.5 km from the nearest drawn edge path of
their links, the count in each band and the maximum distance; no distance
of a single pinch point other than the maximum, and no position.)*

| Field | Type | Meaning |
|---|---|---|
| `file` | character | The map or chart file (`test case` for a hand-made check; `sources` for a check of the inputs, since 2026-11-28) |
| `group` | character | `test case`, `file`, `layers`, `coordinates`, `bounds`, `zoom`, `texts`, `rounds`, `bars`; *(2026-11-28, task 20.2)* `paths`, `nodes`, `pinch points`, `sources`; *(2026-11-29, task 20.3)* `cells`, `hatch` |
| `check` | character | What the row checks |
| `value` | character | A count (for example `56 of 56 reserves`), the calls or the zoom limits, or the MD5 of the file (the row "the MD5 of the file", read by check l of STEP 18.2) |
| `pass` | logical | TRUE if the check passes |

## Site files — `site/figures/`, `site/tables/`  *(Week 18 — built, task 18.5)*

Written by `scripts/11` STEP 18.1 (Decision 28; choices w2 and d1 of task
18.4). Do not edit them by hand: the next run writes them again. A file is
written only when its bytes change (a figure: when its MD5 changes). The
files are public on the site.

**As built (2026-11-21):** 8 figures and 11 include files.

| File | Content |
|---|---|
| `site/figures/fig_01_*` – `fig_08_*` | Copies of `outputs/figures/` (the same MD5); the static stand-ins of the skeleton *(2026-11-29, Week 20: since task 20.4 no page shows a figure as an image; each copy is the file of the link "Static version (PNG)" after the frame of its figure; STEP 18.2 checks the MD5 and the link)* |
| `site/tables/_<table name>.md` | A table of `SITE_TABLES_PAGE` (60 rows or fewer) as a pipe table: the columns of w2; numbers by d1 (a whole number as it is, other numbers to 3 significant digits); the mark `<3` kept. Then a line with the rows, the columns shown and a link to the full CSV file in the repository |
| `site/tables/_links_<page>.md` | The links of a page to its longer tables (`SITE_TABLES_LINK`), each with its row count |
| `site/tables/_links_tables.md` | The links to all files of `outputs/tables/`, for the Data page (sorted in byte order) |
| `site/tables/_tbl_03_notes.md` | `outputs/tables/tbl_03_notes.md`, with its headings 2 levels down |
| `site/widgets/<PNG stem>.html` | *(2026-11-27, Week 19)* The map and chart files of Decision 29, written by `scripts/12` STEP 19.1 (a self-contained HTML file each; written only when its bytes change). Built: `fig_01_growth_ranking.html` (a `ggiraph` chart: the values of `tbl_01`; no geometry) and `fig_02_growth_animation.html` (a `leaflet` map: the reserve outlines and the state lines, rounded to 5 decimals of a degree; the census value and class of each reserve in each round). A map file holds the coordinates of its layers *(2026-11-28, task 20.2: `fig_02` has the line of its census caveat in the legend (4,026,351 bytes). New: `fig_03_reserve_network.html`, written by STEP 20.1 (4,565,569 bytes) — the state lines; the 56 reserves (the fill of the PNG file, the outline, the name and the state); the 73 baseline edge paths at 1 km (P4a) with the fields of `tbl_13`; 47 node marks and 12 rings at the points of `pinch_node_points()` with the fields of `tbl_03`; for each of the 194 cells of 10 km that hold the 200 pinch points, the outline of the cell and one mark at its centre, with the fields of `tbl_03b` (no 1 km crossing, no unit id))* *(2026-11-29, task 20.3: new, written by STEP 20.2 — `fig_04_suitability_classes.html` (7,097,501 bytes) and `fig_05_suitability_value.html` (7,100,701 bytes): the state lines, the 56 reserve outlines, the 6,969 model cells of 0.2° (4 corners each; tier T1) with the class by rank and the cloglog value to 2 decimals in the hover text with its label, and the 32 hatched cells (a heavy outline and 3 hatch lines each); `fig_06_effort_gistar.html` (5,731,813 bytes): the same cells with the class of the effort_inat Gi* only. No cell id, rank, covariate, presence or background field, Gi* value or p-value)* *(2026-11-29, task 20.4: new, written by STEP 20.3 — `fig_07_sdm_current.html` (6,469,605 bytes): the state lines, the 56 reserve outlines, the 6,969 model cells with the class of the current by rank (no value), the 32 hatched cells, and the 97 Stage-2 baseline paths at 1 km (P4a) with the pair and `top_current_share`; `fig_08_sdm_paths.html` (4,375,441 bytes): the same outlines and hatch (no cell layer), the 94 phase-1 paths of the main surface through the cell centres (Q2) with the pair and the fields of the comparison of `tbl_19_sdmres_compare.csv`, and the 97 Stage-2 paths with `compared`. No cell id, current value, presence or background field, `negexp8` or phase-2 path)* |
| `site/_variables.yml` | *(2026-11-27, Week 19)* The values of the captions (Decision 28 point 5; vy1), written by `scripts/11` STEP 18.1 from `tbl_01`, `tbl_02` and `tbl_07_census_join_check.csv`: `fig01.n_reserves`, `fig01.n_ranked`, `fig01.n_not_ranked`, `fig01.no_panel` (names), `fig02.n_<year>`, `fig02.total_<year>`, `fig02.n_not_drawn`, `fig02.not_drawn` (names); text, with a thousands mark; a list of names in byte order, or "none" *(2026-11-28, task 20.2: 14 keys `fig03.*` from `tbl_01`, `tbl_03`, `tbl_03b`, `tbl_13` and `tbl_14_pinch_variant_comparison.csv` — `n_nodes`, `n_reserves`, `n_links`, `n_bridges`, `n_linchpin_nodes`, `n_pinch`, `n_tier1`–`n_tier3`, `n_cells10`, `n_cells10_two`, `tier1_states` (states with their counts), `variants` (the result of each variant), `not_in_network` (names); 26 keys in all)* *(2026-11-29, task 20.3: 17 keys `fig04.*` (the captions of `fig_04` and `fig_05`) from `tbl_16_sdm_counts`, `_cv`, `_sensitivity`, `_prediction` and `_reserve_check`, the GBIF DOIs from the notes of `tbl_00_data_audit.csv`, and `area_min`, `area_max` from `SDM_CELL_AREA_KM2` (ca1; checked by STEP 20.2); 13 keys `fig06.*` from `tbl_18_gistar.csv` and `tbl_00`, with `cold_note` and `qa_shares` (text); 56 keys in all)* *(2026-11-29, task 20.4: 9 keys `fig07.*` (the captions of `fig_07` and `fig_08`) from `tbl_19_sdmres_pairs`, `_compare`, `_compare_summary` and `_qa` — `n_solved`, `n_zero` (nz1: the number of the text of a row of `tbl_19_sdmres_qa`), `n_s2`, `n_cmp`, `n_mat`, `rho`, `lab_main`, `lab_neg`, `excluded` (text); 65 keys in all)* |

*(Further layers — sdm — documented as they are built.)*
