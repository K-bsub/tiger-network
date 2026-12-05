# Data Sources

Human-readable citations, access steps, and licences. The machine-readable
inventory that `scripts/00b_audit_data.R` checks against is
`data/data_manifest.csv`. Keep the two in sync: if you add a dataset, add a row
to the manifest and a section here.

Most datasets come from the two earlier tiger projects. **Run the audit
(`00b`) before re-downloading** — space was reclaimed and some files may be gone.

---

## Population

### NTCA All India Tiger Estimation (2006, 2010, 2014, 2018, 2022)
- **Role:** Primary population data (growth track).
- **Source:** National Tiger Conservation Authority & Wildlife Institute of India.
- **Access:** https://ntca.gov.in — PDF reports + Excel. **Manual.**
- **Licence:** Government of India.
- **Extracted (Week 4):** the per-reserve within-reserve SECR series lives in a
  **table only for 2014 (Table 2.2, pp.22-23), 2018 (Table 3.4, pp.42-43), and
  2022 (Table I.3.3, pp.28-29)**. **2006 and 2010 carry no per-reserve table** —
  their finest tabulated unit is state × landscape complex (Table ES.1), and
  reserve-anchored figures appear only in landscape-chapter prose. So the growth
  series is 2014/2018/2022 (Decision 6). Output: `census_reserve_long.csv` (148
  within-reserve rows, 53 reserves) + 5 never-estimated flags. Per-round
  locators: `outputs/tables/tbl_04_census_source_map.csv`. **Note:** the 2022
  Table I.3.3 PDF text layer is corrupt — values were transcribed from a page
  raster. Take the **within**-reserve column, never "utilising".

### Singh & Sen (2015) — assessed, NOT usable as a numeric source
- **Role (revised, Week 4):** originally logged as a Bandipur/Nagarahole
  2006–2010 gap-fill. On inspection it **supplies no reserve-level values**: its
  per-reserve figures are **normalised bar charts** (0–120 index, captioned
  "Source: NTCA"), not counts, and its only hard numbers are landscape/national
  totals already in the NTCA reports. Useful for **trend direction only**, not
  for values. See `outputs/tables/tbl_04_secondary_sources_2006_2010.md`.
- **Source:** *Am Research Thoughts*, Vol. 1, pp. 1796–1812.
- **Licence:** Research paper. Context only, not a data source.

### Reserve-specific 2006 papers (assessed, secondary context only)
- **Role:** Checked in Week 4 for reserve-level 2006/2010 counts to supplement
  the prose. None yields a comparable count: Gopal et al. (2010, *Oryx*) gives
  Panna 2006 **occupancy** (not a count); Jhala et al. (2011, *J. Appl. Ecol.*)
  is source-population scale; Harihar et al. (2017) documents 2006/2010 vs 2014+
  **non-comparability**. Full write-up in
  `outputs/tables/tbl_04_secondary_sources_2006_2010.md`; citations in
  `references.md`.

---

## Boundaries

Boundary source is fixed by **Decision 4** (see `docs/methodology.md`). The
NTCA DSS KML is the single geometry source for reserves and corridors; reserve
**area and density come from the NTCA census table, not from the polygon
geometry**. The Week-2 assessment of the alternatives is recorded below so the
rejections are not re-litigated.

### NTCA DSS — PA / TR / Corridor KML (PRIMARY, chosen)
- **Role:** Single geometry source — reserve boundaries (mapping, connectivity)
  and tiger corridors (connectivity track). **Not** used for reserve area.
