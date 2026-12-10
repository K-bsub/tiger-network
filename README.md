# India's Tiger Network

**Growth, connectivity and habitat suitability across India's tiger
reserves**

A reproducible spatial analysis in R, with a story site.

- **Story site:** <https://K-bsub.github.io/tiger-network/>
- **Final report:** [`docs/final-report.md`](docs/final-report.md)

| | |
|---|---|
| **Author** | Kiran Balasubramanian |
| **Status** | Complete (Week 22, December 2026): the analysis, the story site and the final report |
| **Focal species** | *Panthera tigris* (Bengal tiger) |
| **Study area** | India: the tiger reserves with a reserve-level census estimate (2014, 2018, 2022) |
| **Unit** | The reserve, rolled up to landscape complex and state |
| **Analysis CRS** | EPSG:7755 (WGS 84 / India NSF LCC) |
| **Tools** | R 4.5.2 with `renv`; Quarto 1.10.18; GitHub Pages |

---

## What the project does

The project has three tracks and a check. The observer bias of the
records (the "effort") is a thread through all of them.

| Stage | Track | Method | Figures and tables |
|---|---|---|---|
| 1 | Growth | The census estimates of 2014, 2018 and 2022 for each reserve; the change, rolled up to landscape complex and state | `fig_01`, `fig_02`; `tbl_01`, `tbl_02` |
| 2 | Connectivity | A 1 km resistance surface; least-cost paths between the reserves; a network graph of the reserves; the road crossings and the pinch points | `fig_03`; `tbl_03`, `tbl_03b` |
| 3 | Habitat suitability | A `maxnet` model at a 0.2° grain (about 20 km) on the obscured iNaturalist tiger records, with the iNaturalist mammal records as the background (a correction for the sampling bias); the Gi* of the effort | `fig_04`–`fig_06`; `tbl_17` |
| Check | Connectivity from the suitability | A second resistance surface from the model; circuit theory and least-cost paths on the 0.2° cells, compared with Stage 2 | `fig_07`, `fig_08`; `tbl_19_*` |

Two cautions apply to all results:

- The paths, the pinch points and the current are modeled. They are not
  observed tiger movement.
- The suitability is a relative value at a 0.2° grain. It is not a
  probability of presence, and it is not occupancy. Occupancy needs a
  detection history (repeat visits to fixed sites), and opportunistic
  records do not give one.

The results, what the project does not show and the future work are in
[`docs/final-report.md`](docs/final-report.md). The Methods page of the
site gives the Limitations.

### Sensitive data

The precise positions of the tiger records are not in this repository and
not on the site. The pinch points and the road crossings show only as
10 km cells. The rules are in `docs/sensitive-data-policy.md` and in
Decision 29 of `docs/methodology.md`.

---

## Repository structure

```
tiger-network/
├── R/                  Functions and the configuration (00_config.R)
├── scripts/            The scripts, numbered in the run order
├── data/               Not in git, except README.md and data_manifest.csv
│   ├── raw/            The downloads, not changed
│   ├── interim/        Intermediate files
│   ├── processed/      Analysis-ready layers
│   └── restricted/     Sensitive data; never committed
├── outputs/
│   ├── tables/         The committed tables (tbl_*) and their QA tables
│   └── figures/        The figures fig_01-fig_08 (PNG and GIF)
├── site/               The Quarto story site (seven pages, *.qmd)
│   ├── figures/        Copies of outputs/figures/ (scripts/11)
│   ├── tables/         The table include files (scripts/11)
│   └── widgets/        The interactive maps and the chart (scripts/12)
├── docs/               The project documents (see "Documentation")
├── media/              Image attribution records
├── .github/workflows/  publish.yml and check-site.yml
└── renv.lock           The locked R packages
```

Each dataset is public: `data/README.md` gives the steps to get it, and
`docs/data-sources.md` gives its citation and license.

---

## How to run

You need R 4.5.2, the GDAL, GEOS and PROJ libraries, and Quarto 1.10.18.

