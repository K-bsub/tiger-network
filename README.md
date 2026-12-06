# India's Tiger Network

**Growth, connectivity and habitat suitability across India's tiger reserves**

A reproducible, open-source spatial analysis built entirely in R.
Scales up and ports to R the two earlier wild cat projects:
[tiger-conservation-india](https://github.com/K-bsub/tiger-conservation-india)
(Phase 1 growth, ArcGIS) and its planned Phase 2 connectivity study.
Sibling in method to
[bay-area-wildcats](https://github.com/K-bsub/bay-area-wildcats).

| | |
|---|---|
| **Author** | Kiran Balasubramanian |
| **Status** | **Week 21 done (2026-12-01 to 2026-12-05) — the author's text and the quality check.** The seven pages hold the author's text, captions and descriptions, with no draft note left; each number of the text comes from a committed table (`site/_variables.yml`, 84 keys). The site uses US spelling. The Methods page has the Limitations; the Data & References page lists the data sources and 205 verified works. On a narrow screen a map frame is 560 px high and its legend shows with a button. Each page has a link "Skip to the content", and a map shows an outline when it has the keyboard focus. QA: STEP 20.4 201 of 201 (`tbl_21_map_qa.csv`), STEP 18.2 80 of 80 (`tbl_20_site_qa.csv`). The paths, the pinch points and the current are modeled, not observed tiger movement. Next: **Week 22** — the final QA, the final report and the close of the decision log. **Week 20 done (2026-11-28 to 2026-11-29) — the interactive maps of `fig_03`–`fig_08`.** Each of the eight figures of the site is now an interactive map or chart in a frame, with a draft caption and a link to its PNG file. `scripts/12_build_maps.R` writes the maps (STEPs 20.1–20.3) and checks each saved file by a second path (STEP 20.4: 201 of 201, `tbl_21_map_qa.csv`); the site QA is 72 of 72 (`tbl_20_site_qa.csv`; with the frames and the sizes). The map files of a page are 4.2–19.9 MB (about 16–25 % as gzip). The paths, the pinch points and the current are modelled, not observed tiger movement. Next: **Week 21** — the author's text, the edit of the drafts, the Limitations. **Week 19 complete (2026-11-27) — the published layers and the first interactive figures.** **Decision 29** fixed what a map file of the site may hold (the layers of its figure only; the reserve outlines as built; the Stage-2 paths at 1 km with a maximum zoom; the 0.2° cells with their class; no download; a check of each coordinate of a map file). `scripts/12_build_maps.R` writes the interactive `fig_01` (a chart) and `fig_02` (a map) for the Growth page, and checks each saved file by a second path (QA 52 of 52, `tbl_21_map_qa.csv`; the site QA 57 of 57). They went live with the push of task 19.6. **Week 18 complete (2026-11-21) — the open items and the skeleton of the story site.** The four open analysis items are closed; no analysis output changed. **Decision 28** fixed the form of the story site: seven pages; interactive maps, and an interactive `fig_01`, where the rule of the published layers allows (Decision 29, Week 19); the PNG files as the record in the repository; captions as page text with the numbers from code; no R code in the pages; a deploy on each push of `site/**`. The skeleton is live, with the PNG stand-ins, the tables of 60 rows or fewer and draft text (`scripts/11_build_site.R`; QA 45 of 45, `tbl_20_site_qa.csv`). **Week 17:** an SDM-based check of the connectivity result (Decision 27): the SDM-based paths **"differ"** from the Stage-2 paths (46 of 94 compared pairs material), the variant is **"sensitive"**, and the pair rule of Decision 17 **"differs"** (51 of 106); `fig_07`, `fig_08` and the `tbl_19_sdmres_*` tables; the paths and the current are modelled, not observed movement. **Week 16:** four Gi* on the 0.2° model cells (Decision 26); the tiger Gi* are never published; `fig_04`–`fig_06` (relative suitability at 0.2°, not a probability of presence; the effort Gi*); QA 113 of 113 — Stage 3 (habitat suitability) complete. **Week 15:** the prediction at 0.2° (five classes of equal count); the reserve check r1 "agrees" (Spearman ρ 0.379 with the 2022 census density, n 51, p 0.006); r2 not published; `tbl_17_reserve_suitability.csv`. **Week 14:** a `maxnet` model at the 0.2° grain (about 20 km) on the obscured iNaturalist tiger records (104 presence cells), with the clean iNaturalist mammal records as the background; no 1 km model (Decision 21); a mean test Boyce index of 0.668 over 5 spatial folds. **Earlier:** Stage 1 (Growth) complete in Week 7; Stage 2 (Connectivity) complete in Week 12 — least-cost paths, the reserve network and road pinch points (Decisions 17–20; 200 pinch points, sensitive to the gHM multiplier), each published position as a 10 km grid cell (`tbl_03_reserve_network.csv`, `tbl_03b_pinch_points.csv`, `tbl_03_notes.md`, `fig_03_reserve_network.png`); the paths and crossings are modelled, not observed tiger movement. Week 13: occurrence cleaning (Decision 21) and effort surfaces (Decision 22; the tiger surface is never published; `tbl_15_occ_by_reserve.csv` gives a tiger count of 1 or 2 as `<3`). The results of the closed stages: `docs/methodology.md`, change log, "Weeks 3–13". |
| **Focal species** | *Panthera tigris* (Bengal tiger) |
| **Study area** | India — all tiger reserves with reserve-level census data |
| **Primary unit** | Reserve, rolled up to landscape complex and state |
| **Analysis CRS** | EPSG:7755 — WGS 84 / India NSF LCC (national equal-area/conformal frame) |
| **Stack** | R (sf, terra, xml2, igraph, ggplot2, gganimate + gifski; own least-cost-path engine on `terra` + `igraph`, Decision 17; density surfaces by `terra::focal()`, Decision 22; `maxnet` for the SDM, Decisions 23–24; own code for Gi*, Decision 26; own circuit-theory code on `Matrix` and least-cost paths on `igraph` for the SDM-based check, Decision 27), Quarto 1.10.18 (pinned in `publish.yml`) for the story site, built by `scripts/11_build_site.R` (`xml2` for its QA); `leaflet` (maps) and `ggiraph` (the chart of `fig_01`), saved as self-contained files by `scripts/12_build_maps.R` (Decision 29; Weeks 19–20) |
| **Story site** | Live: https://K-bsub.github.io/tiger-network/ — seven pages; each of the eight figures is an interactive map or chart in a frame, with a link to its PNG file (Weeks 19–20; Decisions 28 and 29); the tables of 60 rows or fewer, and links to the longer tables. The text, the captions and the texts of the maps are the author's (Week 21) |

---

## What this project is (and is not)

This is a **port and scale-up**, not a new subject. Three earlier pieces of
work feed into it:

- **Phase 1 (complete, ArcGIS):** tiger population growth 2006–2022 for
  **7 featured reserves**. Growth, KDE, and Gi* hot spots.
- **Phase 2 (proposed, never run, ArcGIS):** corridor connectivity and threat
  mapping for the **same 7 reserves**.
- **Bay Area wild cats (complete, R):** the connectivity + occupancy R
  toolchain, docs discipline, and sensitive-data policy reused here.

This project runs **three analyses in R for all reserves**, not seven:

| Priority | Track | Method | Prior basis |
|---|---|---|---|
| 1 | **Growth** | Per-reserve census metrics 2014/2018/2022 (Decision 6), 3-frame animated choropleth | Phase 1, scaled 7 → all |
| 2 | **Connectivity** | Least-cost paths + reserve-network graph + road pinch points | Phase 2 plan, ported ArcGIS → R |
| 3 | **Habitat suitability** | SDM (`maxnet`), sampling-bias corrected | New; the honest form of "occupancy" |
| — | **Effort / observer bias** | Woven through all three as a caveat | Signature thread from both prior projects |

### Why "habitat suitability", not "occupancy"

Occupancy models need a **detection history** — repeat visits to defined sites
with detection / non-detection. Opportunistic GBIF tiger records cannot supply
one: Phase 1 kept only ~116 clean baseline points and found strong observer
bias (the Ranthambore cold-spot result). This project therefore models
**habitat suitability (SDM)** from occurrence data, which is defensible with
those data, and does **not** claim occupancy. This is fixed as a Decision
before any modelling — see `docs/methodology.md`.

---

## Repository structure

```
tiger-network/
├── docs/               Project documentation (proposal, plan, methodology, data)
├── R/                  Reusable functions and project configuration
├── scripts/            Numbered analysis pipeline (run in order)
├── data/
│   ├── raw/            Downloaded, unmodified source data      [gitignored]
│   ├── interim/        Intermediate processing artefacts       [gitignored]
│   ├── processed/      Analysis-ready layers (.gpkg / .tif)    [gitignored]
│   └── restricted/     Sensitive data, if any                  [NEVER committed]
├── outputs/            Figures, tables, rasters, fitted models
├── site/               Quarto story site (published to GitHub Pages)
│   ├── figures/        Copies of outputs/figures/ (written by scripts/11)
│   ├── tables/         Table include files _*.md (written by scripts/11)
│   ├── widgets/        The map and chart files (written by scripts/12)
│   └── media/images/   Site imagery (in-project so it deploys)
└── media/              Imagery attribution records
```

Data is **not** stored in this repository. Every dataset is publicly
downloadable — see `data/README.md` for acquisition steps and
`docs/data-sources.md` for citations and licences.

---

## Getting started

```r
# 1. Open tiger-network.Rproj in RStudio

# 2. Install and verify the spatial toolchain (GDAL/GEOS/PROJ) first
source("scripts/00a_setup_environment.R")

# 3. AUDIT what is still on disk from prior projects (space was reclaimed;
#    some downloads may be gone). This reads data/data_manifest.csv as the
#    expected inventory and reports present / missing.
source("scripts/00b_audit_data.R")     # writes outputs/tables/tbl_00_data_audit.csv

# 4. First time only — initialise the reproducible environment
install.packages("renv")
renv::init()          # then renv::snapshot(); commit renv.lock

# 5. Re-acquire only what the audit reports missing (see data/README.md),
#    then run the pipeline in order
source("scripts/01_download_open_data.R")
source("scripts/02_prepare_boundaries.R")
# ... etc.

# 6. The story site (Decision 28): source the site script (STEP 18.1),
#    then the map script (STEPs 19.1-20.4: the chart, the maps and their QA;
#    Decision 29), render in the Terminal, not in the R console:
#    quarto render site
#    then source the site script again for the QA of the render (STEP 18.2)
source("scripts/11_build_site.R")
source("scripts/12_build_maps.R")
```

---

## Documentation

| Document | Purpose |
|---|---|
| `docs/proposal.md` | Scope, questions, deliverables |
| `docs/project-plan.md` | Week-by-week plan at a 2–4 h/week pace |
| `docs/methodology.md` | Processing log, numbered Decisions, limitations |
| `docs/methodology-changelog-archive.md` | The change-log entries of Weeks 3–13, moved from `methodology.md` on 2026-10-25 (a record; not updated) |
| `docs/data-sources.md` | Expected inventory, citations, access steps, licences |
| `docs/data-dictionary.md` | Every field in every processed layer |
| `docs/naming-conventions.md` | File, layer, object and field naming rules |
| `docs/sensitive-data-policy.md` | Read before handling any precise occurrence data |
| `docs/references.md` | Bibliography |