- **Source:** National Tiger Conservation Authority, Decision Support System
  (https://ntca.gov.in/dss/).
- **Full citation:** National Tiger Conservation Authority (2022).
  *PA_TR_Corridor_Final* [KML Dataset]. Decision Support System, NTCA, Ministry
  of Environment, Forests and Climate Change, Government of India, New Delhi.
  July 2022.
- **Direct download:**
  https://ntca.gov.in/wp-content/uploads/2022/07/PA_TR_Corridor_Final.zip
  (direct ZIP, no login).
- **Raw file:** `data/raw/ntca/PA_TR_Corridor_Final/PA_TR_Corridor_Final.kml`
- **CRS (raw):** EPSG:4326. **Licence:** Government of India; attribution
  required; research/education use.
- **Currency:** July 2022.
- **Basis and limits:** geometry is the **core protected-area polygon, not the
  legal core-plus-buffer tiger-reserve extent** (polygon/census ratio median
  0.515 as built 2026-10-02 — earlier text said ~0.58; most polygons
  under-state the legal area). The KML holds
  national-park / sanctuary polygons, so each reserve is built from its
  constituent PA(s) via `data/raw/ntca/reserve_pa_crosswalk.csv` and dissolved
  (see the Week-3 change log in `docs/methodology.md`). Covers 55 of 58 reserves
  by name. Amrabad has no polygon of its own, but its area lies inside the
  undivided Nagarjunasagar-Srisailam polygon; `scripts/02` splits that polygon
  at the state boundary (Decision 17, D1a), so 56 reserves have geometry.
  Pilibhit and Dholpur-Karauli (2014+ reserves, absent from the July-2022 KML)
  are kept as geometry-absent rows.
  Corridors are separate named polygons (`Corridor` field, some blank); the
  connectivity track re-extracts them. Infrastructure-clearance dataset, not
  peer-reviewed spatial data — authoritative for approximate extents only.

### KBA Global — Key Biodiversity Areas (assessed, NOT selected)
- **Role:** Phase 1 boundary source; assessed in Week 2 as an alternative.
- **Source:** BirdLife International / KBA Partnership
  (https://www.keybiodiversityareas.org). **Licence:** Non-commercial,
  attribution required.
- **Why not selected:** covers 51 of 58 reserves (fewer than the KML), has the
  **same core-PA area limitation** as the KML (it stores the core NP/sanctuary
  polygon, not the legal TR extent), and carries **no corridor geometry**. The
  KML gives better coverage and corridors from one source, so KBA adds nothing.
- **Phase-1 note (superseded framing):** Phase 1 saw KBA *inflate* Corbett
  (buffer-inclusive polygon). At national scale the dominant error is the
  opposite — *under*-statement from core-only polygons. Either way, KBA is not a
  legal-TR-extent layer. Kept for reference only.

### WDPA (Protected Planet) — India (REJECTED, unusable)
- **Role:** Considered as an open, standards-based boundary source.
- **Why rejected:** India shares **zero national protected areas** with the
  public WDPA. The India country profile states "Number of national
  designations only = 0" for both WDPA and WD-OECM. The India extract holds only
  international designations (Ramsar sites, World Heritage Sites, one Biosphere
  Reserve — 63 polygons), no national parks, sanctuaries, or tiger reserves.
  WDPA cannot supply reserve boundaries for India. Recorded so this is not
  re-checked.

### Reserve→PA crosswalk (project-built reference)
- **Role:** Maps each of the 58 tiger reserves to its constituent KML PA
  polygon name(s) (exact KML spelling, `;`-separated for multi-part reserves).
  Drives the reserve build in `scripts/02`. Also carries a **provisional**
  `area_km2_placeholder` (source: published NTCA/Wikipedia core+buffer totals),
  overwritten from the NTCA census in Week 5.
- **File:** `data/raw/ntca/reserve_pa_crosswalk.csv` (hand-reviewed;
  gitignored with the rest of `data/raw`).
- **Built:** Week 3, from the KML PA names + the NTCA 58-reserve reference list.

### Administrative boundaries — states and districts
- **Role:** State/district context and roll-up (Decision 2 units).
- **States:** Natural Earth admin-1 via `rnaturalearth::ne_states` (public
  domain). 36 states/UTs. Output `boundary_states_ne_7755.gpkg`.
- **Districts:** DataMeet Census-2011 shapefile
  (`datameet/maps` → `Districts/Census_2011/2011_Dist`), pulled file-by-file from
  raw.githubusercontent.com, CC BY 4.0. 641 districts. Output
  `boundary_districts_datameet2011_7755.gpkg`.
- **Vintage caveat:** DataMeet districts are **Census 2011** — India has split
  many districts since, so newer districts are absent. Fine for context /
  roll-up; note before any district-level attribute join.

---

## Occurrences and effort

### GBIF — Panthera tigris in India
- **Role:** Occurrence data for SDM and the effort thread.
- **Source:** https://www.gbif.org (`rgbif` `occ_download`).
- **DOI:** https://doi.org/10.15468/dl.npxmxx (accessed 2026-09-07).
- **Citation:** GBIF.org (2026-09-07) GBIF Occurrence Download
  https://doi.org/10.15468/dl.npxmxx
- **Licence:** CC BY-NC 4.0, the licence of the download (GBIF API,
  2026-12-03). *(Corrected 2026-12-03, task 21.5: the line said "CC BY /
  CC0 per record"; the download also holds records with a non-commercial
  licence, and GBIF gives the download the CC BY-NC 4.0 licence.)*
- **Method:** national bbox predicate, then clipped to the India boundary on
  import (see `scripts/01`). 4,606 records inside India (93% of the bbox pull).
- **Note (quality, for Week 13):** median coordinate uncertainty ~30 km; a large
  fraction will be dropped at the 1 km grid. Year span 1840–2026 (windowed at
  cleaning). Raw clipped points in
  `data/interim/occ_tiger_gbif_raw_7755.gpkg`.
- **Cleaning (Week 13, Decision 21; `scripts/08`):** the rule reads the
  SIMPLE_CSV file of this download again (the interim layer lacks
  `occurrenceStatus` and `issue`); the entry state is the same 4,606 records
  (by `gbifID`). 300 records kept: 45 with an uncertainty of 1 km or less
  (17 cells of 1 km), 255 above 1 km and up to 5 km. The 1,842 iNaturalist
  records all have an uncertainty of 25 km or more (obscured); 884 of them
  form the obscured set. The largest dataset, "Bengal Tiger (Panthera
  tigris) Sighting based on Photographs from Facebook in India" (2,306
  records), gives 273 of the 300 kept records. Clean layers
  `data/processed/occ_tiger_gbif_clean_7755.gpkg` and
  `occ_tiger_gbif_obscured_7755.gpkg` (gitignored). Counts in
  `outputs/tables/tbl_15_*`.

