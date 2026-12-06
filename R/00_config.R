# =============================================================================
# 00_config.R
# Central project configuration. Sourced by every script and function file.
# Set values here once; never hardcode a CRS, path, or year list elsewhere.
# =============================================================================

# ---- Coordinate reference system -------------------------------------------
# Analysis CRS for all of India. EPSG:7755 = WGS 84 / India NSF LCC, a national
# Lambert Conformal Conic frame appropriate for a country-wide extent. The
# tiger Phase 1 used UTM 43N (EPSG:32643), which is fine for Central India but
# distorts at the national scale (Kaziranga to the Western Ghats spans several
# UTM zones). Raw data is ingested in EPSG:4326 and reprojected on load.
CRS_ANALYSIS <- 7755L
CRS_WGS84    <- 4326L

# ---- Census years ----------------------------------------------------------
# The per-reserve growth series is the within-reserve SECR estimate for
# 2014 / 2018 / 2022 ONLY (Decision 6, docs/methodology.md). 2006 and 2010 have
# no comparable per-reserve table and are context only. Use these two constants
# for anything census/growth-related.
CENSUS_SERIES_YEARS  <- c(2014L, 2018L, 2022L)  # Decision 6
CENSUS_BASELINE_YEAR <- 2014L                    # series baseline (per-reserve
                                                 # earliest in practice; 2014 core)

# CENSUS_YEARS kept as an alias for the Decision-6 series (was the five-round
# vector c(2006,2010,2014,2018,2022) before Decision 6 - that predated the
# Week-4 finding that only 2014/2018/2022 are tabulated per reserve).
CENSUS_YEARS   <- CENSUS_SERIES_YEARS

# GBIF OCCURRENCE-DOWNLOAD year bounds (NOT the census baseline). These set the
# year window for the GBIF pull in scripts/01 (YR_MIN / YR_MAX). The occurrence /
# effort thread legitimately spans 2006-2022 (GBIF data range), independent of
# Decision 6, which governs only the census tables. Do NOT set these to the
# census series - narrowing them would silently change the occurrence pull.
BASELINE_YEAR  <- 2006L   # GBIF download lower bound (scripts/01 YR_MIN)
CURRENT_YEAR   <- 2022L   # GBIF download upper bound (scripts/01 YR_MAX)

# ---- Occurrence temporal windows (for KDE / effort comparisons) ------------
BASELINE_WINDOW <- c(2006L, 2010L)
CURRENT_WINDOW  <- c(2018L, 2022L)

# ---- Landscape complexes (roll-up units for the narrative) -----------------
# NTCA / WII tiger landscape complexes. Reserves are assigned to one of these
# in scripts/02; this vector is the controlled vocabulary for that field.
LANDSCAPE_COMPLEXES <- c(
  "shivalik_gangetic",      # Terai Arc: Corbett, Dudhwa, Valmiki, Pilibhit ...
  "central_india_eastern",  # Kanha, Pench, Bandhavgarh, Tadoba, Similipal ...
  "western_ghats",          # Bandipur, Nagarahole, Periyar, Anamalai ...
  "northeast_hills",        # Kaziranga, Manas, Namdapha ...
  "sundarbans"              # Sundarbans (distinct: mangrove, no land corridor)
)

# ---- Paths -----------------------------------------------------------------
# All paths are project-relative via here::here(). Do NOT use here() inside
# site/ .qmd files (they need page-relative paths) — this is for scripts only.
DIR_RAW        <- here::here("data", "raw")
DIR_INTERIM    <- here::here("data", "interim")
DIR_PROCESSED  <- here::here("data", "processed")
DIR_RESTRICTED <- here::here("data", "restricted")
DIR_FIGURES    <- here::here("outputs", "figures")
DIR_TABLES     <- here::here("outputs", "tables")
DIR_MODELS     <- here::here("outputs", "models")
DIR_RASTERS    <- here::here("outputs", "rasters")

# ---- Analysis parameters ---------------------------------------------------
# Grid cell size (metres) for raster covariates and the SDM prediction surface.
GRID_CELL_M <- 1000L

# Publish floor: continuous surfaces are generalised to at least this cell size
# before publication (see docs/sensitive-data-policy.md §3).
PUBLISH_FLOOR_M <- 1000L

# KDE settings: see "Stage 3: effort surfaces (Decision 22)" below.

# ---- Decision 11: gHM gap-fill relevance rule (Week 9, task 9.2) ------------
# Fixed BEFORE the check is run (pre-registration). See docs/methodology.md,
# Decision 11, for the sources and reasons. scripts/07_connectivity.R STEP 9.2
# reads these; do not repeat the values as literals in any script.
GAP_BUFFER_M      <- 10000L  # reserve approach-zone ring width, metres
                             # (MoEF 2011 ESZ default; ~1 female home-range
                             #  diameter in Indian telemetry studies)
GAP_MIN_PCT       <- 5       # a unit is "materially affected" if >= this % of
                             # its land cells are dropped ...
GAP_MIN_CELLS     <- 25L     # ... OR >= this many dropped land cells
                             # (25 km2 at 1 km; below a resident female range)
GAP_WATER_CLASS   <- 80L     # WorldCover permanent water: reported, not counted
GAP_FILL_WINDOW   <- 3L      # focal window (cells) for the gHM fill
GAP_FILL_MAX_ITER <- 5L      # max fill passes: fill reaches <= 5 km from real
                             # gHM data. The fill runs ONLY if STEP 9.2 triggers.

# Decision-11 OUTCOME switch. The pre-fill check (2026-09-26) TRIGGERED
# (27 units materially affected), so the fill applies. scripts/06 STEP 8.4b
# fills gHM when this is TRUE and records the count in tbl_10 (n_filled).
# Set by the recorded outcome in docs/methodology.md — do not change it to
# test alternatives.
GHM_GAP_FILL      <- TRUE

# ---- Connectivity: resistance surface (Decision 14, 2026-09-26) -------------
# Fixed BEFORE any resistance surface is built. See docs/methodology.md,
# Decision 14, for the sources and reasons. scripts/07_connectivity.R STEP 9.5
# reads these; do not repeat the values as literals in any script.
#
# Order of operations (Decision 14, point 5):
#   class value -> Sundarban water override -> gHM multiplier (not on the
#   Decision-16 exempt classes) -> cap -> road barrier (Decision 15, task 9.6)
#   resistance = min(RESIST_MAX, value * (1 + RESIST_GHM_K * gHM))   # land
#   resistance = value                                               # water

# ESA WorldCover 2021 class -> movement resistance (1 = easiest ... 100 = max).
WORLDCOVER_RESISTANCE <- c(
  "10"  =   1,   # Tree cover            (Week-0 start: 1)
  "20"  =   3,   # Shrubland             (3)
  "30"  =   3,   # Grassland             (5)   judgement
  "40"  =  10,   # Cropland              (7)   judgement; evidence mixed
  "50"  = 100,   # Built-up              (50)
  "60"  =  10,   # Bare / sparse veg.    (10)  judgement
  "70"  = 100,   # Snow and ice          (100)
  "80"  =  50,   # Permanent water       (100) 10 inside the Sundarban region
  "90"  =   3,   # Herbaceous wetland    (15)  judgement; absent from reserves
  "95"  =   1,   # Mangroves             (10)
  "100" =  50    # Moss and lichen       (8)   judgement; absent from reserves
)

RESIST_MAX   <- 100   # cap applied after the gHM multiplier
RESIST_GHM_K <- 4     # gHM multiplier: x1 at gHM 0 ... x5 at gHM 1 (judgement)

# Decision 16 (2026-09-26, post-result): classes EXEMPT from the gHM multiplier.
# gHM has no data over water; the Decision-11 fill imputed water cells from
# their land neighbours only to keep them in the stack. Water resistance comes
# from land cover (50; 10 in the Sundarban region), not from imputed gHM.
RESIST_GHM_EXEMPT_CLASSES <- c(80L)   # permanent water

# Sundarban water region: water cells inside the Sundarbans reserve polygon plus
# a ring of RESIST_WATER_REGION_BUFFER_M take RESIST_WATER_REGION_VALUE instead
# of the class-80 value. unit_id is the stable reserve key (naming §5); STEP 9.5
# asserts that it resolves to the named reserve.
RESIST_WATER_CLASS            <- 80L
RESIST_WATER_REGION_UNIT_IDS  <- c(57L)          # Sundarbans
RESIST_WATER_REGION_NAMES     <- c("Sundarbans") # guard: must match unit_id
RESIST_WATER_REGION_BUFFER_M  <- GAP_BUFFER_M    # 10 km (Decision 11 value)
RESIST_WATER_REGION_VALUE     <- 10

# ---- Connectivity: road barrier (Decision 15, 2026-09-26) -----------------
# Fixed BEFORE any resistance surface is built. See docs/methodology.md,
# Decision 15. scripts/07_connectivity.R STEP 9.6 reads these.
#   road cell resistance = max(Decision-14 surface, ROAD_BARRIER_VALUE)
# `_link` ramps take their parent class (e.g. trunk_link -> trunk). Tertiary is
# NOT a barrier class; its effect is left to gHM ("minor roads").
ROAD_BARRIER_CLASSES <- c("motorway", "trunk", "primary", "secondary")
ROAD_BARRIER_VALUE   <- 30     # one value for every barrier class (judgement)
ROAD_BARRIER_TOUCHES <- TRUE   # rasterise every cell a road touches, so a
                               # diagonal road leaves no corner gap for a
                               # diagonal step (Decision 15 point 4). The
                               # engine has 16 neighbours: a knight step
                               # cannot jump the road line (crossed-cells
                               # rule, Decision 17 point 3).

# ---- Connectivity: sensitivity variants (Decisions 14 + 15) ------------------
# Each variant changes ONE choice against the baseline (k = RESIST_GHM_K, road
# value = ROAD_BARRIER_VALUE), so the Week-10 comparison can trace a difference
# to that choice. Written beside the baseline as resist_tiger_<name>_7755.tif.
#   noghm  — Decision 14: no gHM multiplier (k = 0), road value 30
#   road15 — Decision 15: weaker road barrier (15), k = 4
#   road50 — Decision 15: stronger road barrier (50), k = 4
RESIST_VARIANTS <- list(
  noghm  = list(ghm_k = 0,            road_value = ROAD_BARRIER_VALUE),
  road15 = list(ghm_k = RESIST_GHM_K, road_value = 15),
  road50 = list(ghm_k = RESIST_GHM_K, road_value = 50)
)

# ---- Boundaries: state split (Decision 17, point 7 — D1a; 2026-10-01) --------
# The NTCA KML polygon matched to Nagarjunsagar-Srisailam is the undivided
# reserve: about 2,701 km2 of it lies in Telangana, where Amrabad now is.
# scripts/02 splits the parent polygon at the state boundary
# (boundary_states_7755.gpkg, field `name`) and gives each part to the
# reserve named here. unit_id is the join key (naming §5); scripts/02 asserts
# that each unit_id resolves to the named reserve and state.
BOUNDARY_STATE_SPLITS <- list(
  list(
    parent_unit_id = 1L,
    parent_name    = "Nagarjunsagar-Srisailam",
    parts = list(
      list(unit_id = 1L,  unit_name = "Nagarjunsagar-Srisailam",
           state = "Andhra Pradesh"),
      list(unit_id = 51L, unit_name = "Amrabad",
           state = "Telangana")
    )
  )
)
# match_status that scripts/02 writes on each split part. scripts/07 STEP 9.2
# reads it: a reserve layer with split parts adds "_split" to the gap-table
# label, so the Week-9 tables are not overwritten (process choice RS1,
# 2026-10-02).
BOUNDARY_SPLIT_STATUS <- "state_split"

# ---- Connectivity: least-cost paths (Decision 17, 2026-10-01) ---------------
# Fixed BEFORE any path is built. See docs/methodology.md, Decision 17, for the
# sources and reasons. scripts/07_connectivity.R (Week-10 STEPs) reads these;
# do not repeat the values as literals in any script.

# (1) Reserve pairs: every complete-case footprint cell is allocated to the
# nearest reserve polygon (straight line); two reserves are a candidate pair
# if their zones share >= 1 cell edge; a candidate is kept if the polygon gap
# is <= LCP_PAIR_MAX_GAP_KM. One pair set for every surface.
LCP_PAIR_ADJACENCY   <- "rook"  # zones share at least one cell edge
LCP_PAIR_MAX_GAP_KM  <- 315     # longest recorded straight-line tiger
                                # dispersal in India (Hussain et al. 2022)

# (2) A path that crosses a third reserve C: A-B leaves the network only if
# A-C and C-B are both pairs; otherwise it stays and C is recorded.
LCP_THROUGH_RESERVE_RULE <- "drop_if_redundant"

# (3) Graph: footprint cells are nodes; NA cells are not.
# Step cost = step length (km) x length-weighted mean resistance of the cells
# that the straight line between the two cell centres crosses:
#   orthogonal (1 km), diagonal (sqrt 2 km): the 2 end cells, 1/2 each
#   knight (sqrt 5 km): the 4 crossed cells, 1/4 each; not allowed if any NA
# Cost-distance unit: resistance-km.
LCP_NEIGHBOURS  <- 16L
LCP_KNIGHT_RULE <- "crossed_cells"  # "end_cells" is used ONLY by the
                                    # gdistance validation check (point 4c)

# (4) Validation (scripts/07 STEP 10.2b -> tbl_12_lcp_validation.csv).
# Pairs from the baseline pair set: shortest non-zero gap, gap nearest the
# median, longest gap (ties: lowest pair id). A cost difference above the
# tolerance is a hard stop; path overlap is reported, not a stop.
LCP_VALIDATE           <- TRUE
LCP_VALIDATE_PAIRS     <- c("min_nonzero_gap", "median_gap", "max_gap")
LCP_VALIDATE_TOL_REL   <- 1e-6
LCP_VALIDATE_WINDOW_KM <- 100   # gdistance window: path bounding box + this

# (5) No crop: one national graph. The fallback applies ONLY if the task-10.3
# smoke test shows the national graph does not fit in memory:
# window = pair bounding box + max(MIN_BUFFER_KM, BUFFER_FRAC x gap); a path
# that touches the window edge is re-run on a wider window.
LCP_CROP                        <- FALSE
LCP_CROP_FALLBACK_MIN_BUFFER_KM <- 100
LCP_CROP_FALLBACK_BUFFER_FRAC   <- 0.5

# (6) Start and end: edge to edge. Reserve cells = footprint cells the polygon
# touches. Travel inside the source and target reserves costs nothing; other
# reserves cost their resistance. Contiguous pairs (amended 2026-10-02: the
# two reserves share >= 1 footprint cell; every gap-0 pair is one) get cost 0
# and an empty path.
LCP_RESERVE_TOUCHES <- TRUE

# (7) Reserves with no geometry stay out of the network (G1). Guard names must
# match unit_id.
LCP_EXCLUDED_UNIT_IDS   <- c(44L, 53L)
LCP_EXCLUDED_UNIT_NAMES <- c("Dholpur-Karauli", "Pilibhit")

# (8) Network groups: labels on geography (W2, H1). They remove no pair; a
# pair across two groups is marked cross_group = TRUE. Separate from
# landscape_complex (which does not change). Every unit_id 1-58 must appear
# exactly once; scripts/07 asserts it. Pilibhit (53) and Dholpur-Karauli (44)
# are listed but have no geometry.
NETWORK_GROUPS <- list(
  northeast     = c(2L, 3L, 4L, 5L, 6L, 7L, 8L, 37L, 58L),
  # Namdapha, Pakke, Kamlang, Manas, Nameri, Kaziranga, Orang, Dampa, Buxa
  western_ghats = c(15L, 16L, 17L, 18L, 19L, 20L, 21L, 34L,
                    45L, 46L, 47L, 48L, 49L),
  # Bandipur, Bhadra, Kali, Nagarhole, BRT, Periyar, Parambikulam, Sahyadri,
  # Kalakad-Mundanthurai, Anamalai, Mudumalai, Sathyamangalam,
  # Srivilliputhur-Megamalai
  north         = c(9L, 52L, 53L, 55L, 56L),
  # Valmiki, Dudhwa, Pilibhit, Corbett, Rajaji (the Terai)
  central       = c(1L, 10L, 11L, 12L, 13L, 14L, 22L, 23L, 24L, 25L, 26L,
                    27L, 28L, 29L, 30L, 31L, 32L, 33L, 35L, 36L, 38L, 39L,
                    40L, 41L, 42L, 43L, 44L, 50L, 51L, 54L, 57L)
  # Central India and Eastern Ghats, the Rajasthan reserves (40-44), Ranipur
  # (54) and the Sundarbans (57)
)

# (9) NTCA corridor comparison (descriptive, baseline paths only):
# per path, share of length inside any corridor polygon; per corridor,
# whether >= 1 baseline path crosses it. Not a validation.
LCP_NTCA_OVERLAP <- TRUE

