# India's Tiger Network — final report

## Summary

- **Growth.** The within-reserve census estimate went from 1,586 tigers in
  45 reserves (2014) to 2,257 tigers in 52 reserves (2022). The 49 reserves
  with an estimate in their first round and in 2022 gained 651 tigers, but
  17 of them lost tigers. Central India and Eastern Ghats (+282) and
  Shivalik-Gangetic (+239) carried most of the gain.
- **Connectivity.** Modeled least-cost paths join 56 reserves into a
  network of 47 nodes and 73 links in 3 sets. 13 links are bridges, and 8
  nodes are linchpins. 200 places where a path meets a major road are road
  pinch points. The pinch points are sensitive to the human-pressure
  multiplier of the resistance surface.
- **Habitat.** A `maxnet` model at a grain of 0.2° (cells of about 20 km)
  ranks 6,969 cells of India by relative suitability (mean test Boyce index
  0.668 over 5 spatial folds). The model agrees with the 2022 census
  density of the reserves (Spearman rho 0.379, n 51).
- **Effort.** The records follow the observers: of the 200 clusters
  (`hot` cells) of the obscured tiger records, 85 are also clusters of the
  iNaturalist records of other mammals.
- **Check.** On a resistance surface from the habitat model, the paths
  differ from the paths of the network for 46 of 94 compared pairs, and
  the pair rule of the network "differs" (51 of 106 pairs). Each set of
  paths is the result of one model; no movement data tests either set.

## 1. The question

The project asks four questions about the tiger reserves of India, with
open data and R code (`docs/proposal.md`, section 2):

1. **Growth.** How did the tiger estimate of each reserve change, and
   which reserves, landscape complexes and states carried the change?
2. **Connectivity.** Where are the likely movement routes between the
   reserves? Which reserves hold the network together, and which are
   isolated? Where do the routes meet major roads?
3. **Habitat suitability.** Where is the habitat relatively suitable for
   tigers, and does a model from public records agree with the reserves?
4. **Effort.** How much of a pattern shows where tigers are, and how much
   shows where people look for them?

The unit is the reserve. The results roll up to the landscape complex and
the state. The project uses habitat suitability, not occupancy: public
records give no detection history (Decision 1).

## 2. Data

- **Census:** the within-reserve tiger estimates of NTCA and WII for 2014,
  2018 and 2022 (Decision 6). 58 reserves are in the table; 53 have an
  estimate, and 5 were notified after 2022 (`tbl_01_reserve_growth`).
- **Outlines:** the core areas of the NTCA layer; 56 of the 58 reserves
  have an outline (Decision 4).
- **Resistance and model inputs:** ESA WorldCover 2021, Global Human
  Modification 2022, roads of OpenStreetMap, terrain from the AWS Terrain
  Tiles (Decisions 10–16, 24).
- **Records:** two GBIF downloads, the tiger
  (doi:10.15468/dl.npxmxx) and the mammals of the background
  (doi:10.15468/dl.2d523e) (`tbl_00_data_audit`).

The sources, their citations and their licenses are in
`docs/data-sources.md`.

## 3. Methods in short

- **Growth** (Decisions 6–9): the change, the percent change and the
  annual growth of each reserve from its first round with an estimate to
  2022, and the sums by landscape complex and by state.
- **Connectivity** (Decisions 14–20): a resistance surface at 1 km from
  land cover, human pressure and roads; least-cost paths between the
  pairs of nearby reserves (own engine on `terra` and `igraph`); a network
  in which a node is a reserve or a block of reserves that touch; the
  bridge links and the linchpin nodes; the road pinch points; three
  variant surfaces to test each result.
- **Habitat suitability** (Decisions 21–25): the cleaning rule of the
  records; a `maxnet` model at 0.2° on the obscured tiger records, with
  the mammal records of the same source as the background; a test by 5
  spatial folds; a prediction in five classes of equal size; a check
  against the census density of the reserves.
- **Effort** (Decisions 22, 26): density surfaces of the records, and the
  Getis–Ord Gi\* of the records on the model cells.
- **Check** (Decision 27): two resistance surfaces from the rank of the
  suitability; circuit theory and least-cost paths on the model cells; a
  comparison with the paths of the network, and a test of the pair rule
  on all 1,540 pairs of the reserves.

## 4. Results

### 4.1 Growth

- The within-reserve sum went from 1,586 tigers in 45 reserves (2014) to
  1,958 in 50 reserves (2018) and 2,257 in 52 reserves (2022)
  (`tbl_01_reserve_growth`). The set of reserves is not the same in each
  round, so the sum is not a national trend.