```r
# 1. Open tiger-network.Rproj. The project .Rprofile starts renv.
renv::restore()                               # the packages of renv.lock
source("scripts/00a_setup_environment.R")     # GDAL, GEOS, PROJ; packages
source("scripts/00b_audit_data.R")            # the data files on disk

# 2. Get the data. scripts/01 downloads the scripted open data;
#    data/README.md gives the steps for the other sources.
source("scripts/01_download_open_data.R")

# 3. The analysis, in this order
source("scripts/02_prepare_boundaries.R")     # reserve and corridor outlines
source("scripts/03_prepare_census.R")         # the census series
source("scripts/04_growth_metrics.R")         # growth metrics of each reserve
source("scripts/05_growth_analysis.R")        # Stage 1: fig_01, fig_02
source("scripts/06_build_covariate_stack.R")  # the 1 km covariate stack
source("scripts/07_connectivity.R")           # Stage 2
source("scripts/08_prepare_occurrences.R")    # records and effort surfaces
source("scripts/09_model_suitability.R")      # Stage 3
source("scripts/10_check_sdm_connectivity.R") # the check

# 4. The story site
source("scripts/11_build_site.R")             # STEP 18.1: the site files
source("scripts/12_build_maps.R")             # the maps and their QA
# In a terminal, not in the R console:  quarto render site
source("scripts/11_build_site.R")             # STEP 18.2: QA of the render
```

Each stage checks its outputs. The QA tables are in `outputs/tables/`, for
example `tbl_20_site_qa.csv` (the site) and `tbl_21_map_qa.csv` (the
maps). The other scripts in `scripts/` are one-time checks, kept as a
record: `00c_verify_wdpa_boundaries.R`, `check_dois.R`,
`diag_reserve_overlap.R` and `split_rerun_check.R`.

Two GitHub Actions are in `.github/workflows/`:

- `publish.yml` renders the site and deploys it to GitHub Pages at each
  push that changes `site/**`.
- `check-site.yml` (start it by hand) checks the site part on a clean
  clone: the packages of `renv.lock`, STEP 18.1 from the committed tables,
  the render and STEP 18.2.

---

## Documentation

| Document | Purpose |
|---|---|
| `docs/final-report.md` | The results of the project in one document |
| `docs/proposal.md` | The scope, the questions and the deliverables |
| `docs/project-plan.md` | The plan, week by week, with the status of each task |
| `docs/methodology.md` | The Decisions (with a status table), the Limitations and the change log from Week 18 |
| `docs/methodology-changelog-archive.md` | The change-log entries of Weeks 3–17 (a record) |
| `docs/handoff.md` | The current state, the weekly log and the known problems |
| `docs/data-sources.md` | The data sources, their citations and their licenses |
| `docs/data-dictionary.md` | The fields of the processed layers and of the tables |
| `docs/naming-conventions.md` | The rules for the names of files, layers, objects and fields |
| `docs/sensitive-data-policy.md` | The rules for precise occurrence data; read it before you use such data |
| `docs/references.md` | The bibliography |

---

## Background

This project ports to R and scales up an earlier ArcGIS project,
[tiger-conservation-india](https://github.com/K-bsub/tiger-conservation-india):
Phase 1 (the growth of 7 featured reserves) and the plan of Phase 2
(connectivity; not run). It uses the R toolchain and the sensitive-data
policy of [bay-area-wildcats](https://github.com/K-bsub/bay-area-wildcats).

---

## License

- **Code** (`R/`, `scripts/`, `.github/` and the configuration files):
  the MIT License; see [`LICENSE`](LICENSE).
- **Text, tables and figures** (`docs/`, `outputs/`, the pages and the
  generated files of `site/`, and this README): CC BY-NC 4.0; see
  [`LICENSE-CONTENT.md`](LICENSE-CONTENT.md).
- **Data:** each source keeps its own license and terms; see the
  [Data & References](https://K-bsub.github.io/tiger-network/data.html)
  page and `docs/data-sources.md`. A table or a figure that holds data of a
  source must also be used under the terms of that source.

## How to cite

Balasubramanian, K. (2026). *India's Tiger Network: growth, connectivity
and habitat suitability across India's tiger reserves*.
<https://github.com/K-bsub/tiger-network>