# ---- Connectivity: variant comparison (Decision 18, 2026-10-01) ------------
# Fixed BEFORE any variant path is run. See docs/methodology.md, Decision 18.
# scripts/07_connectivity.R STEP 10.4 reads these. Each variant is compared
# with the baseline only, on every pair that is not contiguous (Decision 17
# point 6, amended 2026-10-02).
#   route overlap = min(share of baseline length within d of the variant path,
#                       share of variant length within d of the baseline path)
#   rank          = (rank - 1) / (n - 1) of cost-distance, ties = average rank
#   material pair = route overlap < ROUTE_MATERIAL  OR  |rank change| >= RANK_MATERIAL
#   label         = "robust" if share of material pairs <= ROBUST_MAX_SHARE
#                   AND Spearman rho >= ROBUST_MIN_RHO, else "sensitive".
#   The road value is robust only if BOTH road15 and road50 are robust.
LCP_COMPARE_VARIANTS          <- names(RESIST_VARIANTS)  # noghm, road15, road50
LCP_COMPARE_ROUTE_D_KM        <- 5     # ~ one resident female home-range radius
LCP_COMPARE_ROUTE_D_DESCR_KM  <- c(1, 2, 5, 10)  # descriptive overlap columns
LCP_COMPARE_ROUTE_MATERIAL    <- 0.5   # route overlap below this = material
LCP_COMPARE_RANK_MATERIAL     <- 0.25  # |percentile-rank change| >= this
LCP_COMPARE_ROBUST_MAX_SHARE  <- 0.20  # judgement value
LCP_COMPARE_ROBUST_MIN_RHO    <- 0.9   # judgement value

# ---- Connectivity: reserve network (Decision 19, 2026-10-03) ----------------
# Fixed BEFORE any network metric is computed. See docs/methodology.md,
# Decision 19. The Week-11 STEPs of scripts/07_connectivity.R read these.
# The path costs were seen in Week 10; no rule here uses a cost value.
#   link    = every pair with in_network == TRUE on the surface (no threshold)
#   node    = a block of contiguous reserves, or one reserve
#             (56 reserves -> 47 nodes; the same on every surface)
#   edge    = the lowest-cost in-network pair between two nodes
#             (tie: lowest pair_id); weight = cost_rkm, a distance
#   betweenness_norm = raw / ((n - 1)(n - 2) / 2), n = nodes in the node's
#                      own set; NA if n < NET_NORM_MIN_SET_NODES
#   linchpin = rank in the set <= NET_LINCHPIN_TOP_N AND betweenness_norm > 0
#              (ties at the last rank are all linchpins)
#   isolated = degree 0;  pendant = degree 1
NET_LINK_RULE          <- "all_in_network"  # a1: no cost threshold
NET_EDGE_WEIGHT_FIELD  <- "cost_rkm"        # resistance-km; a distance
NET_CONTIGUOUS_RULE    <- "merge_block"     # b1: contiguous reserves = 1 node
NET_PARALLEL_RULE      <- "min_cost"        # one edge per node pair
NET_EXPECTED_RESERVES  <- 56L               # QA: stop if different
NET_EXPECTED_NODES     <- 47L               # QA: stop if different
NET_NORM_RULE          <- "own_set"         # c1
NET_NORM_MIN_SET_NODES <- 3L                # below this, betweenness_norm = NA
NET_LINCHPIN_TOP_N     <- 3L                # judgement value (k3)

# Descriptive threshold scan (a4): baseline only. It chooses no threshold and
# removes no link.
NET_THRESHOLD_SCAN      <- TRUE
NET_THRESHOLD_SCAN_SURF <- "baseline"

# Second run without the cross-group links (f2): baseline only. A linchpin of
# the main graph that is not a linchpin here gets cross_group_dependent = TRUE.
NET_NOCROSS_RERUN       <- TRUE
NET_NOCROSS_SURF        <- "baseline"

# Variant repeat (e2). Each variant is compared with the baseline only.
#   label = "robust" if the sets are the same
#           AND Spearman rho of betweenness_norm >= NET_COMPARE_ROBUST_MIN_RHO
#           AND linchpin retention >= NET_COMPARE_ROBUST_MIN_RETENTION,
#           else "sensitive".
#   The road value is robust only if BOTH road15 and road50 are robust.
#   A linchpin on all four surfaces is a stable linchpin.
NET_COMPARE_VARIANTS             <- names(RESIST_VARIANTS)  # noghm, road15, road50
NET_COMPARE_ROBUST_MIN_RHO       <- 0.9    # judgement value
NET_COMPARE_ROBUST_MIN_RETENTION <- 2 / 3  # judgement value

# ---- Connectivity: road pinch points (Decision 20, 2026-10-10) --------------
# Fixed BEFORE any road crossing is computed. See docs/methodology.md,
# Decision 20. The Week-12 STEPs of scripts/07_connectivity.R read these; do
# not repeat the values as literals in any script.
# The network results were seen in Week 11; no rule here uses a crossing
# count, a cost or a road class.
#   road cell   = a footprint cell that a barrier road touches (the cells of
#                 STEP 9.6); road_class_top = the highest class in the cell
#   cell list   = the path cells in order + the 2 middle cells of each knight
#                 step (crossed-cells rule, Decision 17 point 3)
#   crossing    = one unbroken run of road cells in the cell list of a path
#   site        = crossings joined at <= PINCH_SITE_MERGE_KM (cell centres;
#                 one link or different links)
#   on_bridge   = a bridge edge uses the site
#   shared      = >= PINCH_SHARED_MIN_EDGES edges use the site
#   pinch_point = on_bridge OR shared
#   pinch_tier  = 1 both flags; 2 on_bridge only; 3 shared only

# (1) Roads (a1): the Decision-15 barrier classes and rasterise rule. The
# class order is for road_class_top only (a description, not a rule and not a
# traffic volume). scripts/07 asserts that the order holds every barrier
# class once, and that the cell count equals n_road_cells in
# tbl_11_resistance_qa.csv.
PINCH_ROAD_CLASSES     <- ROAD_BARRIER_CLASSES
PINCH_ROAD_TOUCHES     <- ROAD_BARRIER_TOUCHES
PINCH_ROAD_CLASS_ORDER <- c("motorway", "trunk", "primary", "secondary")
                          # highest first

# (2) Paths (b1): crossings for the in-network pairs with these link roles
# (Decision 19 point 3); the pinch-point rule counts the edges only.
PINCH_PATH_LINK_ROLES <- c("edge", "parallel")
PINCH_RULE_LINK_ROLES <- c("edge")

# Links marked lit_flag = TRUE in every table (k1): no literature support, or
# a described barrier (methodology Limitations, 2026-10-04). No link is
# dropped. unit_id is the key (naming §5); the names are a guard (process
# choice L2, 2026-10-10). scripts/07 asserts that each unit_id has the stated
# name and that each entry is a pair of tbl_12_reserve_pairs.csv.
PINCH_LIT_FLAG_PAIRS <- list(
  list(unit_ids = c(8L, 37L),  names = c("Orang", "Dampa")),
  list(unit_ids = c(46L, 49L), names = c("Anamalai", "Srivilliputhur-Megamalai")),
  list(unit_ids = c(20L, 45L), names = c("Periyar", "Kalakad-Mundanthurai")),
  list(unit_ids = c(41L, 56L), names = c("Sariska", "Rajaji"))
)

# (3) One crossing (c1, r1). The functions build one rule set only; a
# different value needs a new Decision and new code.
PINCH_CROSSING_RULE     <- "cell_run"        # not a line-on-line intersection
PINCH_RESERVE_CELL_RULE <- "count_and_flag"  # reserve cells count; the
                                             # reserves are listed

# (4) Site (m1). 5 km = the Decision-18 route distance (judgement value).
PINCH_SITE_MERGE_KM <- 5

# (5) Pinch point (d1).
PINCH_RULE             <- "bridge_or_shared"
PINCH_SHARED_MIN_EDGES <- 2L                 # judgement value

# (6) Variant repeat (e2). Each variant is compared with the baseline only.
#   near          = two sites with cell centres <= PINCH_COMPARE_D_KM apart
#   site_overlap  = min(share of baseline pinch points with a variant pinch
#                       point near them, share of variant pinch points with a
#                       baseline pinch point near them)
#   label         = "robust" if site_overlap >= the minimum, else "sensitive";
#                   a surface with no pinch point is "sensitive".
#   The road value is robust only if BOTH road15 and road50 are robust.
PINCH_COMPARE_VARIANTS           <- names(RESIST_VARIANTS)  # noghm, road15, road50
PINCH_COMPARE_D_KM               <- 5       # = PINCH_SITE_MERGE_KM by Decision 20
PINCH_COMPARE_D_DESCR_KM         <- c(5, 10)  # descriptive overlap columns
PINCH_COMPARE_ROBUST_MIN_OVERLAP <- 2 / 3   # judgement value (the Decision-19
                                            # retention limit)

# (7) Publication (p1): a crossing or a site is given as a cell of this grid
# (the analysis grid aggregated from its top-left corner), with state and
# district, in every committed table, figure, caption and popup
# (docs/sensitive-data-policy.md §3). It must be a whole multiple of
# GRID_CELL_M. The 1 km cells go only into a gitignored layer.
PINCH_PUBLISH_GRID_M <- 10000L               # judgement value
PINCH_FIG_NUMBER     <- 3L                   # fig_03_<slug>.png (author choice)

# (7, figure g1) The file name, the size, and the place of the linchpin list.
# PINCH_FIG_KEY_POS: the top-left corner of the list, as a share of the extent
# of the state layer (x from the west side, y from the south side). The
# values put the list in the Bay of Bengal, between the mainland and the
# islands.
PINCH_FIG_SLUG       <- "reserve_network"    # fig_03_reserve_network.png
PINCH_FIG_SIZE_IN    <- c(width = 11, height = 10.6)   # inches
PINCH_FIG_DPI        <- 200L                 # as fig_01 and fig_02
PINCH_FIG_KEY_POS    <- c(x = 0.60, y = 0.36)

# ---- Stage 3: occurrence cleaning (Decision 21, 2026-10-11) -----------------
# Fixed BEFORE any record is cleaned and before any cleaned count is made. See
# docs/methodology.md, Decision 21, for the sources, the reasons and what was
# seen. The Stage-3 script (scripts/08) reads these; do not repeat the values
# as literals in any script.
#   source  = the two GBIF SIMPLE_CSV files of Week 2, read again (the interim
#             layers do not hold the rule fields); the interim layers are the
#             guard for the entry state
#   steps   = OCC_STEP_ORDER, one order for the tiger records and for the
#             background; a record is counted at the first step that removes it
#   sets    = uncert_set "1km" (<= OCC_UNCERT_MAIN_M) and "5km" (above it and
#             <= OCC_UNCERT_WIDE_M); the 1 km set is the main set, the 5 km
#             set (both values) is for one sensitivity run
#   cell    = one presence per 1 km complete-case cell; no distance thinning

# (2) Rule steps, in order. Each name is a row of the attrition table.
OCC_STEP_ORDER <- c("status", "basis", "year", "coord_flags", "uncert_na",
                    "uncert", "centroid", "zoo", "footprint")

# Steps 1-2 (c2): a record stays only with these values. A missing value is
# removed. Amendment 1 (2026-10-11, after the names stage of STEP 13.1 and
# before any count): c2 replaces c1, which kept only the first two record
# types. OBSERVATION and OCCURRENCE are not in the two files.
OCC_STATUS_KEEP <- c("PRESENT")
OCC_BASIS_KEEP  <- c("HUMAN_OBSERVATION", "MACHINE_OBSERVATION",
                     "OBSERVATION", "OCCURRENCE", "MATERIAL_SAMPLE")

# Step 3 (b1): the year window is the window of the background download. A
# record with no year is removed.
OCC_YEAR_MIN <- BASELINE_YEAR   # 2006
OCC_YEAR_MAX <- CURRENT_YEAR    # 2022

# Step 4: GBIF `issue` flags. A record with a flag of OCC_ISSUE_REMOVE is
# removed (the coordinate is wrong, or GBIF changed it on an assumption). The
# flags of OCC_ISSUE_REPORT are counted and remove no record. Judgement lists.
OCC_ISSUE_REMOVE <- c(
  "ZERO_COORDINATE", "COORDINATE_OUT_OF_RANGE", "COORDINATE_INVALID",
  "COUNTRY_COORDINATE_MISMATCH", "PRESUMED_SWAPPED_COORDINATE",
  "PRESUMED_NEGATED_LATITUDE", "PRESUMED_NEGATED_LONGITUDE",
  "COORDINATE_REPROJECTION_FAILED", "COORDINATE_REPROJECTION_SUSPICIOUS",
  "COORDINATE_UNCERTAINTY_METERS_INVALID"
)
OCC_ISSUE_REPORT <- c(
  "GEODETIC_DATUM_ASSUMED_WGS84", "GEODETIC_DATUM_INVALID",
  "COORDINATE_ROUNDED", "COORDINATE_REPROJECTED",
  "COORDINATE_PRECISION_INVALID"
)

# Steps 5-6 (n1, a3): coordinateUncertaintyInMeters.
OCC_UNCERT_NA_RULE <- "remove"       # no value, or a value <= 0: removed
OCC_UNCERT_MAIN_M  <- GRID_CELL_M    # 1,000 m: the main set ("1km")
OCC_UNCERT_WIDE_M  <- as.integer(LCP_COMPARE_ROUTE_D_KM * 1000)
                                     # 5,000 m: the Decision-18 distance
                                     # (judgement value); the second set

# (4) Obscured set (o2): a record that step 6 removes, from the iNaturalist
# dataset, with an uncertainty of at least OCC_OBSCURED_MIN_UNCERT_M. It gets
# the 0.2 degree cell of its public coordinates. It is never a 1 km presence.
OCC_INAT_DATASET_KEY      <- "50c9509d-22c7-4a22-a47d-8c48425ef4a7"
                             # "iNaturalist Research-grade Observations"
                             # (GBIF registry, read 2026-10-11)
OCC_OBSCURED_MIN_UNCERT_M <- 25000L  # judgement value: below the smallest
                                     # diagonal of a 0.2 degree cell in India
                                     # (about 28.4 km at 37 N)
OCC_OBSCURED_CELL_DEG     <- 0.2     # the iNaturalist obscuring grid

# Step 7 (z2): geometric centroid of India, of each state and of each
# district; a record within the distance is removed.
OCC_CENTROID_LEVELS <- c("india", "state", "district")
OCC_CENTROID_DIST_M <- GRID_CELL_M   # judgement value

# Step 8 (z2): OpenStreetMap zoo features (points and areas) from the cached
# Geofabrik India file; a record within the distance is removed.
OCC_ZOO_OSM_KEY   <- "tourism"
OCC_ZOO_OSM_VALUE <- "zoo"
OCC_ZOO_DIST_M    <- GRID_CELL_M     # judgement value

# (5) Presence cells (e1). The functions build one rule only; a different
# value needs a new Decision and new code.
OCC_THIN_RULE <- "one_per_cell"

# (7) Background (g3): the same steps and values. ds_match = the dataset of
# the record holds at least this number of records of the tiger 1 km set.
OCC_BG_SAME_RULE       <- TRUE
OCC_BG_MATCH_MIN_TIGER <- 1L         # judgement value

# (8) Minimum number of tiger presence cells in the 1 km set (h2, k2):
#   below OCC_MIN_CELLS_MODEL          no 1 km suitability model; Week 14
#                                      starts with a Decision (no model, or a
#                                      model at a coarser grain)
#   OCC_MIN_CELLS_MODEL to FULL - 1    a reduced model: feature classes at
#                                      most OCC_REDUCED_MAX_CLASSES
#   OCC_MIN_CELLS_FULL or more         the planned model
# The outcome is stated in task 13.3 and does not change after that.
OCC_MIN_CELLS_MODEL     <- 25L   # van Proosdij et al. 2016 (judgement value)
OCC_MIN_CELLS_FULL      <- 80L   # the maxnet default adds product features
                                 # from 80 presences (judgement value)
OCC_REDUCED_MAX_CLASSES <- "lq"  # linear + quadratic (judgement value)

# Decision-21 point-8 OUTCOME (process choice r1, 2026-10-17). The STEP-13.2
# run of 2026-10-17 gave n_cells_1km = 17 -> "no_1km_model". scripts/08 stops
# if a run gives another outcome. Set by the recorded outcome in
# docs/methodology.md (Decision 21, "Outcome of point 8") — do not change it
# to test alternatives. Values: "no_1km_model", "reduced_model",
# "planned_model".
OCC_POINT8_OUTCOME <- "no_1km_model"

# Amendment 2 (2026-10-11, after the raw counts; process choice w1): the
# dataset check. For each dataset with a record in the 1 km or the 5 km set,
# the GBIF registry text (title, description, purpose, additional
# information, sampling description) is searched for these word parts (case
# is ignored). A hit stops the script before the clean layers are written,
# unless the dataset key is in OCC_DATASET_CLEARED. Judgement list.
OCC_DATASET_FLAG_WORDS <- c("degrad", "generali", "obscur", "fuzz", "withh",
                            "blur", "randomi", "coarse", "rounded",
                            "sensitiv", "approximat", "not precise")