### GBIF — target-group background (Mammalia only)
- **Role:** Sampling-effort layer; target-group bias correction for the SDM.
  **New to this project.**
- **Source:** https://www.gbif.org async `occ_download` (no 10k cap).
- **DOI:** https://doi.org/10.15468/dl.2d523e (accessed 2026-09-07).
- **Citation:** GBIF.org (2026-09-07) GBIF Occurrence Download
  https://doi.org/10.15468/dl.2d523e
- **Licence:** CC BY-NC 4.0, the licence of the download (GBIF API,
  2026-12-03). *(Corrected 2026-12-03, task 21.5: the line said "CC BY /
  CC0 per record".)*
- **Scope:** all Mammalia (class), tiger excluded, 2006–2022, national bbox →
  clipped to India. 39,057 points inside India (75% of pull). **Mammalia only,
  not all vertebrates** — see Decision 5 (birds/fish do not share the tiger's
  sampling bias). Raw clipped points in
  `data/interim/effort_background_tgs_7755.gpkg`.
- **Cleaning (Week 13, Decision 21 point 7; `scripts/08`):** the same rule
  as the tiger records, on the SIMPLE_CSV file of this download (the interim
  layer holds only `yr`); the entry state is the same 39,057 records.
  23,901 kept (20,905 with an uncertainty of 1 km or less). 38 datasets;
  iNaturalist gives 21,083 of the entry state. Clean layer
  `data/processed/effort_background_tgs_clean_7755.gpkg` (gitignored); taxa
  in `outputs/tables/tbl_15_background_taxa.csv`.

---

## Covariates

### ESA WorldCover 2021 v200
- **Role:** Land cover for resistance surface and SDM.
- **Source:** https://esa-worldcover.org (public AWS COGs, EPSG:4326).
- **DOI:** https://doi.org/10.5281/zenodo.7254221. **Resolution:** 10 m.
  **Licence:** CC BY 4.0.
- **Acquisition (as built, `scripts/01`):** 3°×3° tiles windowed-read via
  `/vsicurl` (lower-left-corner naming, e.g. N21E078), each reprojected to 1 km
  EPSG:7755 by **modal (majority) class** (categorical layer), then merged and
  clipped to India. 88 tiles overlap the AOI. Output:
  `data/interim/cov_landcover_worldcover2021_1km_7755.tif`; per-tile 1 km cache
  in `data/raw/worldcover/tiles_1km/` (resumable).
- **Stack source since Decision 12 (Week 9):** the covariate stack no longer
  uses the masked interim layer. `scripts/06` merges the 88 **unmasked** cached
  tiles, resamples them onto the stack template, and masks to India on the
  template. The interim layer above was masked on the `scripts/01` grid, which
  left 1,778 India cells with no class after the resample (a one-cell edge
  shift). **Keep the tile cache** — it is now a required input. 7 India cells
  still have no class; all sit on 3° tile corners (24°N with 75°E, 87°E, 93°E),
  probably a seam from the per-tile reprojection. Accepted (Decision 13).
- **Class codes present:** 10,20,30,40,50,60,70,80,90,95,100 (all 11 expected).
- **Known issue (from Bay Area):** under-maps chaparral/shrub; check relevance
  for Indian dry-forest classes at model fit. Per-class fractional cover, if
  needed, is a Week-8 zonal step over reserves/corridors (as in Phase 2), not a
  re-pull.

### Terrain — elevation, slope, TRI (AWS Terrain Tiles)
- **Role:** Elevation, slope, and TRI covariates for the SDM (and connectivity).
- **Source:** AWS Open Data Terrain Tiles via `elevatr::get_elev_raster`
  (Mapzen/Tilezen synthesis DEM). https://registry.opendata.aws/terrain-tiles/
- **Licence:** Public domain / open (see AWS Terrain Tiles attribution).
  *(2026-12-03, task 21.5: the attribution page of the tiles,
  https://github.com/tilezen/joerd/blob/master/docs/attribution.md, calls
  SRTM, GMTED2010, 3DEP and ETOPO1 public domain and asks for a credit line
  for each source, for example "SRTM data courtesy of the U.S. Geological
  Survey". Which sources the zoom-7 tiles of India use is not checked.)*
- **Acquisition (as built, `scripts/01`):** DEM pulled at **zoom 7** (~1 km at
  India latitudes — matched to the covariate grid, no 30 m national over-pull),
  clipped to India. **Slope (degrees) and TRI derived on the native DEM** with
  `terra::terrain()` before resampling (deriving after coarsening would
  understate ruggedness), then all three reprojected to the 1 km EPSG:7755
  template (bilinear). Raw DEM cached as
  `data/raw/terrain/dem_india_aws_z7_4326.tif`; 3-band output
  `data/interim/cov_terrain_1km_7755.tif`.
- **Coverage check:** DEM covers the full India bbox; interior fully filled
  (3,067,585 cells inside India). Ranges: elevation −413 to 7,914 m, slope 0–45°
  (1 km-aggregated), TRI 0–635. *(Note 2026-09-26: the −413 m minimum was first
  read as "coastal/salt-flat lows". India's lowest land is about −2 m, so the
  negative values are probably sea-floor depths that the AWS terrain tiles carry
  for water. Not verified. After the Week-9 rebuild the stack includes more
  water and edge cells and its elevation minimum is −434.2 m (`d13` build).
  Treatment is a Week-14 decision.)*
- **Stack source since Decision 13 (Week 9):** `scripts/06` rebuilds the three
  terrain bands from the raw DEM `dem_india_aws_z7_4326.tif` along the same path
  as `scripts/01` Block 7, but without its India mask, then masks to India on
  the stack template. The interim layer above was masked on the `scripts/01`
  grid, which left the stack's edge cells without terrain after the resample.
  **Keep the raw DEM** — it is now a required input.
- **Superseded plan:** Phase 1 used SRTM 30 m tiles (EarthExplorer). Replaced
  here by elevatr AWS tiles at 1 km — no national 30 m pull needed for a 1 km
  covariate.

### Global Human Modification (gHM)
- **Role:** Human-pressure covariate for connectivity and SDM.
- **Source:** Theobald et al. 2024/2025 v3, Zenodo record 14502573, 2022 static
  snapshot, all-threats-combined (AA), 300 m COG, EPSG:4326.
- **DOI:** https://doi.org/10.5281/zenodo.14502573 (data);
  https://doi.org/10.1038/s41597-025-04892-2 (paper). **Licence:** CC BY 4.0.
- **File:** `HMv20240801_2022s_AA_300.tif` (AA = all threats; other codes on the
  record: BU/HI/FR/TI/AG/EX/NS/PO).
- **Acquisition (as built, `scripts/01`):** windowed `/vsicurl` read → clip →
  reproject to 1 km EPSG:7755 (bilinear, continuous 0–1). Output:
  `data/interim/cov_ghm2022_1km_7755.tif`; source stamp in
  `data/raw/ghm/ghm_source_stamp.txt`.
- **Check:** India min/max 0 / 0.993, mean 0.377 (values correctly within 0–1).
- **Coverage gap and fill (Week 9):** the 1 km layer is `NA` in 55,049 India
  cells where the other covariates have values — mostly water and the land
  cells next to it (likely cause: gHM is `NA` over water and the bilinear
  resample spreads `NA` one cell onto land; not tested). `scripts/06` STEP 8.4b
  fills these by an iterative 3 × 3 focal mean, at most 5 passes (Decision 11):
  56,729 filled in the final (`d13`) build; 91 water cells stay `NA`. The
  interim layer itself is not changed.
- **Chosen over** Kennedy 2019 (per Bay Area Decision 15).

### OpenStreetMap — roads, settlements and zoos (India)
- **Role:** Road barriers for connectivity; city and town points for the
  settlement surface of the effort thread (Decision 22); zoos for the
  occurrence cleaning (Decision 21 step 8).
- **Source:** Geofabrik India `.osm.pbf` via `osmextract::oe_get`
  (https://download.geofabrik.de/asia/india.html). **Licence:** ODbL —
  attribution required (© OpenStreetMap contributors).
- **Acquisition (as built, `scripts/01`):** Geofabrik India extract (~1.5 GB
  pbf, cached in `data/raw/osm/geofabrik_cache/`), filtered server-side via GDAL
  SQL, clipped to India, reprojected to EPSG:7755.
  - **Roads** (`highway`): motorway, trunk, primary, secondary, tertiary (+
    `_link` ramps). **885,669 features** — tertiary-dominated (432,689).
    Residential/track excluded. Output `osm_roads_major_7755.gpkg`.
  - **Settlements** (`place`): city (495), town (4,102), village (195,203) —
    **199,800 points total**. Output `osm_settlements_7755.gpkg`.
  - **Zoos** (`tourism` = zoo; added 2026-10-11, task 13.3): points and areas,
    from the cached Week-2 pbf (no new download; `scripts/01` Block 6, zoo
    block). Kept: the features within 1 km of India (`OCC_ZOO_DIST_M`), so
    that a zoo just outside India can remove a record inside it. **154
    features: 63 points, 91 areas.** Output `osm_zoos_7755.gpkg`. The GDAL
    read of the area layer gave 7 warnings "Non closed ring detected" (GDAL
    accepts such a ring); `scripts/08` makes the areas valid in memory and
    counts the invalid ones. The OSM coverage of zoos in India is not known
    (Decision 21, Limitations).
- **Settlements — flag for Week 13 (KDE):** the settlement layer is
  **village-dominated** (~195k of 199,800). A 15 km KDE over that many points
  will near-saturate across India and may not discriminate. Consider trimming to
  city/town (4,597 points) or a smaller radius when the density surface is built.
  This is a pending Decision (see `docs/methodology.md`, "Decisions pending").
  *(2026-10-17: closed by **Decision 22**. The settlement surface uses city
  and town only (4,597 points); the village points are not used, because
  OpenStreetMap holds about 30 % of the 640,932 Census-2011 villages (rough
  comparison). Kernel: quartic, radius 20 km (`KDE_RADIUS_M`), as the other
  Week-13 surfaces. The "15 km" above is the settlement radius of the
  Phase-2 plan; 20 km is the Phase-1 radius.)*
  The resistance surfaces do not use this layer; human pressure enters them
  through gHM (Decision 14).
- **Tertiary roads — closed by Decision 15 (Week 9):** tertiary roads dominate
  the road layer. They are **not** a barrier class in the resistance surfaces;
  gHM carries their effect. The distance-to-road covariate (Week 8) keeps all
  five classes.

### ISFR 2021 Chapter 4 — forest and corridors
- **Role:** Per-reserve forest cover (VDF/MDF/OF) and documented corridors.
  **Also used (Week 5) as a cross-check for reserve area** — see the note below.
- **Source:** Forest Survey of India (https://fsi.nic.in). **Manual.**
- **Licence:** Government of India.
- **Acquired:** ISFR 2021 report fetched to `data/raw/forest/` (manual). This is
  the 2021 edition — the Phase-1 survivor was ISFR 2017 (wrong edition), so a
  fresh 2021 pull was needed. Per-reserve forest tables are extracted from the
  PDF in a later step (Stage 1/2), not at download.
- **Area cross-check (Week 5, NOT the area source):** ISFR Table 4.5 carries an
  "Area as per digitized Tiger Reserve Boundary" column (source: WII Dehradun) —
  a **GIS polygon area** for 52 reserves, total 74,710.53 km². This is **not** the
  legal notified core+buffer total and is **not** used for `area_km2` (Decision 8).
  It served only as a cross-check against the notified areas
  (`outputs/tables/tbl_05b_isfr_area_crosscheck.csv`): median difference 5.2%,
  15 reserves >15% (WII polygon vs notified extent genuinely differ).

### Reserve area — NTCA-notified core+buffer total (PRIMARY for area, Decision 8)
- **Role:** `area_km2` and `density_2022` in `stats_reserve_census_7755.gpkg`.
- **Source:** NTCA / state tiger-reserve notifications, consolidated in the
  Wikipedia "Tiger reserves of India" table (which cites the NTCA notifications
  and FSI ISFR 2021). All 58 reserves.
- **Why not the census reports or ISFR:** neither NTCA census report (2018/2022)
  tabulates reserve area — their reserve tables are population only. ISFR 2021
  carries a WII *digitized-boundary* GIS area, not the notified total (see above).
  So the notified core+buffer figures are the only all-58 legal-extent source.
  See **Decision 8** in `docs/methodology.md`.
- **File:** `outputs/tables/tbl_05_area_source_map.csv` (per-reserve core / buffer
  / total + `area_source = ntca_notification` + ISFR cross-check + confidence).
- **Check:** sum of the 58 notified totals = 84,507 km² vs NTCA's stated
  national total 84,487 km² (0.02% apart).