- The 49 reserves with an estimate in their first round and in 2022 gained
  651 tigers (`tbl_02_regional_rollup`). 32 of them gained and 17 lost
  (`tbl_01_reserve_growth`).
- The largest gains: Dudhwa (+77), Bandhavgarh (+72), Manas (+47),
  Tadoba-Andhari (+46) and Corbett (+45). The largest loss: Biligiri
  Ranganatha Temple (−31). Five reserves have an estimate of 0 in 2022:
  Dampa, Kamlang, Kawal, Sahyadri and Satkosia (`tbl_01_reserve_growth`).
- By landscape complex (`tbl_02_regional_rollup`): Central India and
  Eastern Ghats +282 (59.7 %), Shivalik-Gangetic +239 (58.9 %), Western
  Ghats +108 (19.8 %), North-East Hills and Brahmaputra +22 (13.2 %). The
  Sundarbans has no value. A percent uses only the reserves with an
  estimate above 0 in their first round (Decision 9).

### 4.2 Connectivity

- The 106 pairs of nearby reserves (Decision 17) give 97 least-cost paths;
  9 pairs touch and need no path (`tbl_12_lcp_qa`). 85 of the pairs are
  in the network; between its nodes they give 73 links.
- The network: 56 reserves, 47 nodes, 73 links, 3 sets of joined nodes
  (33, 8 and 6 nodes), 13 bridge links, 12 cut nodes and 6 pendant nodes
  (`tbl_03_reserve_network`, `tbl_13_network_links`). No node is isolated.
- The 8 linchpin nodes (`tbl_03_reserve_network`): Madhav, Guru
  Ghasidas-Tamor Pingla and Sanjay Dubri (set 1); the block of Bandipur,
  Nagarhole, Mudumalai and Sathyamangalam, Bhadra, and the block of
  Parambikulam and Anamalai (set 2); Orang, and the block of Pakke and
  Nameri (set 3). Sanjay Dubri is not a linchpin on all four surfaces.
- The paths cross 31 of the 59 NTCA corridors (`tbl_12_lcp_ntca_corridors`).
- Road pinch points: 556 road crossings in 365 sites; 200 sites are pinch
  points (tier 1: 3, tier 2: 98, tier 3: 99) (`tbl_14_road_crossings`,
  `tbl_14_pinch_points`, `tbl_03b_pinch_points`). Most are in Madhya
  Pradesh (48), Uttar Pradesh (27) and Maharashtra (24). The 3 tier-1
  pinch points are in Assam (2) and Karnataka (1).
- The variants (`tbl_14_pinch_variant_comparison`): the pinch points are
  **sensitive** to the human-pressure multiplier (Decision 14; site
  overlap 0.52) and **robust** to the road value (Decision 15). The paths
  and the network are robust to both.

### 4.3 Habitat suitability

- Of 4,606 GBIF tiger records, 300 pass the cleaning rule
  (`tbl_15_occ_cleaning`). They are too few for a model at 1 km
  (Decision 21), so the model works at 0.2° on the obscured records:
  884 records in 104 cells, against 1,486 background cells
  (`tbl_16_sdm_counts`).
- The test by 5 spatial folds (`tbl_16_sdm_cv`): a mean Boyce index of
  0.668 (from 0.36 to 0.80 by fold) and a mean test AUC of 0.749.
- The prediction ranks 6,969 model cells in five classes of equal size;
  32 cells are outside the training range and are hatched on the maps
  (`tbl_16_sdm_counts`, `tbl_16_sdm_prediction`). The output is relative
  suitability, not a probability of presence (Decision 25).
- The reserve check (`tbl_16_sdm_reserve_check`): the mean suitability of
  a reserve and its 2022 census density "agree" (Spearman rho 0.379, n 51,
  p 0.006). 56 of the 58 reserves have a value
  (`tbl_17_reserve_suitability`).

### 4.4 The effort thread

- The Gi\* of the iNaturalist mammal records (the tiger left out) at 50 km
  (`tbl_18_gistar`): 654 `hot` cells, no `cold` cell, 6,275 cells not
  significant, and 40 cells with too few neighbors. With a band of 75 km,
  1,408 cells are `cold`.
- Of the 200 `hot` cells of the obscured tiger records, 85 (0.425) are
  also `hot` for the effort of iNaturalist. Of the 52 `hot` cells of the
  clean tiger records (the 5 km set), 20 (0.385) are also `hot` for the
  effort of all observers (`tbl_18_gistar`). So a part of each tiger
  pattern is a pattern of where people look.