# Datasets that the author read and cleared: names = datasetKey, value = the
# date, the decision and the reason (text). A dataset is added only by the
# author, after the script stops on it.
OCC_DATASET_CLEARED <- list(
  # Mammal occurrence in rainforest fragments of the Valparai Plateau and
  # Anamalai Tiger Reserve, Western Ghats, India (2005-06)
  "3732112e-848c-4fcc-b62d-e5acb9d12099" = paste(
    "2026-10-17: keep (k1). The word 'approximat' is in the method sentence:",
    "the position is the midpoint of a line transect, or comes from the name",
    "of a place, and each record has a coordinate uncertainty in metres.",
    "Step 6 uses that value. Cleared after the sets and the point-8 outcome",
    "of the first STEP-13.2 run were seen."),
  # The five background datasets below (choice e1, 2026-10-17) stopped the
  # first STEP-13.3 run. They were cleared after the background sets and the
  # taxa of that run were seen.
  # Mammal occurrence records from bird surveys and leopard study in the
  # Anamalai Hills, Western Ghats, India (1999-2020)
  "b045f965-8a06-4b9c-a1b1-a9b5a1628b52" = paste(
    "2026-10-17: keep (e1). 'degrad' is about degraded forest fragments (the",
    "habitat); 'approximat' is about the number of point counts, and about",
    "positions from a place name, which have a coordinate uncertainty in",
    "metres. The position is the start point of a line transect."),
  # Mammal occurrence along line transects for hornbill survey in the
  # Western Ghats, India (2005-06)
  "7528e073-dea9-4172-a1cb-27c684f2a4b5" = paste(
    "2026-10-17: keep (e1). The position is the approximate start point or",
    "midpoint of a line transect from GPS records; the coordinate",
    "uncertainty is based on the transect length and the position error."),
  # Fruiting trees and their bird and mammalian visitors and seed predators
  # in the Anamalai Hills, India
  "cf973c89-6819-4fc5-be56-c23f0119ff69" = paste(
    "2026-10-17: keep (e1). 'approximat' is about the annual rainfall. The",
    "entry has no sentence about the positions."),
  # India Roadkill Monitoring Project
  "f334ae5e-0991-44bb-b64b-d602f4c8c289" = paste(
    "2026-10-17: keep (e1). 'sensitiv' is about ecologically sensitive",
    "landscapes. Note: the publisher changed an uncertainty of 0 m to 30 m",
    "or 100 m, so such a record passes steps 5 and 6 with a value that the",
    "publisher assigned."),
  # Mammal occurrence along bird survey transects in the Dampa Tiger Reserve
  # landscape, Mizoram, northeast India (2014)
  "f896ef0c-7fad-44eb-bf56-b5dbe821fb5c" = paste(
    "2026-10-17: keep (e1). The position is the approximate midpoint of a",
    "line transect, with a coordinate uncertainty in metres (the sentence of",
    "the k1 dataset).")
)

# (9) Model sets for Week 14. Each sensitivity set changes ONE choice against
# `main`. `uncert` = the uncert_set values of the tiger cells and of the
# background; `bg_matched` = only the background records with ds_match TRUE.
OCC_MODEL_SETS <- list(
  main      = list(uncert = c("1km"),        bg_matched = FALSE),
  uncert5km = list(uncert = c("1km", "5km"), bg_matched = FALSE),
  matched   = list(uncert = c("1km"),        bg_matched = TRUE)
)

# ---- Stage 3: effort surfaces (Decision 22, 2026-10-17) ---------------------
# Fixed BEFORE any density surface is built and before any count by time
# window is made. See docs/methodology.md, Decision 22, for the sources, the
# reasons and what was seen. Fork codes: a2, p1, u2, b2, c2, d3, e2, f2, g1.
# scripts/08 STEP 13.4 (task 13.6) reads these; do not repeat the values as
# literals in any script.
#   surfaces = effort (clean Mammalia background), tiger (clean tiger
#              records), settlement (OSM city + town); all years 2006-2022
#   unit     = a complete-case 1 km cell with one or more inputs counts 1
#   value    = units per km2 after the edge correction; NA outside the
#              complete-case cells of cov_stack_1km_7755.tif
#   the tiger surface is never published or committed (g1)

# (1)-(2) Surfaces and records (a2, p1). The uncert_set values of the clean
# tiger and background layers that go into a surface (the 5 km sets). The
# matched background (ds_match) is not used. The obscured set is in no
# surface.
KDE_SURFACES     <- c("effort", "tiger", "settlement")
KDE_UNCERT_SETS  <- c("1km", "5km")

# (3) Unit (u2): "cell" = one count per complete-case 1 km cell with one or
# more records (or settlement points); the number in a cell is not a weight.
KDE_UNIT <- "cell"

# (4) Settlement classes (b2): OSM `place` values that are used. Villages are
# not used (OSM holds about 30 % of the Census-2011 villages).
KDE_SETTLEMENT_CLASSES <- c("city", "town")

# (5) Kernel and radius (c2). KDE_RADIUS_M is the SUPPORT radius: the quartic
# kernel K(d) = (1 - (d / R)^2)^2 is 0 at d >= R. On the grid, the weight of
# a cell is K at the distance between cell centres; the weights are scaled to
# a sum of 1 over the full disc. A tool that takes a standard deviation
# (spatstat `sigma`) must get KDE_SIGMA_M = R / sqrt(8), not R (checked in
# spatstat.explore 3.2.5: quartic, sigma 1 -> support radius 2.83).
KDE_KERNEL     <- "quartic"
KDE_RADIUS_M   <- 20000L                    # Phase-1 value (judgement)
KDE_SIGMA_M    <- KDE_RADIUS_M / sqrt(8)    # 7,071 m; derived, do not edit
KDE_RADII_QA_M <- c(10000L, 30000L)         # QA comparison only (c2); not an
                                            # input to any later step

# (6) Time windows (d3). The surfaces of point 1 use all years. The counts by
# window cover each clean set. Effort window surfaces (KDE_RADIUS_M only) for
# KDE_WINDOW_SURFACES, each built only if the window has KDE_WINDOW_MIN_UNITS
# units or more; otherwise the count only.
KDE_WINDOWS <- list(
  baseline = BASELINE_WINDOW,                                   # 2006-2010
  middle   = c(BASELINE_WINDOW[2] + 1L, CURRENT_WINDOW[1] - 1L), # 2011-2017
  current  = CURRENT_WINDOW                                     # 2018-2022
)
KDE_WINDOW_SURFACES  <- c("baseline", "current")   # effort surface only
KDE_WINDOW_MIN_UNITS <- 100L                       # judgement value

# (7) Edge rule (e2): "uniform" = the value of a cell is divided by the kernel
# mass of its disc that falls on window cells (the complete-case cells).
# Cells with a mass below KDE_EDGE_FLAG_MASS keep their value and are counted.
KDE_EDGE           <- "uniform"
KDE_EDGE_FLAG_MASS <- 0.5                          # judgement value

# (8) Gi* (f2): not built in Week 13; the Week-14 model Decision decides it.
# (2026-10-25: Decision 23 f2 decides it — see SDM_GISTAR_* below.)

# (9) Publication (g1). The tiger surface and its QA surfaces stay under
# data/ (gitignored). The published tiger product is the count by reserve
# (task 13.8); a count below KDE_SMALL_N is not published.
KDE_PUBLISH_TIGER <- FALSE
KDE_SMALL_N       <- 3L                            # warn_small_n() default

# ---- Stage 3: model at a coarser grain (Decision 23, 2026-10-25) ------------
# Fixed BEFORE any count of presence or background cells at a coarser grain
# and before any model. See docs/methodology.md, Decision 23, for the sources,
# the reasons and what was seen. Fork codes: a2, b3, v1, c1, r2, s1, m1, e1,
# f2. The Week-14 script (scripts/09, named in task 14.2) reads these; do not
# repeat the values as literals in any script.
#   model      = a maxnet model at a coarser grain (a2); there is no 1 km
#                model (OCC_POINT8_OUTCOME)
#   grain      = the cells of the iNaturalist obscuring grid: 0.2 x 0.2
#                degrees, edges at multiples of 0.2 degrees, in EPSG:4326
#                (b3); not an aggregate of the 1 km template
#   presences  = the obscured set (Decision 21 point 4); one per model cell
#   background = the clean iNaturalist Mammalia records (r2, s1): the
#                obscured background and the iNaturalist records of the 5 km
#                background; one per model cell
#   minimum    = the limits of Decision 21 point 8 for the presence cells
#                (c1), and SDM_BG_MIN_RATIO x the presence cells for the
#                background (m1); below either limit there is no model, and
#                Stage 3 gives the effort result

# (1)-(2) Model, input set and grain (a2, b3). The cell of a record is its
# EPSG:4326 coordinates rounded down to a multiple of SDM_GRAIN_DEG (the rule
# of Decision 21 point 4). The value 0.2 comes from the iNaturalist code
# (uncertainty_cell_center_latlon); it is not a judgement value.
SDM_MODEL        <- "coarse_grain"
SDM_PRESENCE_SET <- "obscured"
SDM_GRAIN_DEG    <- OCC_OBSCURED_CELL_DEG   # 0.2
SDM_GRAIN_CRS    <- CRS_WGS84               # the cells are in longitude and
                                            # latitude

# (3) Model cells (v1). A 0.2 degree cell is a model cell if the complete-case
# 1 km cells of cov_stack_1km_7755.tif that have their centre inside the cell
# polygon cover this share of the polygon area or more (both areas in
# EPSG:7755 units). Only a model cell can be a presence, background or
# prediction cell.
SDM_CELL_MIN_COVER <- 0.5                   # judgement value

# (4) Minimum number of presence cells (c1): the limits of Decision 21 point
# 8, applied to the presence cells after point 3. No new value.
#   below SDM_MIN_CELLS                no model; Stage 3 gives the effort
#                                      result; no other grain is tried
#   SDM_MIN_CELLS to FULL - 1          a reduced model: feature classes at
#                                      most SDM_REDUCED_MAX_CLASSES
#   SDM_MIN_CELLS_FULL or more         the planned model (Decision 24)
SDM_MIN_CELLS           <- OCC_MIN_CELLS_MODEL      # 25
SDM_MIN_CELLS_FULL      <- OCC_MIN_CELLS_FULL       # 80
SDM_REDUCED_MAX_CLASSES <- OCC_REDUCED_MAX_CLASSES  # "lq"

# (5) Background (r2, s1). Only records of the iNaturalist dataset; all
# Mammalia except the tiger (Decision 5). The target group does not change,
# so the Decision-22 effort surfaces are not built again. Two parts:
#   obscured = the background records that pass steps 1-5 of Decision 21 and
#              the obscured rule of its point 4 (counted in Week 13, not
#              kept on disk: a new output, task 14.2)
#   uncert   = the records of the clean background with these uncert_set
#              values (the 5 km background), each in the cell of its own
#              coordinates
SDM_BG_DATASET_KEY <- OCC_INAT_DATASET_KEY
SDM_BG_OBSCURED    <- TRUE
SDM_BG_UNCERT_SETS <- c("1km", "5km")
SDM_BG_SCOPE       <- "Mammalia"            # s1: no taxon is removed

# (6) Minimum size of the background (m1): the background cells (after point
# 3, before maxnet adds a presence cell to the background) must be at least
# SDM_BG_MIN_RATIO x the presence cells. Below it: no model, as in point 4.
SDM_BG_MIN_RATIO <- 10L                     # judgement value

# Outcome of points 4 and 6 (point 4 is tested first). Task 14.4 states the
# outcome and locks it in this file, as OCC_POINT8_OUTCOME. It does not
# change after that.
SDM_OUTCOME_VALUES <- c("no_model_presence", "no_model_background",
                        "reduced_model", "planned_model")

# The outcome lock (process choice l1 of task 14.2, 2026-10-25). NA until the
# count of task 14.4 (scripts/09 STEP 14.1). While it is NA, scripts/09 stops
# at the end of STEP 14.1. After it is set, scripts/09 stops if a run gives
# another outcome, and the fit STEPs run only with "reduced_model" or
# "planned_model". Set it only to the outcome recorded in docs/methodology.md
# (Decision 23, "Outcome of points 4 and 6"); do not change it to test
# alternatives.
# 2026-10-25 (task 14.4): the STEP-14.1 run gave 104 presence cells and
# 1,486 background cells on model cells (minimum 1,040) -> "planned_model".
SDM_GRAIN_OUTCOME <- "planned_model"

# (7) The Facebook dataset (e1). With b3 this dataset gives no record to the
# model. The QA counts its records in the presence set and in the background;
# each count must be 0. "Bengal Tiger (Panthera tigris) Sighting based on
# Photographs from Facebook in India".
SDM_CHECK_ABSENT_DATASETS <- c("ff8a7785-27c8-4162-907e-658e28a09ba1")

# (8) Gi* and the ratio (f2). A Gi* of the effort and a Gi* of the tiger
# records (the Phase-1 form) are built. Their settings are a numbered
# Decision in Week 15 or 16, before any Gi* is computed. The tiger Gi* is
# never published and never committed. No ratio of the tiger and effort
# surfaces (if task 14.4 gives no model, the Gi* Decision decides the ratio).
# (2026-11-07: Decision 26 fixes the Gi* settings: the GISTAR_* block below.
# x1: no Phase-1 form and no comparison with Phase 1.)
SDM_GISTAR_SETS          <- c("effort", "tiger")
SDM_GISTAR_PUBLISH_TIGER <- FALSE
SDM_RATIO                <- FALSE

# ---- Stage 3: model settings (Decision 24, 2026-10-25) ----------------------
# Fixed after the count of task 14.4 and BEFORE any covariate summary at 0.2
# degrees, any correlation, any model and any prediction. See
# docs/methodology.md, Decision 24, for the sources, the reasons and what was
# seen. Fork codes: c1, z1, k1, f3, b1 (b2 as a sensitivity run), a1, v1,
# g2, r3, s3, m1. scripts/09 STEP 14.2 (task 14.5) and STEP 14.3 (task 14.6)
# read these; the gate and the reserve check are applied in Week 15. Do not
# repeat the values as literals in any script.

# (1) Covariates (c1): the nine candidates. Each is a summary over the
# complete-case 1 km cells of a model cell (sdm_cellid_1km_7755.tif):
#   ghm_mean, elev_mean, slope_mean, tri_mean  the mean of the band (point 2
#                                              for the three terrain bands)
#   droad_km_mean                              the mean of dist_road_m / 1000
#   lc_*                                       the share of the cells of the
#                                              land-cover classes below
SDM_COVARIATES <- c("ghm_mean", "elev_mean", "slope_mean", "tri_mean",
                    "droad_km_mean", "lc_forest", "lc_open", "lc_crop",
                    "lc_built")
SDM_LC_GROUPS <- list(
  lc_forest = c(10L, 95L),        # tree cover, mangroves
  lc_open   = c(20L, 30L, 90L),   # shrubland, grassland, herbaceous wetland
  lc_crop   = c(40L),             # cropland
  lc_built  = c(50L)              # built-up
)                                 # 60, 70, 80, 100: the rest (no covariate)

# (2) Water and negative elevation (z1): the terrain means do not use the
# cells of this class; on the cells that they use, an elevation below
# SDM_ELEV_MIN_M becomes SDM_ELEV_MIN_M. A model cell with water cells only
# gets the means of its water cells, with the same elevation floor.
SDM_TERRAIN_BANDS <- c("elev", "slope", "tri")
SDM_WATER_CLASS   <- 80L          # WorldCover: permanent water bodies
SDM_ELEV_MIN_M    <- 0            # judgement value (lowest land about -2 m)

# (3) Collinearity (k1): Pearson r on all model cells; the candidates in this
# order; a candidate is kept if its |r| with each kept candidate is
# SDM_COR_MAX or less.
SDM_COR_MAX      <- 0.7           # Dormann et al. 2013 (judgement value)
SDM_COV_PRIORITY <- c("ghm_mean", "lc_forest", "elev_mean", "slope_mean",
                      "tri_mean", "lc_crop", "lc_open", "droad_km_mean",
                      "lc_built")

# (4) Feature classes and regularisation (f3): the grid, the AICc rule
# (Warren & Seifert 2011; raw output scaled to a sum of 1 over the model
# cells; K = non-zero coefficients; no AICc if K >= n - 1), and the choice:
# within SDM_AICC_DELTA of the lowest AICc, the fewest coefficients, then the
# lower AICc.
SDM_FC_GRID      <- c("lq", "lqh", "lqph")
SDM_REGMULT_GRID <- c(1, 2, 3, 4)
SDM_AICC_DELTA   <- 2             # judgement value

# (5)-(6) Bias input (b1) and the background (a1).
SDM_BIAS_MAIN   <- "none"         # b1: the target-group background only
SDM_ADD_SAMPLES <- TRUE           # a1: maxnet addsamplestobackground

# (7) Evaluation (v1): 2 x 2 degree blocks (edges at multiples of 2 degrees),
# 5 folds by the serpentine order of Decision 24 point 7; cloglog output with
# clamping; the continuous Boyce index (window 1/10 of the prediction range,
# 100 points), the test AUC, OR10, AUCdiff.
SDM_CV_BLOCK_DEG <- 2             # judgement value
SDM_CV_K         <- 5L            # judgement value
SDM_EVAL_TYPE    <- "cloglog"
SDM_BOYCE_WINDOW <- 0.1           # Hirzel et al. 2006
SDM_BOYCE_RES    <- 100L
SDM_OR_QUANTILE  <- 0.10          # OR10

# (8) The gate (g2), applied in Week 15: a mean test Boyce index of
# SDM_BOYCE_GATE or below -> not published as a suitability map.
SDM_BOYCE_GATE <- 0

# (9) The reserve check (r3), run in Week 15: r1 the Spearman rho of the
# reserve value and density_2022 ("agrees" if rho > 0 and p < SDM_RESERVE_P);
# r2 the reserves with no presence cell (counts and a share only; no reserve
# name with a presence state).
# (2026-10-31: Decision 25 point 8 reads which 1 km cells are used —
# SDM_RESERVE_CELL_RULE and SDM_RESERVE_NONMODEL below.)
SDM_RESERVE_CHECK <- c("census_density", "no_presence_reserves")
SDM_RESERVE_P     <- 0.05         # judgement value

# (10) Sensitivity runs (s3) and the comparison rule ("robust" if rho >=
# SDM_SENS_RHO_MIN and the overlap of the top SDM_SENS_TOP_SHARE cells >=
# SDM_SENS_OVERLAP_MIN; otherwise "sensitive").
SDM_SENS_RUNS        <- c("bias_settlement", "window_2018_2022")
SDM_SENS_BIAS_FIX    <- "median"  # the bias covariate at prediction
SDM_SENS_WINDOW      <- CURRENT_WINDOW               # 2018-2022
SDM_SENS_RHO_MIN     <- 0.9       # the value of Decisions 18 to 20
SDM_SENS_TOP_SHARE   <- 0.2       # judgement value
SDM_SENS_OVERLAP_MIN <- 2 / 3     # the value of Decisions 18 to 20

# (11) Model file (m1): save_model(..., species = SDM_MODEL_NAME[["species"]],
# model = SDM_MODEL_NAME[["model"]], dir = SDM_MODEL_DIR) ->
# data/processed/tiger_sdm_maxnet_cell02_<date>.rds (gitignored).
SDM_MODEL_DIR  <- DIR_PROCESSED
SDM_MODEL_NAME <- c(species = "tiger", model = "sdm_maxnet_cell02")

# ---- Stage 3: QA of the model (task 14.6, 2026-10-25) -----------------------
# scripts/09 STEP 14.3 computes the main numbers again by a second path
# (process choice c1). Two values agree if |a - b| <= SDM_QA_REL_TOL x
# max(1, |b|). A point agrees with its 0.2 degree cell if it is in the cell
# widened by SDM_QA_DEG_TOL degrees on each side (the round trip of the
# projection EPSG:7755 -> EPSG:4326). Check tolerances, not analysis values.
SDM_QA_REL_TOL <- 1e-9
SDM_QA_DEG_TOL <- 1e-7

# ---- Stage 3: prediction and publication (Decision 25, 2026-10-31) ----------
# Fixed BEFORE any prediction is written to a file or seen. See
# docs/methodology.md, Decision 25, for the sources, the reasons and what was
# seen. Fork codes: a1, b2, c1 (n5), d1, e1, f3 (two figures), t1, h1;
# point 9 (task 15.2): y1, z1. scripts/09 (Week 15) and the Week-16 figure code read these; do not repeat
# the values as literals in any script.
#   cells  = the 6,969 model cells only (Decision 23 point 3)
#   value  = cloglog with clamping, from the model file named below
#   flag   = out of range: one or more covariates below varmin or above
#            varmax of the model object (a value at a limit is inside)
#   class  = K - floor(K x (r - 1) / n); r = the rank of the value (1 = the
#            highest; a tie to the lower cell id); n = the model cells
#   output = two static figures, a reserve table and tables of statistics;
#            no layer before the Week-18 rule (pending "Published layers")

# (1) Model file, output type and clamping (a1). The file of the record, not
# a model that a run fits again (each run of scripts/09 writes one more dated
# file: process choice w1 of task 14.5). The file is in SDM_MODEL_DIR.
SDM_PRED_MODEL_FILE <- "tiger_sdm_maxnet_cell02_20261025.rds"
SDM_PRED_TYPE       <- SDM_EVAL_TYPE      # "cloglog"
SDM_PRED_CLAMP      <- TRUE               # the predict.maxnet() default

# (2) Cells outside the training range (b2). Each model cell gets the flag;
# the counts are reported (all cells; for each covariate, below varmin and
# above varmax). No limit on the counts. The reserve check uses the clamped
# values of all cells.
SDM_PRED_FLAG_RANGE <- TRUE

# (3) Classes (c1, n5): equal-count classes by rank. Class K holds the
# highest values; with n = 6,969: 1,394 cells in each of classes 5 to 2,
# 1,393 in class 1. Class K = the top-SDM_SENS_TOP_SHARE set of
# sdm_compare(). The legend gives the classes by rank and no value.
SDM_PUB_N_CLASSES  <- 5L                  # judgement value (range 3 to 7)
SDM_PUB_CLASS_RULE <- "rank_equal_count"  # the one rule that the code builds

# (4) Published form (d1). No layer in Week 15: the prediction layer (cell
# id, value, class, flag; no presence or background field) stays under
# data/processed/ (gitignored). Tier T1 (sensitive-data policy section 2).
SDM_PUB_LAYER <- FALSE

# (5) Caption (e1): the nine items of Decision 25 point 5; drafted in Week
# 16 and marked as a draft. No setting.

# (6) Figures (f3: two figures), at national scale, with the reserve
# outlines and the state boundaries; no presence or background mark. The
# slugs are set in Week 16 (a slug does not hold "tiger").
SDM_PUB_FIG_CLASS   <- 4L                 # fig_04_<slug>.png: the classes
SDM_PUB_FIG_VALUE   <- 5L                 # fig_05_<slug>.png: the value
SDM_PUB_VALUE_LABEL <- paste("model output (cloglog), relative;",
                             "not a probability of presence")
SDM_PUB_HATCH       <- TRUE               # the flag of (2), on both figures

# (7) Reserve table (t1): one row for each reserve of
# boundary_reserves_all_7755.gpkg (58 rows; key unit_id): unit_id,
# unit_name, state, the reserve value and its rank, density_2022, the 1 km
# cells used, the 1 km cells with no value. No presence column. Number,
# slug, column names, rounding and the tie rule of the rank: task 15.2.
# (2026-10-31, task 15.2: tbl_17_reserve_suitability.csv (n1); the columns
# of k1 with landscape_complex; full precision; SDM_PUB_RANK_TIES below.)
SDM_PUB_RESERVE_TABLE <- TRUE

# (8) Cells of the reserve check (h1; a reading of Decision 24 point 9). A
# complete-case 1 km cell is inside a polygon if its centre is inside it or
# on its edge. A 1 km cell whose 0.2 degree cell is not a model cell has no
# value: it is left out of the mean and counted for each reserve. A reserve
# with no cell that has a value gets no value and is not in r1 or r2.
SDM_RESERVE_CELL_RULE <- "centre"
SDM_RESERVE_NONMODEL  <- "exclude_and_count"

# (9) The presence state of a reserve in the published outputs (y1, z1;
# added 2026-10-31 in task 15.2, before any result).
#   r2  (y1): over the reserves with a value, the 2 x 2 count (value above the
#             median of the model cells or not x with or without a presence
#             cell). r2 is published only if each of the four counts is
#             SDM_PUB_R2_MIN_N or more; 0 is also below the limit. Otherwise
#             the table, the console and the docs say "r2 not published" and
#             give no count.
#   z1      : the reserves with a polygon whose 1 km cells with a value are
#             all outside the training range, or that have no 1 km cell
#             with a value. The QA count must be 0; otherwise the script
#             stops and the author decides. No setting.
SDM_PUB_R2_MIN_N <- KDE_SMALL_N           # 3, the value of Decision 22 point 9

# Process choices of task 15.2 (2026-10-31) that set a value:
#   k1  the rank of the reserve value in the reserve table: a tie gets the
#       lowest rank number (base::rank(-x, ties.method = SDM_PUB_RANK_TIES))
#   p1  the p-value of r1: stats::cor.test(method = "spearman", exact =
#       SDM_RESERVE_P_EXACT) in each case, with or without ties
SDM_PUB_RANK_TIES   <- "min"
SDM_RESERVE_P_EXACT <- FALSE

# ---- Stage 3: Gi* (Decision 26, 2026-11-07) ----------------------------------
# Fixed BEFORE any Gi* is computed and before any neighbour list is made. See
# docs/methodology.md, Decision 26, for the sources, the reasons and what was
# seen. Fork codes: x1, a3, b1 (C1-2), c1, d1 (k1, q2), e1, m1, f1, s2 (L1,
# S-a), w1, g1. scripts/09 (Week 16) reads these; do not repeat the values as
# literals in any script.
#   aim    = each tiger Gi* against the effort Gi* of its observer group; no
#            comparison with Phase 1 (x1)
#   cells  = the 6,969 model cells (Decision 23 point 3); the value of a cell
#            is 1 if it holds one or more records of the input, else 0 (c1)
#   window = the cell and its neighbours within GISTAR_BAND_KM (distance
#            between cell centres on the sphere, GISTAR_DIST, Amendment 1;
#            binary weights; the cell itself included)
#   p      = exact under random relabelling: K_i ~ hypergeometric(n cells,
#            M cells with 1, n_i cells in the window); two-sided p =
#            min(1, 2 x min(P(K >= K_i), P(K <= K_i))) (e1)
#   class  = hot / cold: BH-adjusted p <= GISTAR_FDR_Q and K_i above / below
#            its expectation; not_significant; few_neighbours (k1) (m1)
#   the tiger Gi* are never published or committed (SDM_GISTAR_PUBLISH_TIGER)

# (1)-(2) The four Gi* (x1, a3, b1, C1-2): the input of each and the Gi* it
# is compared with.
#   effort_inat    the background cells of Decision 23 point 5 (iNaturalist,
#                  parts a and b) BEFORE maxnet adds a presence cell: no
#                  presence cell in an effort input
#   tiger_obscured the obscured set (Decision 21 point 4)
#   effort_all     the clean background of all datasets, uncert_set in
#                  GISTAR_UNCERT_SETS (the input of the Decision-22 effort
#                  surface)
#   tiger_5km      the clean tiger records, uncert_set in GISTAR_UNCERT_SETS
# A record of effort_all or tiger_5km goes into the 0.2 degree cell of its
# own coordinates (the rule of Decision 21 point 4); a record in a cell that
# is not a model cell is not used and is counted.
GISTAR_RUNS <- data.frame(
  gistar  = c("effort_inat", "tiger_obscured", "effort_all", "tiger_5km"),
  compare = c("tiger_obscured", "effort_inat", "tiger_5km", "effort_all"),
  tiger   = c(FALSE, TRUE, FALSE, TRUE),
  stringsAsFactors = FALSE
)
GISTAR_UNCERT_SETS <- KDE_UNCERT_SETS     # c("1km", "5km"): the 5 km sets

# (3) Cells and value (c1).
GISTAR_CELLS <- "model"                   # the model cells of Decision 23
GISTAR_VALUE <- "binary"                  # 1 = one or more records

# (4) Neighbours and band (d1, k1). The distance is on the sphere (GISTAR_DIST,
# Amendment 1); an inner cell has 20 neighbours at 6-37 degrees N; the script
# counts them. A cell with fewer than
# GISTAR_MIN_NEIGHBOURS neighbours (the cell itself not counted) gets the
# class "few_neighbours"; its value stays in the windows of the other cells.
GISTAR_BAND_KM        <- 50               # judgement value
GISTAR_SELF           <- TRUE             # Gi* (star): w_ii = 1
GISTAR_MIN_NEIGHBOURS <- 8L               # Esri guidance (judgement value)

# (5) QA bands (q2): descriptive only; no rule uses them. "queen" = the 8
# cells around a cell by the cell index (ix, iy) that are model cells. k1
# and m1 apply to each QA band separately.
GISTAR_QA_BANDS <- list(queen = "queen", band75_km = 75)   # judgement values

# (6) Test and correction (e1, m1), for each Gi* and each band separately.
GISTAR_TEST     <- "exact_relabel"        # stats::phyper; no random number
GISTAR_P_ADJUST <- "BH"                   # stats::p.adjust(method = )
GISTAR_FDR_Q    <- 0.05                   # judgement value
GISTAR_CLASSES  <- c("hot", "cold", "not_significant", "few_neighbours")

# (7) Publication (f1, s2 with L1 and S-a). fig_06 = the effort_inat Gi*
# (tier T1: the source obscured part of its input). effort_all: in the
# statistics table only (the chat's reading of C1-2). The tiger Gi*: counts
# only (s1); for tiger_5km also the hot cells by landscape complex (s2) by
# rule L1: a hot cell counts for a complex if one or more of its
# complete-case 1 km cells has its centre in a reserve polygon of that
# complex (Decision 25 point 8); otherwise "outside the reserve polygons".
GISTAR_PUB_FIG         <- 6L              # fig_06_<slug>.png
GISTAR_PUB_FIG_GISTAR  <- "effort_inat"
GISTAR_PUB_TABLE_ONLY  <- "effort_all"
GISTAR_TIGER_STATEMENT <- c(tiger_obscured = "s1", tiger_5km = "s2")
GISTAR_LANDSCAPE_RULE  <- "centre_any"    # L1

# (8)-(9) Time window (w1) and code (g1).
GISTAR_YEARS <- c(BASELINE_YEAR, CURRENT_YEAR)   # 2006-2022: all years
GISTAR_CODE  <- "own"                     # base R and sf; no new package

# Process choices of task 16.2 (2026-11-07) that set a value, and Amendment 1
# of Decision 26 (A1):
#   A1  the distance between two cells: the great-circle distance (haversine)
#       on a sphere of radius GISTAR_EARTH_RADIUS_KM between the cell
#       centres in longitude and latitude; for the main band, the 75 km QA
#       band and both QA paths (was: in the analysis CRS)
#   p1  the centre of a cell: ((ix + 0.5) x SDM_GRAIN_DEG, (iy + 0.5) x
#       SDM_GRAIN_DEG) in longitude and latitude
#   n1  the four Gi* layers in DIR_PROCESSED (gitignored; no geometry)
#   t1  tbl_18_gistar.csv (publishable) and tbl_18_gistar_qa.csv
#   g1  the figure slugs (no "tiger")
#   z1  the size and the resolution of fig_03
#   c1  the palette of fig_04 and fig_05 (a viridisLite option); the fig_06
#       colours are set in task 16.4
#   h1  the hatch lines in each cell, and the position of the key box (a
#       share of the extent of the state layer: x from the west side, y
#       from the south side). Start values; tuned in task 16.4
#   q1  the permutation check of the exact p (QA only)
GISTAR_DIST            <- "sphere"        # A1
GISTAR_EARTH_RADIUS_KM <- 6371.0088       # (2a + b) / 3 of WGS 84
GISTAR_CENTRE          <- "lonlat_index"  # p1
GISTAR_LAYER_FILES <- c(
  effort_inat    = "hot_effort_inat_cell02.csv",
  tiger_obscured = "hot_tiger_obscured_cell02.csv",
  effort_all     = "hot_effort_all_cell02.csv",
  tiger_5km      = "hot_tiger_5km_cell02.csv"
)
GISTAR_TABLE_NN      <- 18L
GISTAR_TABLE_SLUG    <- "gistar"          # tbl_18_gistar.csv
GISTAR_QA_TABLE_SLUG <- "gistar_qa"       # tbl_18_gistar_qa.csv
SDM_PUB_FIG_CLASS_SLUG <- "suitability_classes"   # fig_04
SDM_PUB_FIG_VALUE_SLUG <- "suitability_value"     # fig_05
GISTAR_PUB_FIG_SLUG    <- "effort_gistar"         # fig_06
FIG_STAGE3_SIZE_IN <- PINCH_FIG_SIZE_IN   # 11 x 10.6 inches, as fig_03
FIG_STAGE3_DPI     <- PINCH_FIG_DPI       # 200, as fig_03
FIG_STAGE3_PALETTE <- "viridis"           # viridisLite option
FIG_HATCH_LINES_PER_CELL <- 3L            # start value (task 16.4)
FIG_HATCH_KEY_POS  <- c(x = 0.60, y = 0.36)   # start value (task 16.4)
GISTAR_QA_PERM_N     <- 9999L             # total relabellings
GISTAR_QA_PERM_CELLS <- 20L               # sample cells for each Gi*
GISTAR_QA_PERM_LEVEL <- 0.999             # the binomial interval
GISTAR_QA_SEED       <- 20261107L         # a fixed seed (QA only)