- The tiger Gi\* surfaces are never published; `tbl_18_gistar` gives the
  counts only (Decision 26, `docs/sensitive-data-policy.md`).

### 4.5 The check from the habitat model

- Phase 1 (`tbl_19_sdmres_compare_summary`): on the main surface from the
  habitat model, the paths of 94 compared pairs differ materially from the
  paths of the network for 46 pairs (route 29, cost rank 25); the rank
  correlation of the costs is 0.758. The label is **"differs"**. The
  second surface against the main surface: 29 of 94 pairs, rho 0.887,
  **"sensitive"**.
- Phase 2 (`tbl_19_sdmres_phase2_summary`): of all 1,540 pairs of the 56
  reserves, 1,528 have a solution (12 pairs share a model cell). Of the
  106 pairs with the lowest effective resistance on the main surface, 51
  are pairs of the network (0.481), so the pair rule of the network
  **"differs"** (on the second surface 61, 0.575). For 54 of the 56
  reserves, the partner with the lowest effective resistance is a pair of
  the network.
- 13 of the 6,969 cells carry no current (`tbl_19_sdmres_phase2_summary`).

## 5. What the project does not show

- **No observed movement.** The paths, the pinch points and the current
  are modeled. No movement data tests them.
- **The census is an estimate.** It partly shows the survey effort and the
  method of each round, and the set of reserves changes between rounds.
- **Few clean tiger records.** The model works at 0.2°, not at 1 km, and
  the records follow the observers.
- **Relative suitability.** The model ranks cells; it does not give a
  probability of presence.
- **India only.** No path crosses Nepal, Bhutan or Bangladesh.
- **The resistance values are judgment values** (Decisions 14 and 15).

The full list is the section "Limitations" of the Methods page and of
`docs/methodology.md`.

## 6. The success criteria of the proposal

| Criterion (`docs/proposal.md`, section 7) | Status |
|---|---|
| Analysis fully reproducible from a clean clone | In part. The site part runs from a clean clone on GitHub (`check-site.yml`, 2026-12-07). scripts/07, 09 and 10 gave the same tables in a second run (2026-12-05). A full run from a clean clone, with the downloads of `scripts/01`, was not done |
| All three tracks completed at a level the data supports | Yes; the habitat model at 0.2°, not at 1 km (Decision 21) |
| Growth covers all reserves with reserve-level data | Yes: the 53 reserves with an estimate (`tbl_01_reserve_growth`) |
| Every published map states its effort caveat | Yes for the maps from records: the legends of `fig_04`–`fig_08` hold the effort caveat, and `fig_02` the census caveat (checked by STEP 20.4, `tbl_21_map_qa`). `fig_03` uses no records |
| No precise sensitive location data published | Yes: no tiger record at its point; the pinch points as 10 km cells; no tiger Gi\* (checked by STEPs 18.2 and 20.4). The modeled paths are published at 1 km (Decision 29) |
| All sources cited, with their licenses | Yes: `docs/data-sources.md`; 205 verified works on the Data page (1 work not verified is not listed) |

## 7. Reproducibility

- The R packages are pinned in `renv.lock` (R 4.5.2).
- The scripts run in their number order, `scripts/01` to `scripts/12`.
  `scripts/11` and `scripts/12` write the site; each has its own QA
  (`tbl_20_site_qa`, `tbl_21_map_qa`).
- The files under `data/` are not in the repository: `scripts/01`
  downloads the open data.
- The 29 Decisions, the change log and its archive are in
  `docs/methodology.md` and `docs/methodology-changelog-archive.md`; the
  fields of each table are in `docs/data-dictionary.md`.

## 8. Future work

- **Movement data:** GPS or camera-trap data to test the modeled paths
  and the pinch points.
- **A finer habitat model:** a model at 1 km when more clean tiger records
  are open (Decision 21).
- **Routes across borders:** a surface that includes Nepal, Bhutan and
  Bangladesh.
- **Corridor width:** circuit theory at 1 km near the pinch points; a
  least-cost path has no width (Decision 20).
- **Road traffic:** traffic volume in place of the road class.
- **The next census round:** the per-reserve estimates of the next round,
  and of 2006 and 2010 if they become open (Decision 6).
- **The reserve outlines:** the 6 pairs of outlines that overlap (a
  limitation since task 18.1).
- **Open checks:** the cause of 2 of the 13 cells with no current; a full
  run from a clean clone with the downloads.