# Task 16.4 (2026-11-07), c1 and z1 of task 16.2: the colours.
#   FIG_GISTAR_COLOURS  the four classes of fig_06. The chat simulated
#       protanopia, deuteranopia and tritanopia (Machado et al. 2009, severity
#       1) on these four colours and the state fill: the smallest CIELAB
#       difference (CIE76) of two of them is 15.2 (not_significant against the
#       state fill). The cold colour is in the key; no cell is cold at 50 km in
#       the run of task 16.3
#   FIG_FRAME_COLOURS   the ink, the paper and the state fill of fig_03
#       (scripts/07 STEP 12.7). The state line is white here (fig_03:
#       #d4cfc4): a start value, so that the line shows on the dark cells
FIG_GISTAR_COLOURS <- c(hot = "#B2182B", cold = "#2166AC",
                        not_significant = "#BBBBBB",
                        few_neighbours = "#5E5E5E")
FIG_FRAME_COLOURS  <- c(ink = "#1e1e1e", paper = "#f7f4ee",
                        state_fill = "#e9e4d8", state_line = "#ffffff")

# Task 16.5 (2026-11-07): a tolerance of the QA (STEP 16.3), not a value of
# the analysis. The QA gives each record of the 5 km sets its 0.2 degree
# cell again from its point in the clean layer (EPSG:7755 to EPSG:4326). A
# point within this distance of a cell edge (in cells; 1e-6 x 0.2 degrees,
# about 2 cm) has two cells, and the r2 cell of STEP 16.1 must be one of them
GISTAR_QA_EDGE_CELLS <- 1e-6

# ---- Stage 3+: SDM-based resistance and the circuit-theory check (Decision 27) ----
# Fixed BEFORE any resistance surface from the suitability, any effective
# resistance, any current and any path on such a surface. See
# docs/methodology.md, Decision 27 (2026-11-14): a2 with k1, b3, c1, d3 with
# t1 (reading R1), e1 and e3 in two phases (reading R2), f1, g3 with F2, h1;
# the sub-forks P1b, P2c, Z1, P3a. Process choices of task 17.2
# (2026-11-14): s1, f1, n1, w1, p1, h1. scripts/10_check_sdm_connectivity.R
# reads these; do not repeat a value as a literal.
#
# Point 1 (a2, k1): the input x = (n - rank) / (n - 1) over the model cells,
# with rank from sdm_prediction_cell02.csv (Decision 25 point 3). x = 1 for
# the highest value. The cells outside the training range keep their value
# and are counted (the paths that cross them)
SDMRES_INPUT   <- "rank"                     # a2
SDMRES_HATCHED <- "keep_and_count"           # k1
# Point 2 (b3): R = 1 at x = 1 and R = 100 at x = 0.
#   main    (b1): R = R_MIN + (R_MAX - R_MIN) * (1 - x)
#   negexp8 (b2): R = R_MAX - (R_MAX - R_MIN) * (1 - exp(-c x)) / (1 - exp(-c))
SDMRES_R_MIN    <- 1                         # as Decision 14 (judgement value)
SDMRES_R_MAX    <- 100
SDMRES_SURFACES <- c(main = "linear", negexp8 = "negexp")
SDMRES_NEGEXP_C <- 8                         # judgement value
# Point 3 (c1): nodes = the model cells only; 8 neighbours (rook and
# diagonal) among the model cells; link resistance = d x (R_i + R_j) / 2 with
# d the distance between the two cell centres on the sphere in km
# (GISTAR_DIST, GISTAR_EARTH_RADIUS_KM; Decision 26 Amendment 1). The cells
# of a reserve: the centre rule of Decision 25 h1
SDMRES_GRAIN             <- "cell02_model"
SDMRES_NEIGHBOURS        <- 8L
SDMRES_LINK_RULE         <- "dist_x_mean"
SDMRES_RESERVE_CELL_RULE <- SDM_RESERVE_CELL_RULE    # "centre"
# Point 4 (d3, Z1): circuit theory (the cells of the two reserves of a pair
# joined into one node each, for that pair only; 1 A in at A, B the ground)
# and least-cost paths on the same graph. Z1: the cells of A and B carry 0
# current for that pair
SDMRES_METHODS       <- c("circuit", "lcp")
SDMRES_FOCAL_CURRENT <- "zero"
# Point 5 (t1, reading R1): own code (Matrix, igraph); the checks run first.
# Check (ii) compares with gdistance::commuteDistance on a small grid
SDMRES_TOOL          <- "own"
SDMRES_CHECK_TOL_REL <- LCP_VALIDATE_TOL_REL         # 1e-6 (Decision 17)
# Point 6 (e1, e3; reading R2; P1b, the chat's reading): phase 1 = the pairs
# of tbl_12_reserve_pairs.csv (Decision 17); phase 2 = all pairs of the
# reserves with a polygon, on both surfaces, with a path for each pair. Phase
# 2 runs only with RUN_PHASE2 = TRUE in the script (w1 of task 17.2)
SDMRES_PHASE1_PAIRS    <- "decision17"
SDMRES_PHASE2_PAIRS    <- "all_reserves"
SDMRES_PHASE2_SURFACES <- names(SDMRES_SURFACES)
SDMRES_PHASE2_PATHS    <- TRUE
# Point 7 (f1): phase 1 against the Stage-2 baseline paths, by the rule of
# Decision 18 with the route distance d = SDMRES_COMPARE_ROUTE_D_KM. Labels:
# "agrees"/"differs" (main against Stage 2); "robust"/"sensitive" (negexp8
# against main)
SDMRES_COMPARE_SURFACE          <- "baseline"
SDMRES_COMPARE_ROUTE_D_KM       <- 20        # judgement value (about one cell)
SDMRES_COMPARE_ROUTE_D_DESCR_KM <- c(5, 10, 20, 40)
SDMRES_COMPARE_ROUTE_MATERIAL   <- LCP_COMPARE_ROUTE_MATERIAL     # 0.5
SDMRES_COMPARE_RANK_MATERIAL    <- LCP_COMPARE_RANK_MATERIAL      # 0.25
SDMRES_COMPARE_MAX_SHARE        <- LCP_COMPARE_ROBUST_MAX_SHARE   # 0.20
SDMRES_COMPARE_MIN_RHO          <- LCP_COMPARE_ROBUST_MIN_RHO     # 0.9
SDMRES_COMPARE_LABELS <- list(stage2  = c("agrees", "differs"),
                              variant = c("robust", "sensitive"))
SDMRES_TOP_CURRENT_SHARE        <- SDM_SENS_TOP_SHARE             # 0.2
# Point 8 (P2c): on main, the share of the Decision-17 pairs among the same
# number of pairs with the lowest effective resistance (the number comes
# from tbl_12_reserve_pairs.csv, not from a literal); "agrees" if the share
# is at least this limit (the limit of Decisions 19 and 20)
SDMRES_PAIRRULE_MIN_SHARE <- NET_COMPARE_ROBUST_MIN_RETENTION     # 2/3
SDMRES_PAIRRULE_LABELS    <- c("agrees", "differs")
# Point 9 (P3a): fig_07 shows the phase-1 total current of main. The phase-2
# total currents go into a table as statistics only
SDMRES_FIG07_PHASE <- "phase1"
# Point 10 (g3, F2): no layer; two static figures (fig_07 the current in
# classes of equal count by rank, with the Stage-2 paths; fig_08 the paths of
# main and of Stage 2 on a plain background)
SDMRES_PUB_LAYER        <- FALSE
SDMRES_PUB_FIGS         <- c(current = 7L, paths = 8L)
SDMRES_FIG_N_CLASSES    <- SDM_PUB_N_CLASSES          # 5
SDMRES_FIG08_BACKGROUND <- "plain"                    # F2
# Task 17.2 (n1): the names. Layers under data/processed/ (gitignored); one
# layer of the GeoPackage for each surface and phase (for example
# main_phase1; the phase names are phase1 and phase2)
SDMRES_LAYER_SURFACE <- "resist_sdm_%s_cell02.csv"        # surface
SDMRES_LAYER_PATHS   <- "lcp_sdm_network_7755.gpkg"
SDMRES_LAYER_CURRENT <- "circ_current_%s_%s_cell02.csv"   # surface, phase
SDMRES_TABLE_NN      <- 19L
SDMRES_TABLE_SLUGS   <- c(surface = "sdmres_surface", pairs = "sdmres_pairs",
                          compare = "sdmres_compare",
                          compare_summary = "sdmres_compare_summary",
                          phase2 = "sdmres_phase2",
                          phase2_summary = "sdmres_phase2_summary",
                          qa = "sdmres_qa", phase2_qa = "sdmres_phase2_qa")
SDMRES_FIG_SLUGS     <- c(current = "sdm_current", paths = "sdm_paths")
# Task 17.5 (2026-11-14): the process choices TB1, CC1, FC1, PL1, L7a, L8a,
# FR1 and SZ1, and the readings R3 and R4 (the author's answer "Tb1, CC1,
# FC1, PL1, L7a, L8a, FR1, SZ1, R3, R4"; "Tb1" read as TB1).
#   TB1 the slug compare_summary above: one row per surface, as
#       tbl_12_lcp_variant_summary.csv (Decision 18). It changes n1 of task
#       17.2 (a sixth slug)
#   FC1 the classes of fig_07: sdm_rank_class() on the total current over all
#       model cells; class SDMRES_FIG_N_CLASSES is then the set of the top
#       SDMRES_TOP_CURRENT_SHARE cells of point 7 (a guard checks it)
#   PL1 the palette of the classes of fig_07 (viridisLite option, begin,
#       end). The chat simulated protanopia, deuteranopia and tritanopia
#       (Machado et al. 2009, severity 1) on the five colours and the state
#       fill: the smallest CIE76 difference is 15.9 (tritanopia); viridis as
#       fig_04: 14.6; the colours of fig_06: 15.2 (task 16.4). A high current
#       is bright, as a high suitability in fig_04. Start values
#   L7a the Stage-2 paths on fig_07: cyan on an ink casing. The CIE76
#       difference of the cyan to each class is 37.0 or more in the four
#       simulations; the casing gives a dark edge on the bright classes
#   L8a fig_08: the main paths solid purple, drawn first; the Stage-2 paths
#       dashed in the link colour of fig_03, drawn last (where the two share
#       a route, grey dashes on purple). The smallest CIE76 difference of the
#       two colours and the state fill is 35.8 (tritanopia). The grey is the
#       mix of the paper and the ink at SDMRES_FIG08_STAGE2_MIX (FIG_LINK_COL
#       of scripts/07); a guard checks it
#   SZ1 the size, the resolution and the key of fig_04 to fig_06
#       (FIG_STAGE3_SIZE_IN, FIG_STAGE3_DPI, FIG_HATCH_KEY_POS,
#       FIG_HATCH_LINES_PER_CELL)
SDMRES_FIG07_PALETTE    <- list(option = "inferno", begin = 0.10, end = 0.92)
SDMRES_FIG07_PATH_COL   <- c(line = "#00B4D8",
                             casing = FIG_FRAME_COLOURS[["ink"]])
SDMRES_FIG07_PATH_LWD   <- c(line = 0.45, casing = 0.9)
SDMRES_FIG08_COLOURS    <- c(sdm = "#762A83", stage2 = "#7F7E7B")
SDMRES_FIG08_LWD        <- c(sdm = 0.7, stage2 = 0.4)
SDMRES_FIG08_LTY        <- c(sdm = "solid", stage2 = "dashed")
SDMRES_FIG08_STAGE2_MIX <- 0.55
# Task 17.6 (2026-11-14): the QA of phase 1 (STEP 17.4), the process choices
# QS1, QE1, QP1, QO1, QT1 and QF (the author's answer "QS1, QE1, QP1, QO1,
# QT1, QF as listed"). Limits of the QA, not values of the analysis.
#   SDMRES_QA_TOL_REL      the relative limit of a second path that computes
#                          the same value (the effective resistance, a cost,
#                          a current, a resistance): as Decision 17
#   SDMRES_QA_PCG_TOL      the relative residual at which the conjugate-
#                          gradient solve stops (QE1)
#   SDMRES_QA_PCG_MAXIT    the most iterations of one solve (QE1)
#   SDMRES_QA_POINT_STEP_M the step of the points along a line (QO1)
#   SDMRES_QA_SHARE_TOL    the absolute limit of a share by points against
#                          the exact share (QO1)
SDMRES_QA_TOL_REL      <- SDMRES_CHECK_TOL_REL      # 1e-6
SDMRES_QA_PCG_TOL      <- 1e-12
SDMRES_QA_PCG_MAXIT    <- 50000L
SDMRES_QA_POINT_STEP_M <- 250
SDMRES_QA_SHARE_TOL    <- 0.02
# Task 17.6 (2026-11-14), the author's choice NT1 (after the first QA run of
# STEP 17.4): before a rank or a Spearman rho of point 7, the values are
# rounded to this number of significant digits, so that two values that are
# equal in exact arithmetic but differ in the last bits of the floating-point
# number (for example the same route summed in the other direction) are a tie
# at the average rank (Decision 27 point 7; Decision 18). The CSV files keep
# 15 significant digits
SDMRES_RANK_SIGNIF <- 12L
# Task 17.6b (2026-11-14): phase 2 (STEP 17.5), the author's answer "R5, R6
# confirmed; F2a, T2a, Q2a, new QA slug".
#   R5   a phase-2 pair goes from the lower unit_id to the higher one; a
#        column links it to its pair of Decision 17
#   R6   the rank of point 8 uses NT1 (SDMRES_RANK_SIGNIF), then the tie rule
#        of point 8 (the lower from_unit_id, then the lower to_unit_id)
#   F2a  circ_run_pairs() for phase 2; STEP 17.2 is not changed
#   T2a  two tables: phase2 (a row for each surface and pair) and
#        phase2_summary (the long form of tbl_19_sdmres_surface.csv); the
#        slugs above
#   Q2a  the QA of phase 2: the pairs of Decision 17 against phase 1; the
#        second engine of STEP 17.4 on SDMRES_QA2_SAMPLE_N other pairs on
#        each surface (equal steps over the pair order; no seed); point 8
#        again; the publish checks. Its own table (the slug phase2_qa)
SDMRES_QA2_SAMPLE_N <- 100L                # a limit of the QA

# ---- Stage 4: the story site (Decision 28, 2026-11-21) ----------------------
# Fixed BEFORE any page, any copy into site/ and any site script. See
# docs/methodology.md, Decision 28: a3 with t1 and m1; b3 with P1, S1 and n2;
# c1; d1; e1; f2; the readings R7-R10. Process choices of task 18.4
# (2026-11-21): s1, f1, n1, p1, l1, w2, d1, t1, m1, r1, h1.
# scripts/11_build_site.R reads these; do not repeat a value as a literal.
#   copies = each figure of SITE_FIGURES into site/<SITE_FIG_DIR>/ with the
#            same file name (P1: the PNG files keep their drawn text; S1:
#            they are the stand-ins of the skeleton until the interactive
#            maps and chart of Week 19)
#   tables = each table of SITE_TABLES_PAGE as a Markdown file
#            site/<SITE_TABLE_DIR>/_<name>.md (w2 columns, d1 numbers) that
#            its page includes; the tables of SITE_TABLES_LINK as links with
#            their row counts (site/<SITE_TABLE_DIR>/_links_<page>.md)
#   check  = the publish check of Decision 28 point 8 runs before each write
#            (STEP 18.1); the check of site/_site/ after the render is STEP
#            18.2 (task 18.6)

# Folders and pages (n1, p1). The names of SITE_PAGES are the page keys of
# the lists below; the values are the page files in site/.
DIR_SITE            <- here::here("site")
SITE_FIG_DIR        <- "figures"          # site/figures/<file>
SITE_TABLE_DIR      <- "tables"           # site/tables/_<name>.md
SITE_INCLUDE_PREFIX <- "_"                # Quarto does not render an
                                          # included file as a page
SITE_PAGES <- c(index = "index.qmd", growth = "growth.qmd",
                connectivity = "connectivity.qmd",
                habitat = "suitability.qmd", check = "check.qmd",
                methods = "methods.qmd", data = "data.qmd")

# (1) The figures and their pages (Decision 28 point 1). kind: the
# interactive form of Week 19 (R7: fig_01 is a chart; the others are maps).
SITE_FIGURES <- data.frame(
  file = c("fig_01_growth_ranking.png", "fig_02_growth_animation.gif",
           "fig_03_reserve_network.png", "fig_04_suitability_classes.png",
           "fig_05_suitability_value.png", "fig_06_effort_gistar.png",
           "fig_07_sdm_current.png", "fig_08_sdm_paths.png"),
  page = c("growth", "growth", "connectivity", "habitat", "habitat",
           "habitat", "check", "check"),
  kind = c("chart", "map", "map", "map", "map", "map", "map", "map"),
  stringsAsFactors = FALSE)

# (2) Tables on a page (t1: SITE_TABLE_MAX_ROWS rows or fewer) and the
# columns that the page shows (w2: a draft list of the chat, for the
# author's edit). Below each table the page gives the link to its full CSV
# file.
SITE_TABLE_MAX_ROWS <- 60L                # Decision 28 point 2 (judgement value)
SITE_TABLES_PAGE <- list(
  tbl_01_reserve_growth = list(page = "growth", columns = c(
    "unit_name", "state", "landscape_complex", "baseline_year",
    "pop_baseline", "pop_2022", "change_abs", "change_pct", "aagr",
    "density_2022")),
  tbl_02_regional_rollup = list(page = "growth", columns = c(
    "unit_level", "region", "n_reserves", "n_measured", "pop_2014",
    "pop_2018", "pop_2022", "change_abs", "change_pct", "aagr")),
  tbl_03_reserve_network = list(page = "connectivity", columns = c(
    "unit_name", "state", "node_name", "set_id", "set_size", "degree",
    "betweenness_norm", "linchpin", "stable_linchpin", "cut_node",
    "pendant", "n_pinch_points")),
  tbl_17_reserve_suitability = list(page = "habitat", columns = c(
    "unit_name", "state", "landscape_complex", "cloglog_mean",
    "cloglog_rank", "density_2022", "n_1km_cells_used",
    "n_1km_cells_no_value")),
  tbl_15_occ_by_reserve = list(page = "habitat", columns = c(
    "unit_name", "state", "landscape_complex", "tiger_1km_records",
    "tiger_5km_records", "background_5km_records")),
  tbl_19_sdmres_compare_summary = list(page = "check", columns = c(
    "surface", "reference", "pairs_compared", "share_material_route",
    "share_material_rank", "share_material_pair", "spearman_rho",
    "median_route_overlap", "label"))
)

# (2) Tables as links: more than SITE_TABLE_MAX_ROWS rows (a guard checks
# it). Written with their row counts to site/tables/_links_<page>.md.
SITE_TABLES_LINK <- data.frame(
  name = c("tbl_03b_pinch_points", "tbl_18_gistar", "tbl_19_sdmres_pairs",
           "tbl_19_sdmres_compare", "tbl_19_sdmres_phase2"),
  page = c("connectivity", "habitat", "check", "check", "check"),
  stringsAsFactors = FALSE)
SITE_LINKS_PAGE_FILE <- "links_%s"        # site/tables/_links_<page>.md

# Note files on a page (a copy; each heading goes down by
# SITE_NOTES_HEADING_SHIFT levels, below the headings of the page).
SITE_NOTES <- data.frame(name = "tbl_03_notes", page = "connectivity",
                         stringsAsFactors = FALSE)
SITE_NOTES_HEADING_SHIFT <- 2L

# (3) The list of links to all committed tables (t1; the Data page).
SITE_LINKS_ALL_FILE <- "links_tables"     # site/tables/_links_tables.md
SITE_LINKS_ALL_PAGE <- "data"

# Links point to the files of the branch main of the repository.
SITE_REPO_URL <- "https://github.com/K-bsub/tiger-network/blob/main"

# (d1) The numbers of a table on a page: a whole number stays as it is;
# another number gets SITE_SIGNIF significant digits; NA is "NA"; text stays
# as it is. The writer adds no total row.
SITE_SIGNIF <- 3L

# (point 8) The publish check (e1).
#   suppressed : the tables with the counts of Decision 22 point 9: each
#                SITE_SUPPRESSED_MARK of the CSV stays on the page, and no
#                shown column that matches SITE_SUPPRESSED_COLS holds 1 or 2
#   banned     : file types that must not be in site/ (a layer, a raster, a
#                data file, a model or a CSV file; the CSV files stay in the
#                repository and the pages link them)
#   widgets    : R9 — no widget and no layer in Week 18 (no .html, .js or
#                .json file in site/ outside the render folders).
#                2026-11-26 (Decision 29; ck1 of task 19.2): an .html file
#                of SITE_MAPS in site/widgets/ is allowed; each other .html,
#                .js or .json file is refused
SITE_SUPPRESSED_TABLES <- c("tbl_15_occ_by_reserve")
SITE_SUPPRESSED_MARK   <- "<3"
SITE_SUPPRESSED_COLS   <- "^tiger_"
SITE_BANNED_EXT <- c("gpkg", "tif", "tiff", "rds", "rda", "rdata", "shp",
                     "shx", "dbf", "prj", "cpg", "kml", "kmz", "geojson",
                     "csv", "zip", "parquet", "pbf", "sqlite", "nc")
# (2026-11-26, task 19.4; ck1 of task 19.2) SITE_ALLOW_WIDGETS of R9 (Week
# 18) is removed: STEP 18.1 and STEP 18.2 allow a widget file only if it is
# a map file of SITE_MAPS in site/widgets/.
SITE_WIDGET_EXT    <- c("html", "htm", "js", "json")

# (Decision 29; ck1, nm1, fr1 and vy1 of task 19.2, 2026-11-26) The map and
# chart files. Each is a self-contained HTML file site/<SITE_WIDGET_DIR>/
# <the stem of its PNG file>.html, written by scripts/12_build_maps.R and
# shown in a frame of the page of its figure; the page also links the PNG
# copy. A figure that is not on SITE_MAPS stays its PNG file (an image) on
# its page. Week 19 (task 19.3): fig_01 and fig_02; Week 20: fig_03-fig_08.
SITE_WIDGET_DIR <- "widgets"
SITE_MAPS <- data.frame(
  figure = c("fig_01_growth_ranking.png", "fig_02_growth_animation.gif",
             "fig_03_reserve_network.png", "fig_04_suitability_classes.png",
             "fig_05_suitability_value.png", "fig_06_effort_gistar.png",
             "fig_07_sdm_current.png", "fig_08_sdm_paths.png"),
  file   = c("fig_01_growth_ranking.html", "fig_02_growth_animation.html",
             "fig_03_reserve_network.html", "fig_04_suitability_classes.html",
             "fig_05_suitability_value.html", "fig_06_effort_gistar.html",
             "fig_07_sdm_current.html", "fig_08_sdm_paths.html"),
  kind   = c("chart", "map", "map", "map", "map", "map", "map", "map"),
  stringsAsFactors = FALSE)
# (2026-11-28, task 20.2: fig_03, the map of STEP 20.1 of scripts/12.)
# (2026-11-28, task 20.3: fig_04-fig_06, the maps of STEP 20.2.)
# (2026-11-29, task 20.4: fig_07 and fig_08, the maps of STEP 20.3.)
# vy1: the numbers of the captions (Decision 28 point 5), written by STEP
# 18.1 from the committed tables only; a page reads them with {{< var >}}.
SITE_VARIABLES_FILE <- "_variables.yml"
SITE_VARS_METRIC    <- "change_pct"   # the metric of fig_01 (RANK_METRIC of
                                      # scripts/05; scripts/12 checks it)
SITE_VARS_TABLES    <- c(t01 = "tbl_01_reserve_growth",
                         t02 = "tbl_02_regional_rollup",
                         t07 = "tbl_07_census_join_check",  # mb1 (task
                         # 19.3): the reserves with no polygon (the column
                         # geometry_present), named in the caption of fig_02
                         # (2026-11-28, task 20.2) the caption of fig_03:
                         t03  = "tbl_03_reserve_network",
                         t03b = "tbl_03b_pinch_points",
                         t13  = "tbl_13_network_links",
                         t14p = "tbl_14_pinch_variant_comparison",
                         # (2026-11-28, task 20.3) the captions of
                         # fig_04-fig_06 (Decision 25 point 5; Decision 26
                         # point 7); t00: the GBIF DOIs (the notes column)
                         t00  = "tbl_00_data_audit",
                         t16c = "tbl_16_sdm_counts",
                         t16v = "tbl_16_sdm_cv",
                         t16s = "tbl_16_sdm_sensitivity",
                         t16p = "tbl_16_sdm_prediction",
                         t16r = "tbl_16_sdm_reserve_check",
                         t18  = "tbl_18_gistar",
                         # (2026-11-29, task 20.4) the captions of fig_07
                         # and fig_08 (Decision 27 point 10; nz1)
                         t19c = "tbl_19_sdmres_compare",
                         t19s = "tbl_19_sdmres_compare_summary",
                         t19p = "tbl_19_sdmres_pairs",
                         t19q = "tbl_19_sdmres_qa",
                         # (2026-12-05, A8 of task 21.2) the sentences of
                         # the page texts with new keys (site_vars_text())
                         t15c  = "tbl_15_occ_cleaning",
                         t19ps = "tbl_19_sdmres_phase2_summary")
# A8 of task 21.2 (the author, 2026-12-05: "keep all"): the landscape
# complexes of the text of the Growth page (the prefix of the key, and the
# region of tbl_02_regional_rollup), and the surface of the pair rule of the
# text of the Check page.
SITE_VARS_REGIONS    <- c(ci = "central_india_eastern", sg = "shivalik_gangetic",
                          wg = "western_ghats", ne = "northeast_hills")
SITE_VARS_P2_SURFACE <- "main"
SITE_SKIP_DIRS     <- c("_site", ".quarto", "site_libs")  # render folders

# ---- Stage 4: the QA of the site (task 18.6, 2026-11-21) ---------------------
# STEP 18.2 of scripts/11_build_site.R (s1 of task 18.4). Process choices of
# task 18.6 (the author: "as recommended"): q1 the QA table, x1 xml2 reads the
# rendered HTML, c1 the checks a-j, v1 the Quarto version of the Action is
# pinned in .github/workflows/publish.yml (a dated note on Decision 28 point
# 7). Limits and names of the QA, not values of the analysis.
SITE_OUT_DIR          <- "_site"           # the output-dir of site/_quarto.yml
SITE_QA_TABLE_NN      <- 20L               # q1: tbl_20_site_qa.csv
SITE_QA_TABLE_SLUG    <- "site_qa"
SITE_QA_LIB_DIR       <- "site_libs"       # check f: the folder of Quarto
SITE_QA_QUARTO_FILES  <- c("search.json", "sitemap.xml", "robots.txt")
# Check h: a column name of a position, and a text of a decimal degree with 3
# or more decimals (perl regular expressions).
SITE_QA_POSITION_COLS <- "^(x|y|lon|lat|longitude|latitude|grid[0-9]*_(id|x_km|y_km))$"
SITE_QA_DEGREE_RE     <- "[0-9]{1,3}\\.[0-9]{3,} ?(\\x{00B0}|deg\\b|[NSEW]\\b)"
# Check k (v1): the Quarto version of the QA render, pinned in publish.yml.
SITE_QUARTO_VERSION   <- "1.10.18"
# (2026-11-26) SITE_QA_WIDGETS of task 19.3 is removed in task 19.4: STEP
# 18.2 checks the map files (checks b, c, f, g, i and l).
SITE_PUBLISH_YML      <- here::here(".github", "workflows", "publish.yml")

# ---- Stage 4: the maps and the chart (Decision 29, 2026-11-26) ---------------
# Fixed BEFORE any map file. See docs/methodology.md, Decision 29: A1; B1; P4
# with P4a; N1; S3 with Sf1; G2; C2; Q2; H3; T2; Z2; D1; K1; the readings
# R11 and R13. Process choices of task 19.2 (2026-11-26): mt1, ch1, bm1,
# zm1, sc1, nm1, lv1, fg1, fr1, hv1, rd1, ht1, sz1, vy1, ck1, rv1, ts1.
# scripts/12_build_maps.R reads these; do not repeat a value as a literal.
# The list of the files is SITE_MAPS (the SITE_* block above).
MAP_OUT_DIR <- file.path(DIR_SITE, SITE_WIDGET_DIR)          # nm1
# fg1, ch1: the colours, the classes, the effort caveat and the theme of
# fig_01 and fig_02 come from the literal assignments of scripts/05 (STEPs
# 5 and 6), read by map_read_constants(); they are not written again here.
# scripts/05 does not change (Decision 28 P1).
MAP_GROWTH_SCRIPT <- here::here("scripts", "05_growth_analysis.R")
MAP_GROWTH_NAMES  <- c("RANK_METRIC", "PAL_GROW", "PAL_DECLINE", "PAL_FLAT",
                       "INK", "PAPER", "PAPER_ALT", "GRID", "POP_BREAKS",
                       "POP_LABELS", "POP_RAMP", "NO_ESTIMATE_COL",
                       "STATE_LINE", "EFFORT_CAVEAT", "metric_label",
                       "metric_title", "lc_pretty", "theme_tiger",
                       "sign_pal", "y_labeller")
# rd1, sz1: the rounding, the match of the check, the size limit
MAP_DIGITS        <- 5L            # decimals of a degree (about 1.1 m)
MAP_CHECK_TOL_DEG <- 1e-9          # a coordinate matches after rd1
MAP_MAX_BYTES     <- 10 * 1024^2   # 10 MB for each file (judgement value)
# zm1 (Decision 29 Z2; judgement values) and the Leaflet recipe of the
# tools record: zoomSnap 0.1; bounds narrower than MAP_MIN_SPAN_DEG made
# wider; minZoom below the fit; fitBounds last, after a wait for the real
# height of the frame (map_fit_js()).
MAP_MIN_ZOOM <- 3.5             # 2026-12-05, nw1 (ii) of task 21.1: was 4;
                                # India fits a frame of 320 px (the chat's
                                # estimate); a browser check confirms it
MAP_MAX_ZOOM <- c(fig_02_growth_animation = 10L, fig_03_reserve_network = 10L,
                  fig_04_suitability_classes = 9L,
                  fig_05_suitability_value = 9L, fig_06_effort_gistar = 9L,
                  fig_07_sdm_current = 9L, fig_08_sdm_paths = 9L)
MAP_ZOOM_SNAP    <- 0.1
MAP_ZOOM_DELTA   <- 0.5
MAP_FIT_PAD_PX   <- 8L
MAP_MIN_SPAN_DEG <- 0.05
MAP_BASEMAP      <- "Esri.WorldGrayCanvas"   # bm1: the Light Gray Canvas base
MAP_VALUE_DECIMALS <- 2L           # rd1: the cloglog value (Week 20)
MAP_HATCH_STEP_DEG <- 0.1          # ht1: the hatch lines (Week 20)
# fig_01 (ch1): the size of the SVG as in scripts/05 STEP 5; the title and
# the subtitle (drafts, T2); the hover fields = the columns of the page
# table (hv1, w2 of task 18.4)
MAP_FIG01_TABLE     <- "tbl_01_reserve_growth"
# (2026-12-05, the author's look on a phone: the text was too small; ft1)
# The chart is drawn at a width of 5.5 in, with larger text (MAP_FIG01_TEXT_PT,
# points) and the panels in proportion to their bars (facet_wrap(space =
# "free_y"), ggplot2 4.0.0 or later); its frame on the page is at most 640 px
# wide (site/growth.qmd). The PNG of scripts/05 does not change (P1). Was:
# 9 in; base 1.4, per_bar 0.19; the text sizes of theme_tiger.
MAP_FIG01_WIDTH_IN  <- 5.5
MAP_FIG01_HEIGHT_IN <- c(min = 6, base = 2.0, per_bar = 0.17, per_facet = 0.25)
MAP_FIG01_TEXT_PT   <- c(title = 13, subtitle = 9.5, strip = 10.5, axis_y = 9,
                         axis_x = 9, axis_title = 9.5, legend = 9.5,
                         caption = 8.5)
MAP_FIG01_WRAP      <- c(subtitle = 70L, caption = 80L)  # characters a line
# (2026-12-05, task 21.4: the title and the subtitle are the drafts of
# docs/week21-text-drafts.md, part C.)
MAP_FIG01_TITLE     <- "The change in the tiger estimate of each reserve"
MAP_FIG01_SUBTITLE  <- paste("Within-reserve estimate, %s from the first round",
                             "of each reserve to 2022 (NTCA and WII)")
MAP_FIG01_HOVER     <- SITE_TABLES_PAGE$tbl_01_reserve_growth$columns
# FALSE: no font file in the chart file (the reader's sans font; a small
# file). TRUE: Liberation Sans in the file (about 2 MB more; the same text
# size in each browser). A process choice found in task 19.3 (fn1); see
# map_fig01_chart().
MAP_FIG01_FONT_FILE <- FALSE
# fig_02 (fg1): the layers (tier T0), the rounds, the round shown first,
# the hover fields, the title (a draft) and the sources line (T2 of
# Decision 29 point 10). mb1 and mp1 (task 19.3, 2026-11-26): no text box
# in the map; the title is the heading of the legend (at most
# MAP_FIG02_LEGEND_WIDTH_PX wide); the sources are in the attribution line
# of the map, after the credit of the basemap; the caveat and the names of
# the reserves with no polygon are page text.
MAP_FIG02_LAYERS <- c(reserves = "stats_reserve_census_7755.gpkg",
                      states   = "boundary_states_7755.gpkg")
MAP_FIG02_ROUNDS <- CENSUS_SERIES_YEARS
MAP_FIG02_FIRST  <- 2022L
MAP_FIG02_HOVER  <- c("unit_name", "state", "round", "estimate", "class")
MAP_FIG02_TITLE  <- "Tiger estimate of each reserve, 2014\u20132022"   # task 21.4 draft
MAP_FIG02_SOURCES <- paste(
  "Data: NTCA and WII, All India Tiger Estimation 2014, 2018 and 2022;",
  "reserve outlines: NTCA DSS (2022); states: Natural Earth")
MAP_FIG02_LEGEND_WIDTH_PX <- 300L   # 2026-12-05: was 150 (the author: x 2)
# fs2 (task 19.4, 2026-11-26): the reserve outlines are in the file once;
# the radio buttons change the colours and the hover texts. The weight of
# an outline (pixels), and on hover.
MAP_FIG02_WEIGHT <- c(line = 0.6, hover = 2)

# ---- Stage 4: the QA of the map files (task 19.4, 2026-11-26) ----------------
# STEP 19.2 of scripts/12_build_maps.R: K1 (ii) of Decision 29 point 13, by
# a second path (the map_qa_* functions) on the JSON of each saved file
# (nm1, ck1 and sz1 of task 19.2). The QA table (nm1): tbl_21_map_qa.csv,
# with the columns file, group, check, value, pass; one row of each file
# holds its MD5, which check l of STEP 18.2 compares with the file in
# site/_site/widgets/.
MAP_QA_TABLE_NN   <- 21L
MAP_QA_TABLE_SLUG <- "map_qa"
# The calls that each map file may hold ("no other layer"). (2026-11-28,
# task 20.1: the calls of fig_03; createMapPane is the call of addMapPane().)
MAP_QA_METHODS <- list(
  fig_02_growth_animation = c("addProviderTiles", "addPolygons",
                              "addLayersControl", "addLegend"),
  fig_03_reserve_network  = c("addProviderTiles", "createMapPane",
                              "addPolygons", "addPolylines",
                              "addCircleMarkers", "addLayersControl",
                              "addControl"),
  fig_04_suitability_classes = c("addProviderTiles", "createMapPane",
                                 "addPolygons", "addPolylines", "addControl"),
  fig_05_suitability_value   = c("addProviderTiles", "createMapPane",
                                 "addPolygons", "addPolylines", "addControl"),
  fig_06_effort_gistar       = c("addProviderTiles", "createMapPane",
                                 "addPolygons", "addControl"),
  fig_07_sdm_current         = c("addProviderTiles", "createMapPane",
                                 "addPolygons", "addPolylines",
                                 "addLayersControl", "addControl"),
  fig_08_sdm_paths           = c("addProviderTiles", "createMapPane",
                                 "addPolygons", "addPolylines",
                                 "addLayersControl", "addControl"))

# ---- Stage 4: the maps of fig_03-fig_08 (task 20.1, 2026-11-28) --------------
# Process choices of task 20.1: wk1, sp1, ro1, oh1, hf1, tx1, ec1, lg2, mk1,
# pm1, lc2, pn1, rn1, cc1, rg1, kp1, fh1, hs1. The widths, the radii and the
# dashes are start values for the author's check; each text is a draft
# (T2; the author's edit is in Week 21).
# kp1: the calls whose first two arguments are the arrays lat and lng of
# their points (leaflet 2.2.3, R/layers.R). Structure of leaflet, not a
# value of the analysis.
MAP_MARKER_METHODS <- c("addCircleMarkers", "addMarkers")
# ec1 (proposal section 7): the line of the census caveat in the legend of
# fig_02 (a draft; the full caveat, EFFORT_CAVEAT of scripts/05, is in the
# caption of fig_01).
MAP_FIG02_CAVEAT <- paste("Caveat: the estimates partly show survey effort",
                          "and method; read a change as indicative.")
# tx1 (Decision 29 points 3 and 10; sensitive-data policy section 3): the
# label of each modelled path and pinch point, in the legend and in each
# hover text.
# (2026-12-05, s3 of tasks 21.2-21.4: the author chose the US spelling
# "modeled" for the published texts of the pages and the maps; the names in
# the code and the comments keep "modelled".)
MAP_LABEL_MODELLED <- "modeled, not observed"
# hl2 of task 21.4 (the author, 2026-12-05): the label of a field in a hover
# text. map_hover_html() and map_pinch_tip() write "label: value" for each
# field with a label here, and "field: value" for the others; the QA maps a
# label back to its field (map_qa_tip_fields()). The labels are drafts (the
# author's edit is in task 21.4). A label holds no ":" and no HTML character
# (< > & "), and is not the name of a field (a guard of map_check_config()).
MAP_HOVER_LABELS <- c(
  # fig_01: the columns of tbl_01 on the Growth page
  landscape_complex     = "landscape complex",
  baseline_year         = "first census round",
  pop_baseline          = "estimate, first round",
  pop_2022              = "estimate, 2022",
  change_abs            = "change (tigers)",
  change_pct            = "change (%)",
  aagr                  = "average annual growth (%)",
  density_2022          = "tigers per 100 km\u00b2, 2022",
  # fig_03: the nodes, the paths and the pinch points
  set_id                = "set of joined nodes",
  set_size              = "nodes in the set",
  degree                = "links (degree)",
  betweenness_norm      = "betweenness in its set (0 to 1)",
  stable_linchpin       = "linchpin on all surfaces",
  cross_group_dependent = "linchpin only with the cross-group links",
  cut_node              = "cut node",
  pendant               = "pendant node (one link)",
  n_pinch_points        = "road pinch points on its links",
  link                  = "kind of link",
  cost_rkm              = "path cost (resistance-km)",
  path_km               = "path length (km)",
  gap_km                = "gap between the reserves (km)",
  pinch_tier            = "tier",
  road_class_top        = "highest road class",
  n_edges               = "links of the network that use it",
  n_bridges             = "bridge links that use it",
  n_variants_near       = "variants with a pinch point near it (0 to 3)",
  # fig_07 and fig_08: the columns of tbl_19_sdmres_compare
  top_current_share     = "share in the top 20 % of the current",
  route_overlap         = "route overlap with the Stage-2 path",
  material_route        = "route differs",
  material_rank         = "cost rank differs",
  material_pair         = "pair differs (route or rank)",
  path_length_ratio     = "length ratio to the Stage-2 path",
  compared              = "compared with a path on the suitability surface")
# pn1: the map panes in the draw order of the PNG files (a higher zIndex is
# on top; the overlay pane of leaflet is 400, its shadow pane 500). Each
# layer is in its own pane: the highlight brings a feature to the front of
# its pane only, and K1 gives each pane its list of allowed points (kp1).
MAP_PANES <- c(tn_cells = 410L, tn_states = 420L, tn_reserves = 430L,
               tn_hatch = 440L, tn_paths_sdm = 445L, tn_paths = 450L,
               tn_cells10 = 460L, tn_pinch23 = 470L, tn_nodes = 480L,
               tn_pinch1 = 490L)
# rg1: a read list for each map (map_reader()); no file of these patterns
# may be on a list (a tiger record layer, a tiger density surface, a tiger
# Gi* layer, the model file).
MAP_READ_REFUSED <- "^(occ_tiger|kde_tiger|hot_tiger|tiger_sdm)"
# cc1: the state lines and the reserve outlines as in the map of fig_02 (the
# colours STATE_LINE and INK of scripts/05); the widths in pixels.
MAP_LINE_WEIGHT <- c(state = 0.8, reserve = 0.6, reserve_hover = 2)
# fo1 of task 20.2: the fill opacity of the reserve polygons of fig_02 and
# fig_03 (one value for the two maps). co1 of task 20.3: also the model
# cells of fig_04-fig_06.
MAP_FILL_OPACITY <- 0.9
# (2026-12-05, the author's look on a phone: thin lines between the model
# cells of fig_04, fig_05 and fig_07.) The cells of 0.2 degrees (fig_04-fig_07)
# are opaque: with a fill opacity below 1, the line of a cell (MAP_CELL_WEIGHT,
# in the colour of its fill) is drawn twice on each shared edge, and the edges
# show as a grid where a cell is only a few pixels wide. The reserve fill of
# fig_03 keeps MAP_FILL_OPACITY.
MAP_CELL_OPACITY <- 1
# nw1 (iii) of task 21.1 (the author, 2026-12-05: "turn off legend by default
# but allow user to make it visible"): each map with a legend has a button
# "Legend" that shows or hides it. The legend shows at the load only in a
# frame of MAP_LEGEND_OPEN_MIN_PX or wider (a wide screen); in a narrower
# frame (a phone) it is hidden until the reader taps the button. A large
# value hides it at the load on each screen.
MAP_LEGEND_OPEN_MIN_PX <- 600L
# fv1 of task 21.7 (the author, 2026-12-05): the outline of a map that has
# the keyboard focus (WCAG 2.4.7, focus visible; the keyboard check of task
# 21.7 found no outline): the link color of the pages, inside the edge of
# the map. map_fit_js() adds the rule to the page of the map file.
MAP_FOCUS_OUTLINE <- "2px solid #2761e3"
MAP_FOCUS_OFFSET  <- "-2px"
MAP_LEGEND_BUTTON      <- "Legend"
MAP_LEGEND_WIDTH_PX <- 230L     # lg2: the legend of fig_03-fig_08
MAP_LEGEND_SYMBOL_PX <- c(width = 28L, height = 18L, max_radius = 7)

# fig_03 (task 20.2; Decision 29 points 3 and 4; P4a, N1, R13).
# rg1: the files that the map reads (the grid file: its header only, for the
# 10 km grid of Decision 20 p1; no value of it is read).
MAP_FIG03_FILES <- c(
  reserves = file.path(DIR_PROCESSED, "boundary_reserves_all_7755.gpkg"),
  states   = file.path(DIR_PROCESSED, "boundary_states_7755.gpkg"),
  paths    = file.path(DIR_PROCESSED, "lcp_reserve_network_7755.gpkg"),
  grid     = file.path(DIR_PROCESSED, "resist_tiger_baseline_7755.tif"),
  t03      = file.path(DIR_TABLES, "tbl_03_reserve_network.csv"),
  t03b     = file.path(DIR_TABLES, "tbl_03b_pinch_points.csv"),
  t13      = file.path(DIR_TABLES, "tbl_13_network_links.csv"))
MAP_FIG03_PATH_LAYER <- "baseline"          # P4a: the Stage-2 baseline paths
MAP_FIG03_EDGE_ROLES <- PINCH_RULE_LINK_ROLES   # "edge": the 73 edge paths
# cc1: the colours of fig_03 are the top-level constants of scripts/07 STEP
# 12.7, read by map_read_constants() (parsed, not run).
MAP_CONNECT_SCRIPT <- here::here("scripts", "07_connectivity.R")
MAP_CONNECT_NAMES  <- c("PAL_GROW", "PAL_DECLINE", "INK", "PAPER", "fig_mix",
                        "FIG_RESERVE_FILL", "FIG_LINK_COL", "FIG_TIER3_FILL",
                        "FIG_TIER3_LINE")
# cf2 of task 20.2: the reserves have the fill of the PNG file (a name of
# MAP_CONNECT_NAMES), at MAP_FILL_OPACITY, and the INK outline of fig_02.
# oh2 of task 20.2: the hover and the popup are on the whole reserve, as in
# fig_02 (oh1 of task 20.1 had them on the line only).
MAP_FIG03_RESERVE_FILL <- "FIG_RESERVE_FILL"
MAP_FIG03_TITLE   <- paste("The tiger reserve network: modeled paths,",
                           "linchpin nodes and road pinch points")  # 21.4 draft
# tx1: the "Sources" line of the PNG file (scripts/07 STEP 12.7), after the
# credit of the basemap.
MAP_FIG03_SOURCES <- paste(
  "Data: roads © OpenStreetMap contributors (ODbL); state lines:",
  "Natural Earth (approximate); reserve outlines: NTCA DSS (2022)")
# lc2: the check boxes (overlay groups).
MAP_FIG03_GROUPS <- c(paths = "Modeled paths", nodes = "Nodes",
                      pinch = "Road pinch points")
# The paths: fill and colour name a constant of MAP_CONNECT_NAMES (cc1).
MAP_FIG03_PATH_STYLE <- data.frame(kind = c("link", "bridge"),
                                   colour = c("FIG_LINK_COL", "INK"),
                                   weight = c(1.2, 3), hover = c(4, 5),
                                   stringsAsFactors = FALSE)
# mk1: the marks (the classes of pinch_figure_classes(), in the draw order
# of the PNG file in each pane). fill and colour name a constant of
# MAP_CONNECT_NAMES (NA: no fill); radius and weight in pixels; dash: the
# dash of the outline (NA: a solid line). "cut" is the ring of a cut node.
MAP_FIG03_MARKS <- data.frame(
  cls    = c("oth", "pend", "cut", "lp_nx", "lp_n", "lp_sx", "lp_s",
             "t3", "t2", "t1"),
  fill   = c("FIG_LINK_COL", "PAPER", NA, "PAPER", "PAPER", "PAL_GROW",
             "PAL_GROW", "FIG_TIER3_FILL", "PAL_DECLINE", "PAL_DECLINE"),
  colour = c("INK", "INK", "INK", "PAL_GROW", "PAL_GROW", "INK", "INK",
             "FIG_TIER3_LINE", "PAL_DECLINE", "INK"),
  radius = c(3.5, 3.5, 10, 7, 7, 7, 7, 2.5, 3.5, 5),
  weight = c(0.8, 1.2, 1.5, 2, 2, 1, 1, 0.8, 0.8, 1.2),
  dash   = c(NA, NA, NA, "3 2", NA, "3 2", NA, NA, NA, NA),
  pane   = c(rep("tn_nodes", 7), "tn_pinch23", "tn_pinch23", "tn_pinch1"),
  stringsAsFactors = FALSE)
# The 10 km cell of a pinch point (N1): its outline, in the colour of the
# outline of the mark of its highest tier.
MAP_FIG03_CELL10_WEIGHT <- c(line = 1, hover = 3)
# The labels of the legend (drafts; %d: the number of surfaces of
# stable_linchpin, or PINCH_SHARED_MIN_EDGES).
MAP_FIG03_LABELS <- c(
  link   = "Least-cost path (a link of the network)",
  bridge = "Bridge link: without it, its set divides",
  lp_s   = "Linchpin node",
  lp_sx  = "Linchpin node, only with the cross-group links (dashed)",
  lp_n   = "Linchpin node, not on all %d surfaces",
  lp_nx  = "Linchpin node: not on all %d surfaces, and only with the cross-group links (dashed)",
  oth    = "Other node",
  pend   = "Pendant node (one link)",
  cut    = "Cut node (ring): without it, its set divides",
  t1     = "Tier 1: on a bridge link and shared",
  t2     = "Tier 2: on a bridge link",
  t3     = "Tier 3: shared by %d or more links",
  cell10 = "The 10 km cell of a pinch point")
MAP_FIG03_HEADINGS <- c(
  paths = "Least-cost paths (%s)",
  nodes = "Nodes of the network",
  pinch = "Road pinch points (%s; each a 10 km cell)")
# hf1: the hover fields (the columns of the tables; "reserves" is the list
# of the reserves of a node with their states; "link" is "bridge link" or
# "link"; "note" is MAP_LABEL_MODELLED).
MAP_FIG03_HOVER_NODE  <- c("reserves", "set_id", "set_size", "degree",
                           "betweenness_norm", "linchpin", "stable_linchpin",
                           "cross_group_dependent", "cut_node", "pendant",
                           "n_pinch_points")
MAP_FIG03_HOVER_PATH  <- c("link", "cost_rkm", "path_km", "gap_km", "note")
MAP_FIG03_HOVER_PINCH <- c("pinch_tier", "links", "road_class_top",
                           "n_edges", "n_bridges", "n_variants_near",
                           "state", "district")
MAP_FIG03_CELL_TITLE  <- "Road pinch point (10 km cell)"
MAP_FIG03_CELL_NOTE   <- paste0(MAP_LABEL_MODELLED,
                                "; the position is the 10 km cell")

# ---- Stage 4: the maps of fig_04-fig_06 (task 20.3, 2026-11-28) --------------
# Decision 29 points 5, 6, 9 and 10 (S3 with Sf1, G2, H3, T2); the process
# choices of tasks 19.2 (lv1, rd1, ht1, zm1) and 20.1 (cc1, hf1, tx1, ec1,
# lg2, pn1, rg1, kp1, fh1), and of task 20.3: co1 (the fill opacity of the
# cells is MAP_FILL_OPACITY), ca1 (SDM_CELL_AREA_KM2 below), sr1 (the
# sources line of the PNG file, then the outlines and the state lines).
# Each text is a draft (T2; the author's edit is in Week 21).
# rg1: the files that each map reads. The model cells are built again from
# their cell index (Sf1; sdm_cell_id(): id = iy x SDM_ID_BASE + ix); the
# grid file is not read. The two committed tables are for the guards (the
# class sizes, the hatched cells, the Gi* counts).
MAP_FIG45_FILES <- c(
  pred        = file.path(DIR_PROCESSED, "sdm_prediction_cell02.csv"),
  reserves    = file.path(DIR_PROCESSED, "boundary_reserves_all_7755.gpkg"),
  states      = file.path(DIR_PROCESSED, "boundary_states_7755.gpkg"),
  doi_tiger   = file.path(DIR_RAW, "gbif", "gbif_tiger_download_doi.txt"),
  doi_mammals = file.path(DIR_RAW, "gbif_background",
                          "background_download_doi.txt"),
  t16c        = file.path(DIR_TABLES, "tbl_16_sdm_counts.csv"),
  t16p        = file.path(DIR_TABLES, "tbl_16_sdm_prediction.csv"))
MAP_FIG06_FILES <- c(
  hot         = file.path(DIR_PROCESSED,
                          GISTAR_LAYER_FILES[[GISTAR_PUB_FIG_GISTAR]]),
  reserves    = file.path(DIR_PROCESSED, "boundary_reserves_all_7755.gpkg"),
  states      = file.path(DIR_PROCESSED, "boundary_states_7755.gpkg"),
  doi_mammals = file.path(DIR_RAW, "gbif_background",
                          "background_download_doi.txt"),
  t18         = file.path(DIR_TABLES, sprintf("tbl_%02d_%s.csv",
                                              GISTAR_TABLE_NN,
                                              GISTAR_TABLE_SLUG)))
# ca1 of task 20.3: the area range (km2, WGS 84) of the model cells, the
# item 1 of the caption of Decision 25 point 5 (the dated note of task 16.4:
# 404-489 km2). STEP 20.2 of scripts/12 computes the range from the model
# cells (fig_quad_area_km2(), as the PNG code) and stops if it is not this
# value; STEP 18.1 of scripts/11 writes it into site/_variables.yml.
SDM_CELL_AREA_KM2 <- c(min = 404, max = 489)
# The titles (drafts from the titles of the PNG files; tx1), the lines of
# the legend (ec1: the effort caveat; T1: the presences are obscured
# records; Decision 29 point 10: the label of the suitability), and the
# sources line of the attribution (sr1; %s: the GBIF DOIs of the DOI files).
MAP_FIG45_TITLE <- "Modeled relative habitat suitability for tigers in India"
MAP_FIG06_TITLE <- paste0("Clusters of the iNaturalist records of mammals ",
                          "other than the tiger (Getis–Ord Gi*, ",
                          GISTAR_BAND_KM, " km)")   # task 21.4 draft
MAP_FIG45_CAVEAT <- paste("Caveat: the records show where people photograph",
                          "and upload animals; the background corrects this",
                          "effort bias in part, not fully.")
MAP_FIG06_CAVEAT <- paste("Caveat: a cluster mixes where people record",
                          "mammals with where mammals are.")
MAP_FIG45_T1 <- paste("Presences: iNaturalist tiger records, obscured by the",
                      "source to their cell of 0.2°.")
MAP_LABEL_SUITABILITY <- "relative suitability; not a probability of presence"
MAP_FIG06_NO_TIGER <- "No tiger record is used."
MAP_FIG45_SOURCES <- paste(
  "Data: GBIF occurrence downloads %s (tiger) and %s (mammals), iNaturalist",
  "research-grade observations; ESA WorldCover 2021; Global Human",
  "Modification 2022; terrain AWS Terrain Tiles; OpenStreetMap data",
  "© OpenStreetMap contributors (ODbL); reserve outlines: NTCA DSS",
  "(2022); state lines: Natural Earth (approximate)")
MAP_FIG06_SOURCES <- paste(
  "Data: GBIF occurrence download %s (mammals), iNaturalist research-grade",
  "observations; reserve outlines: NTCA DSS (2022); state lines: Natural",
  "Earth (approximate)")
# The legend headings (the names of the PNG legends) and the labels of the
# Gi* classes (as the PNG legend; the legend adds the count of each class).
MAP_FIG45_HEADINGS <- c(fig_04 = "Relative suitability (class by rank)",
                        fig_05 = SDM_PUB_VALUE_LABEL, hatch = "Hatch")
MAP_FIG06_HEADING  <- paste0("Gi* class (", GISTAR_BAND_KM,
                             " km; cells of 0.2°)")
MAP_FIG06_LABELS <- c(hot = "Hot", cold = "Cold",
                      not_significant = "Not significant",
                      few_neighbours = paste0("Fewer than ",
                                              GISTAR_MIN_NEIGHBOURS,
                                              " neighbors"))
# hf1: the hover text of a model cell: the title, then the fields (fig_04
# and fig_05: the class, the value to MAP_VALUE_DECIMALS decimals with
# "< 0.01" below 0.005 (rd1), the label of Decision 25 point 6, and for a
# hatched cell the line of Decision 29 point 9; fig_06: the Gi* class).
MAP_CELL_TITLE    <- "Model cell of 0.2°"
MAP_HATCH_LABEL   <- "outside the training range of one or more covariates"
MAP_FIG45_HOVER   <- c(class = "class (by rank)", value = "model output",
                       note = "note", hatch = "hatch")
MAP_FIG06_HOVER   <- paste0("Gi* class (", GISTAR_BAND_KM, " km)")
# The widths (pixels; start values): the line of a cell (in the colour of
# its fill, as the PNG files) and on hover; the hatch (H3): the heavy
# outline of a hatched cell, and the hatch lines in white below the ink
# (the PNG files).
MAP_CELL_WEIGHT  <- c(line = 0.5, hover = 2)
MAP_HATCH_WEIGHT <- c(outline = 2, halo = 3, line = 1)
MAP_HATCH_HALO   <- "#ffffff"
# fig_05: the colour bar of the legend (the breaks of the PNG legend).
MAP_FIG05_TICKS  <- seq(0, 1, 0.25)
MAP_LEGEND_BAR_PX <- c(width = 150L, height = 12L)

# ---- Stage 4: the maps of fig_07 and fig_08 (task 20.4, 2026-11-29) ----------
# Decision 29 points 3, 7, 8, 9 and 10 (P4 with P4a, C2, Q2, H3, T2); the
# process choices of tasks 19.2 (rd1, ht1, zm1), 20.1 (cc1, hf1, tx1, ec1,
# lg2, lc2, pn1, rg1, kp1, fh1) and 20.3 (co1 and sr1, read here for fig_07
# and fig_08 too), and nz1 of task 20.4 (the count of the cells with no
# current comes from the text of a row of tbl_19_sdmres_qa.csv; STEP 20.3
# checks it against the current file). Each text is a draft (T2).
# rg1: the files that each map reads. The model cells of fig_07 are built
# again from their cell index (Sf1); the hatch is the flag of the
# prediction layer (as scripts/10 STEP 17.3).
MAP_FIG07_FILES <- c(
  current     = file.path(DIR_PROCESSED, sprintf(SDMRES_LAYER_CURRENT, "main",
                                                 SDMRES_FIG07_PHASE)),
  pred        = file.path(DIR_PROCESSED, "sdm_prediction_cell02.csv"),
  stage2      = file.path(DIR_PROCESSED, "lcp_reserve_network_7755.gpkg"),
  reserves    = file.path(DIR_PROCESSED, "boundary_reserves_all_7755.gpkg"),
  states      = file.path(DIR_PROCESSED, "boundary_states_7755.gpkg"),
  doi_tiger   = file.path(DIR_RAW, "gbif", "gbif_tiger_download_doi.txt"),
  doi_mammals = file.path(DIR_RAW, "gbif_background",
                          "background_download_doi.txt"),
  t19c        = file.path(DIR_TABLES, "tbl_19_sdmres_compare.csv"),
  t19q        = file.path(DIR_TABLES, "tbl_19_sdmres_qa.csv"))
MAP_FIG08_FILES <- c(
  sdm         = file.path(DIR_PROCESSED, SDMRES_LAYER_PATHS),
  pred        = file.path(DIR_PROCESSED, "sdm_prediction_cell02.csv"),
  stage2      = file.path(DIR_PROCESSED, "lcp_reserve_network_7755.gpkg"),
  reserves    = file.path(DIR_PROCESSED, "boundary_reserves_all_7755.gpkg"),
  states      = file.path(DIR_PROCESSED, "boundary_states_7755.gpkg"),
  doi_tiger   = file.path(DIR_RAW, "gbif", "gbif_tiger_download_doi.txt"),
  doi_mammals = file.path(DIR_RAW, "gbif_background",
                          "background_download_doi.txt"),
  t19c        = file.path(DIR_TABLES, "tbl_19_sdmres_compare.csv"))
# The layers and the rows: the Stage-2 baseline paths (path_status "path";
# Decision 29 point 3), the phase-1 paths of the main surface (status
# "path"; point 8), and the rows of tbl_19_sdmres_compare.csv for main
# (hf1). nz1: the row of tbl_19_sdmres_qa.csv that gives the count.
MAP_FIG78_STAGE2_LAYER <- SDMRES_COMPARE_SURFACE            # "baseline"
MAP_FIG08_SDM_LAYER    <- paste0("main_", SDMRES_FIG07_PHASE) # "main_phase1"
MAP_FIG78_COMPARE_SURFACE <- "main"
MAP_FIG07_NO_CURRENT_ROW <- "fig_07: the cells with no current are in the lowest class"
# The guard of Q2: a vertex of a path at 0.2 degrees, back in lng/lat, is
# at most this far from a cell centre ((i + 0.5) x SDM_GRAIN_DEG).
MAP_FIG08_CENTRE_TOL_DEG <- 1e-6
# The titles (drafts from the PNG titles; tx1), the lines of the legends
# (the label of policy section 3; T1: the surface comes from the
# suitability model; ec1: the effort caveat of the PNG captions), the
# headings and the labels (the PNG legends) and the groups of the check
# boxes (lc2).
MAP_FIG07_TITLE <- paste("Modeled current between the tiger reserves",
                         "(a surface from the habitat model)")  # 21.4 draft
MAP_FIG08_TITLE <- paste("Two sets of modeled paths between the tiger",
                         "reserves")                            # 21.4 draft
MAP_FIG07_LINE <- paste0("Paths and current: ", MAP_LABEL_MODELLED, ".")
MAP_FIG08_LINE <- paste0("Paths: ", MAP_LABEL_MODELLED, ".")
MAP_FIG78_T1 <- paste("The resistance comes from the suitability model; its",
                      "presences are iNaturalist tiger records, obscured by",
                      "the source to their cell of 0.2°.")
MAP_FIG78_CAVEAT <- paste("Caveat: most presence records are in the reserves,",
                          "so a low resistance in a reserve partly shows",
                          "where people record tigers.")
MAP_FIG07_HEADINGS <- c(cells = "Total current, phase 1 (class by rank)",
                        paths = "Modeled route", hatch = "Hatch")
MAP_FIG08_HEADING  <- "Modeled least-cost path"
MAP_FIG78_PATH_LABELS <- c(
  sdm    = "Path on the surface from the habitat model (main)",   # 21.4 draft
  stage2 = "Stage-2 least-cost path (baseline surface, 1 km)")
MAP_FIG78_GROUPS <- c(sdm = "Paths on the suitability-based surface",
                      stage2 = "Stage-2 paths")
# hf1: the hover fields (the columns of tbl_19_sdmres_compare.csv, then the
# label), and the field of a cell of fig_07.
MAP_FIG07_HOVER_CELL <- "current class (by rank)"
MAP_FIG07_HOVER_S2   <- c("top_current_share", "note")
MAP_FIG08_HOVER_SDM  <- c("route_overlap", "material_route", "material_rank",
                          "material_pair", "path_length_ratio", "note")
MAP_FIG08_HOVER_S2   <- c("compared", "note")
# The widths of the lines (pixels; start values from the ratios of the PNG
# files: fig_07 the cyan line on the ink casing; fig_08 the purple line and
# the grey dashes) and the dash of the Stage-2 paths of fig_08.
MAP_FIG78_PATH_WEIGHT <- c(casing = 3, line = 1.5, sdm = 2.5, stage2 = 1.5,
                           hover = 4)
MAP_FIG08_DASH <- "6 4"

# ---- Stage 4: the checks across the map files (task 20.5, 2026-11-29) --------
# sp1 of task 20.1: the checks across the files. The process choices of task
# 20.5 (the author, 2026-11-29; each the chat's recommendation):
# r1 and ro1 (R13 of Decision 29 point 4): STEP 20.4 of scripts/12 counts the
# pinch points of fig_03 whose mark (the centre of the 10 km cell) is more
# than MAP_R13_OFF_KM from the nearest drawn edge path of the pinch point
# (the edges among its `links` in tbl_03b), in EPSG:7755. One row of
# tbl_21 gives the count, the bands and the maximum; no mark moves.
MAP_R13_OFF_KM   <- 0.5            # half a 1 km cell: the grain of a path
MAP_R13_BANDS_KM <- c(0.5, 2, 5)   # the bands of the count (km)
# fa1: the frames on the pages (STEP 18.2 of scripts/11). A frame of a map
# has the class of the CSS rule of site/_quarto.yml (fh1 of task 20.1); each
# frame loads lazy; a frame of a chart has its own height in its style. No
# .qmd file holds a CSS rule of the class (SITE_QA_RULE_RE).
SITE_QA_FRAME_CLASS    <- "tn-map"
SITE_QA_FRAME_LOADING  <- "lazy"
SITE_QA_CHART_STYLE_RE <- "(^|;)\\s*(height|aspect-ratio)\\s*:"
SITE_QA_RULE_RE        <- "\\.tn-map\\s*\\{"
# pz1: the bytes of the map files of each page, raw and as gzip (an estimate
# of the download; report only, no limit; hs1 of task 20.1), and the limit
# of a published GitHub Pages site (1 GB) for _site/.
SITE_QA_MAX_SITE_BYTES <- 1e9

# ---- Stage 4: the reference list and the draft notes (2026-12-04) -----------
# Task 21.5: rl2 (the author, 2026-12-04), with rg1, uv1 and rf1 (2026-12-01).
# STEP 18.1 of scripts/11 reads docs/references.md (a doc of the repository,
# not a data file) and writes the list of the Data page to
# site/<SITE_TABLE_DIR>/_<SITE_REFS_FILE>.md:
#   entry    = a paragraph that does not start with "#" or "*(" and that
#              holds a note "Verified <date>" or "Not verified" (task 21.5)
#   tag      = the first line of each entry, "<!-- ref: <type> -->"; the
#              type is a name of SITE_REFS_GROUPS, or SITE_REFS_DUP (the
#              list gives the work through another entry: each work once)
#   listed   = the verified entries with a type of SITE_REFS_GROUPS (uv1:
#              an entry that is not verified is not listed; the page gives
#              their count, the key refs.n_not_verified)
#   citation = the text before the first note "*(" of the entry (and before
#              a middle dot just before it), on one line; a web address
#              becomes a link
#   order    = the groups in the order of SITE_REFS_GROUPS (rg1); in each
#              group, the sort key of the citation in byte order (the marks
#              of Markdown removed, the letters of SITE_REFS_FOLD folded,
#              lower case)
SITE_REFS_SRC     <- here::here("docs", "references.md")
SITE_REFS_FILE    <- "references"       # site/tables/_references.md
SITE_REFS_PAGE    <- "data"
SITE_REFS_SECTION <- "references"       # the id of the section "References"
                                        # of the page (STEP 18.2, check n)
SITE_REFS_TAG_RE  <- "^<!-- ref: ([a-z]+) -->$"
SITE_REFS_DUP     <- "dup"
SITE_REFS_HEADING <- "###"              # the heading of a group
# rg1 and rf1 (the label of the forum group is the words of rf1). The labels
# are drafts of the chat (hd1 of task 21.1).
SITE_REFS_GROUPS <- c(
  paper    = "Papers, reports, books and pages of organizations",
  data     = "Data sets",
  software = "Software and documentation",
  news     = "News and web articles",
  forum    = paste("Forum posts and user answers (read for a process",
                   "choice; not a source of a result)"))
# The letters with a mark in the citations, and their plain letters (the sort
# key; a guard stops the run if the first 30 characters of a listed citation
# hold another non-ASCII character).
SITE_REFS_FOLD <- c(
  from = "\u00e1\u00e0\u00e2\u00e4\u00e3\u00e5\u00e9\u00e8\u00ea\u00eb\u00ed\u00ec\u00ee\u00ef\u00f3\u00f2\u00f4\u00f6\u00f5\u00f8\u00fa\u00f9\u00fb\u00fc\u00fd\u00f1\u00e7\u00c1\u00c9\u00cd\u00d3\u00d6\u00da\u00dc",
  to   = "aaaaaaeeeeiiiioooooouuuuyncAEIOOUU")
# dn1 of task 21.1 (task 21.6): STEP 18.2, check o, counts the notes of
# SITE_QA_NOTE_LABELS (the bold label of a note) on each rendered page. With
# SITE_QA_FINAL = FALSE the check gives the counts and passes; with TRUE a
# count above 0 fails. The author sets TRUE in Week 22, before the last
# deploy.
# (2026-12-05, task 22.2: TRUE — no note is left on the pages (STEP 18.2,
# check o, 0 and 0 on each page since task 21.3).)
SITE_QA_NOTE_LABELS <- c("Placeholder", "Draft (chat)")
SITE_QA_FINAL       <- TRUE

# ---- Convenience -----------------------------------------------------------
`%||%` <- function(a, b) if (is.null(a) || length(a) == 0) b else a
