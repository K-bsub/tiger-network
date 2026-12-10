# Handoff — India's Tiger Network

**What this is:** the rolling context document for this project. One chat
per week. At the **start** of a week's chat, attach this file with the other
docs so the assistant has the context. At the **end**, update "Current
state" and the weekly log, tick the week in `project-plan.md`, and commit
(`docs: update handoff after Week N`). This file is the memory between
chats — keep it true.

*(2026-10-25: written again, shorter, at the Week-14 close, at the author's
request. It holds what later weeks need. The history of Weeks 0–13 is in
git, in `docs/methodology.md` and in `docs/methodology-changelog-archive.md`.)*

---

## Fixed context (rarely changes)

- **Repo:** https://github.com/K-bsub/tiger-network  ·  local:
  `C:/Users/kiran/OneDrive/Documents/GitHub/tiger-network`
- **Site:** https://K-bsub.github.io/tiger-network/
- **Environment:** R 4.5.2, RStudio on Windows; `renv` for reproducibility.
  Quarto is **not** on the Windows PATH — render from R with
  `quarto::quarto_render("site", as_job = FALSE)`.
- **Analysis CRS:** EPSG:7755 (WGS 84 / India NSF LCC).
- **Scope (locked):** three tracks in priority order — (1) Growth, (2)
  Connectivity, (3) Habitat suitability (SDM, **not** occupancy) — plus the
  cross-cutting effort/observer-bias thread. Reserve-level, rolled up to
  landscape complex and state.
- **Fixed Decisions** (full text in `docs/methodology.md`; "post-result" =
  recorded after a result was seen, and the Decision says so):

  | D | Rule (short form) |
  |---|---|
  | 1 | Habitat suitability (SDM), not occupancy |
  | 2 | Unit = the reserve, rolled up to landscape complex and state |
  | 3 | CRS EPSG:7755 |
  | 4 | NTCA DSS KML for the geometry only; area and density from the NTCA census |
  | 5 | Target-group background = Mammalia (tiger excluded) |
  | 6 | Census series = within-reserve SECR 2014/2018/2022 only; 2006/2010 are context, not a baseline |
  | 7 | A missing (reserve, round) cell is `NA`; no imputation |
  | 8 | Reserve area = the NTCA-notified core + buffer total (ISFR 2021 Ch. 4 is a cross-check only) |
  | 9 | Real zeros: `change_abs` always valid; a ratio is `NA` with a flag only when the baseline is 0; a real 2022 zero is −100 % |
  | 10 | Covariate stack: a common NA mask (any band `NA` → all bands `NA`) |
  | 11–13 | gHM gap fill by a relevance rule; gHM closed; land cover from the unmasked tile cache; terrain from the raw DEM; 7 tile-corner no-class cells accepted (12 and 13 post-result) |
  | 14 | Resistance: set-B class values × (1 + 4 × gHM), cap 100; Sundarban water 10 (50 elsewhere); variant `noghm` |
  | 15 | Road barrier: motorway to secondary, value 30, maximum rule, `touches = TRUE`; variants `road15`, `road50` |
  | 16 | Water exempt from the gHM multiplier (post-result) |
  | 17 | Least-cost paths: pairs by allocation adjacency + gap ≤ 315 km; through-reserve rule P3; 16 neighbours with the crossed-cells knight rule; own engine, validated; edge to edge; contiguous = a shared footprint cell; Amrabad from the state split; Pilibhit and Dholpur-Karauli out (no polygon) |
  | 18 | Variant comparison: "material" if the 5 km route overlap < 0.5 or the rank change ≥ 0.25; "robust" if ≤ 20 % material and ρ ≥ 0.9 (the road value only if both road variants are) |
  | 19 | Network: each in-network pair is a link (cost = weight, no threshold); contiguous reserves merge (56 reserves → 47 nodes); betweenness normalised in the node's own set; `linchpin` = top 3 in the set with a value > 0; `isolated` = degree 0, `pendant` = degree 1; "robust" if the sets are the same, ρ ≥ 0.9 and linchpin retention ≥ 2/3 |
  | 20 | Road pinch points: crossings of the in-network paths with the D15 barrier cells; crossings ≤ 5 km apart = one site; a pinch point is a site on a bridge edge or a site that ≥ 2 edges use (tiers 1–3); "robust" if the site overlap ≥ 2/3; published as a 10 km grid cell + state + district; a network label, not the pinch point of circuit-theory mapping |
  | 21 | Occurrence cleaning: one rule of nine steps for the tiger and the background; the 1 km set (main) and the 5 km set; the obscured set (iNaturalist, uncertainty ≥ 25 km, with its 0.2° cell; never a 1 km presence); one presence per cell; the limits 25 and 80 cells (point 8); a dataset check by a word list; outcome `no_1km_model` (locked) |
  | 22 | Effort surfaces: effort, tiger records and city/town settlement; the 5 km sets; one unit per 1 km cell; quartic kernel of 20 km radius (σ 7,071 m), QA surfaces at 10 and 30 km; three time windows; the tiger surface is never published or committed; the published tiger product is the count by reserve (1 or 2 → `<3`) |
  | 23 | A `maxnet` model at the 0.2° grain on the obscured set; model cell = complete-case cover ≥ 50 %; the limits 25 and 80 presence cells; background = the clean iNaturalist Mammalia records (two parts), ≥ 10 × the presence cells; the Facebook dataset is a check (0 records); Gi* of the effort and of the tiger records (tiger Gi* never published); no ratio. Outcome `planned_model` (locked) |
  | 24 | Model settings: nine candidates summarised over the 1 km cells of a cell; no water cells in the terrain means, elevation floor 0 m; \|r\| > 0.7 removes the later candidate of a fixed order; AICc over `lq`/`lqh`/`lqph` × regmult 1–4 (fewest coefficients within ΔAICc 2); no bias covariate; presences added to the background; 2° blocks in 5 folds (Boyce, test AUC, OR10, AUCdiff; cloglog); gate: mean test Boyce ≤ 0 → no suitability map; reserve check (Week 15); two sensitivity runs; the model file under `data/processed/` |
  | 25 | Prediction and publication: the model file of 2026-10-25, cloglog with clamping; a cell with a covariate outside the training range is flagged, counted and hatched; five equal-count classes by rank (a tie to the lower cell id; class 5 = the top-20 % set of the sensitivity rule), no value in the legend; no published layer before the rule of the pending item "Published layers" (Week 18 in the Decision text; Week 19 since 2026-11-07); tier T1; two static figures, `fig_04` (classes) and `fig_05` (value, label "model output (cloglog), relative; not a probability of presence"); nine caption items; a reserve table (58 rows, no presence column); reserve check: a 1 km cell is inside if its centre is, a 1 km cell outside the model cells has no value and is counted; point 9 (task 15.2): r2 only if each count of the 2 × 2 table is 3 or more, and a QA stop on a reserve whose presence state the outputs show |
  | 26 | Gi\*: four Gi\* — `effort_inat` (the model background, before `maxnet` adds a presence cell) with `tiger_obscured`; `effort_all` (the clean background of all datasets) with `tiger_5km`; no comparison with Phase 1; the 6,969 model cells, value 0/1; a 50 km band on the sphere (Amendment 1), the cell itself included; a class only with 8 neighbours or more; QA bands queen and 75 km (descriptive); the exact p (hypergeometric, random relabelling); Benjamini–Hochberg, q = 0.05; `fig_06` = `effort_inat` (`effort_all`: table only, a reading); the tiger Gi\* never published: counts only (obscured set), and counts by landscape complex by rule L1 (5 km set); all years; own code. The tiger Gi\* cannot show a cold spot |
  | 27 | SDM-based resistance and circuit theory: input = the percentile rank of the cloglog value over the 6,969 model cells (the 32 hatched cells kept and counted); `main` R = 1 + 99 × (1 − x) and the variant `negexp8` (c = 8), range 1–100; a graph of the model cells only (8 neighbours; link = distance on the sphere × mean R; reserve cells by the centre rule); circuit theory (each reserve of a pair joined into one node; zero current in the two reserves of a pair) and least-cost paths on the same graph; own R code, checked by hand-made circuits and `gdistance`; phase 1 = the 106 pairs of D17, compared with the Stage-2 baseline paths by the D18 rule with d = 20 km ("agrees"/"differs"; the variant "robust"/"sensitive") and descriptive values; phase 2 = all 1,540 pairs on both surfaces, a check of the D17 pair rule ("agrees" if 2/3 or more of the D17 pairs are among the same number of lowest effective resistances); no layer; `fig_07` (the phase-1 current, P3a) and `fig_08` (the paths, plain background) |
  | 28 | Story site: seven pages (a page "Check" for Decision 27); interactive maps, and an interactive `fig_01`, where the rule of "Published layers" allows, with the PNG files as the record in the repository and as the stand-ins of the skeleton; tables of 60 rows or fewer on a page, longer tables as links; captions as page text with the numbers from `site/_variables.yml`; no R code in the pages (`scripts/11_build_site.R` copies the figures and writes the tables); deploy on each push of `site/**`; a publish check in code (STEPs 18.1–18.2); draft alt text |
  | 29 | Published layers: a map holds only the layers of its figure (A1); the reserve outlines and state lines as built (B1); the Stage-2 paths as built (1 km) with a maximum zoom — a reader can find a modelled crossing to about 1 km; the tables and hover texts stay at 10 km; policy §3 amended (P4a); `fig_03` nodes at the centroid, pinch points at the 10 km cell centre with the cell outline (N1; R13); the 0.2° cells from their corners — the suitability class and value (S3, Sf1), the effort Gi\* class (G2), the current class (C2); the SDM-based paths at 0.2° (Q2); the hatch as an outline and lines (H3; R11); labels and attribution in the map file, the caption items as page text (T2); a maximum zoom, a limit of the display only (Z2); no download (D1); a check of each coordinate of a map file, on the object and on the file (K1); the tiger Gi\* in no map file (Decision 26 point 7) |

  *(2026-12-01, task 21.1: row 29 completed from Decision 29 (its last
  words were missing), and rows 26–29 indented as rows 1–25, so that the
  four rows stay in the table.)*

## Ways of working (apply every chat)

- ASD-STE100 Simplified Technical English in all writing.
- No flattery; realistic assessment; surface discrepancies, never silently
  default.
- Decisions before code: raise open forks; Kiran makes the call.
- Deliver **full files**, not snippets. Present only changed files per turn.
- Work at the **file level** (Kiran applies edits and re-uploads corrected
  files; those are the source of truth). *(2026-11-07: from Week 16 the chat edits the
  docs and the scripts in the repository folder on the project machine.
  Kiran runs the scripts, makes the Decisions and commits.)*
- Pre-registration discipline: fix analytical rules as numbered Decisions
  before looking at results.
- Sensitive-data policy: no precise points published; continuous surfaces
  generalised to ≥ 1 km; gate publish exports through the assert functions.
  A modelled path or road crossing is given as a 10 km grid cell in every
  committed table, figure and caption (`assert_publishable_table()`); 1 km
  cells stay in gitignored layers.
  *(2026-11-26, Decision 29 P4a: the crossings and the pinch points stay
  at 10 km; the Stage-2 paths are also in the map files of the site, as
  built (1 km), with a maximum zoom.)*
- **Rule d1:** no data file with positions goes to a chat. Console text sent
  to a chat holds counts, names and statistics only. The chat tests its code
  on made-up records.
- The run on the project machine is the record. Kiran runs the script and
  sends the console text; the docs for a task are written only after that
  run confirms the result.
- The narrative is the author's. A chat does not write story text; a title
  or a caption from a chat is a draft and is marked as one.
- Before each deliverable, check the new text against the AI-word list.
- Take each figure from code or data, never from prose.
- Doc commits and site commits are separate from analysis commits
  (`analysis:` / `site:` / `docs:`).
- **Commit commands** (the author, 2026-11-07): with each commit (at a
  split point or at the end of a week), the chat gives the exact git
  commands — the files to add, the messages, the push, and the
  `git status --short` checks before and after.

---

## Current state  ·  **Week 22 (2026-12-05 to 2026-12-09): tasks 22.1–22.6 done (the author checks the status table of the Decisions); pushed and deployed (`35a4431`, `caad767`, `1a7c586`); pt1; cs1: `83759f0` adds `check-site.yml`, and its run passes on GitHub; next: tasks 22.7–22.9** · 2026-12-09

### Where the project is

- **Week 21 so far (2026-12-01; task 21.1; full record: the change log in
  `methodology.md`):**
  - Task 20.8 is done: the docs commit `ebd5f24` (2026-11-29), pushed by
    the author; no deploy. The working tree was clean on 2026-12-01.
  - The chat's read of the folder found five problems; each goes to a task
    (the author: "fix the problems in the appropriate Week 21 tasks"): the
    docs said that task 20.8 was open (task 21.1); the table of the
    Decisions of the Methods page has no row 29 and a short row 28 (task
    21.5); the table "Fixed Decisions" of this file had an incomplete row
    29 and no indent on rows 26–29 (fixed in task 21.1); the line of the
    Story page from the first commit has no draft mark (dn1; tasks 21.6 and
    21.7); the policy sentence "Bobcat-style finer publication…" (task
    21.5).
  - Task 21.1 (2026-12-01): the author's answer "or2, lp1, hd1, tc2, nw1,
    dn1, wk1" (each the chat's recommendation). In short:
    - or2: task 21.5 and the site part of task 21.6 first, in one render;
      then tasks 21.2–21.4, with one full run of the maps at the end of
      task 21.4; then tasks 21.7–21.9.
    - lp1: the Limitations are a section of the Methods page.
    - hd1: words for the headings of the figure and table sections
      (drafts of the chat; the author's edit in task 21.3).
    - tc2: a CSS rule in `site/_quarto.yml`: a paragraph or a list item is
      at most 60ch wide (about 78 characters). The chat's measure: a line
      holds 118–188 characters now, in a window of 1280–1920 px.
    - nw1: (i) a CSS rule so that code and links wrap (task 21.6; the
      chat's measure: each page then fits at 360 and 390 px); (ii)
      `MAP_MIN_ZOOM` 3.5 in the run of task 21.4 (an estimate; a browser
      check then); (iii) a legend that the reader can close: Week 22, or a
      line in the Limitations.
    - dn1: a check of STEP 18.2 counts the notes "Placeholder" (8 now) and
      "Draft (chat)" (9 now); it fails only with `SITE_QA_FINAL` = `TRUE`
      (Week 22). The change log of task 21.1 lists the drafts with no
      visible mark; task 21.7 ticks them.
    - wk1: all tasks stay in Week 21; the author decides again after task
      21.4 about task 21.7.
  - Task 21.5 (in progress, 2026-12-01): the author's answer "pd1, uv1,
    rf1, rg1, li1" (each the chat's recommendation). The Data page lists
    all entries of `references.md` that pass the check (uv1); the 8 forum
    posts and user answers are a group of their own (rf1); groups by type
    (rg1); a short Limitations section (li1). pd1: the policy sentence
    "Bobcat-style finer publication…" is deleted (it added no rule). The
    reference check, batch 1 (3 of the 29 sections): 16 entries verified,
    4 corrected (the 2022 census report; one entry for four rounds, now
    four; Singh & Sen 2015; two wrong co-authors of Harihar et al. 2017).
    Batch 2 (3 more sections, 2026-12-01): 23 entries verified, 4
    corrected (the pages of Sharma et al. 2009; the authors of the
    transboundary TAL report; the author and the date of the Down To Earth
    item; the year of Jan et al., 2000, also in Decision 18). No registry
    was open for a check of retraction notices (Crossref, PubMed).
    rc1 (the author, 2026-12-02): at the end of the check, the chat writes
    a short Crossref script for the DOIs; the author runs it once. Batch 3
    (2 more sections, 2026-12-02): 17 entries verified, 3 corrected (the
    authors of Johnsingh et al. 2009; the reason for the lost Kaziranga–
    Pakke connection in the note of the Qureshi et al. 2014 chapters; the
    tense of the News On Air note). A PubMed connector now gives the
    publication types: no retraction type for the 5 papers with a PMID.
    Batch 4 (the Week-12 section, 2026-12-02): 21 entries verified, 2
    corrected (the note of Kulkarni 2023, Deccan Herald; the date of
    Variyar 2023); Saxena & Habib 2022 not verified (the title and the
    volume were not seen; rc1 gives them). Batch 5 (Decisions 21–22,
    2026-12-02): 23 entries verified, no error; the `maxnet` note is
    updated (0.1.4 is in `renv.lock`, with the same default classes).
    Batch 6 (Decisions 23–24, 2026-12-02): 16 entries verified, no error;
    six DOIs added. Batch 7 (Decisions 25–26, 2026-12-02): 22 entries
    verified, 2 corrected (the address of the Bivand 2024 message; the
    source of the words on a negative MESS value in Elith et al. 2010).
    Batch 8 (task 16.4 and Decisions 27–28, 2026-12-02): 21 entries
    verified, 4 corrected (the source of the redundancy ratio in the review,
    now Dickson et al. 2019, and in McRae et al. 2008, with the two places
    in Decision 27; the version of `circuitscaper`; the title of the Posit
    thread); the USDA record 60335 not verified (its page refuses fetch
    tools).
    Batch 9 (Decision 29 and tasks 19.2–21.1, 2026-12-02): 21 entries
    verified, 1 corrected (the address of the Leaflet API reference: the
    page without a version is now Leaflet 2.0 beta).
    Batch 10 (Decisions 14, 15 and 11, 2026-12-03): 13 entries verified, 1
    corrected (the issue of Dutta T. et al. 2016); the source of the 21
    species in Decision 15 made exact. Batch 11 (data and packages,
    2026-12-03): 19 entries verified, 2 corrected (the title of Pebesma
    2018; the year of the DataMeet entry). The check is complete: 212
    verified, 23 corrected, 2 not verified. rc1 (2026-12-03,
    `scripts/check_dois.R`, cr1 and sc1): 87 of 89 DOIs resolve and agree
    with their entries; Saxena & Habib 2022 (*TRD*) verified; two
    correction notices (figures only); no retraction. Total: 213 verified,
    24 corrected, 1 not verified (USDA record 60335). The check of the
    data sources (2026-12-03): the GBIF downloads are CC BY-NC 4.0 (page
    and `data-sources.md` said CC BY or CC0); the terrain tiles ask for
    credit lines; `data-sources.md` corrected, the page follows.
  - lm1 and rl2 (the author, 2026-12-04; full record: the change log). The
    chat wrote the site edits of task 21.5 and the site part of task 21.6;
    no run yet. Methods: rows 28 and 29 (word for word from the table "Fixed
    Decisions" below) and a "Draft (chat)" Limitations section of 16 items
    (lm1). Data: the data-source lines of the check of 2026-12-03 and the
    section "References" with the generated list. rl2: STEP 18.1 reads
    `docs/references.md` and writes `site/tables/_references.md` (205 works
    in the chat's test; 1 entry not verified, not listed), with 11 guards;
    the first line of each entry is a tag `<!-- ref: <type> -->` (paper,
    data, software, news, forum, or dup). Task 21.6, site part: tc2 and nw1
    (i) (CSS in `_quarto.yml`), the headings of hd1 (drafts), dn1 (check o
    of STEP 18.2, `SITE_QA_FINAL` = `FALSE`) and the mark on the Story line.
    STEP 18.2 has a new check n (the reference list against
    `refs.n_listed`).
  - The run (the author, 2026-12-04): STEP 18.1 as in the chat's test (205
    works; 1 entry not verified); STEP 18.2, 79 of 79 (check n: 205 items;
    check o: 8 "Placeholder" and 16 "Draft (chat)"). The commits `0297ca0`
    (`analysis:`), `4e33b1b` (`docs:`) and `69865d7` (`site:`), pushed, so
    the site deploys. Task 21.5 is done. Task 21.6 stays open (nw1 (ii) in
    the run of task 21.4; the look on a phone).
  - 2026-12-05 (full record: the change log): the author's look at the
    deployed pages found the layout wrong — the column "D" of the table of
    the Decisions took half the width, and the text column (tc2) did not
    align with the notes and the headings. dc1 (a narrow column "D"; the
    table at the text width, a div `tn-text`), tb1 (one width, 38rem, for
    the paragraphs, the lists, the notes, the headings and the text tables)
    and hl2 (readable hover labels, `MAP_HOVER_LABELS`, with the QA reading
    a label back as its field). `MAP_MIN_ZOOM` is 3.5 (nw1 (ii)). The draft
    texts of tasks 21.2–21.4: `docs/week21-text-drafts.md` (not committed).
  - The full run (the author, 2026-12-05): the first run stopped at the
    hand-made case of STEP 19.2 (an error of the chat: a literal minimum
    zoom of 4 in two made-up maps; fixed). The second run: STEP 19.2 57 of
    57, STEP 20.4 201 of 201, `tbl_21` 258 of 258, STEP 18.2 79 of 79; each
    map at the zoom 3.5, with the hover labels.
  - The look on a phone (the author, 2026-12-05) and the changes (full
    record: the change log, "2026-12-05 (2)"): a button "Legend" on each
    map, with the legend hidden at the load in a frame narrower than 600 px
    (nw1 (iii)); the frame of a map 560 px high on a narrow screen; the
    legend of `fig_02` 300 px wide; the chart `fig_01` at 5.5 in with larger
    text and panels in proportion (ft1); opaque cells (`MAP_CELL_OPACITY` 1)
    against the lines on a phone; the map texts of part C; the draft texts
    on the pages (the author reads them after publishing). The legend item
    of the Limitations is deleted.
  - The full run passes (STEP 20.4 201 of 201, `tbl_21` 258 of 258, STEP
    18.2 79 of 79); the commits `1965763`, `090c28b` and `edd4ff8`, pushed.
    The author's look on a phone and a wide screen: "Yes, looks good now".
    Task 21.6 is done.
  - The author's edit (2026-12-05; full record: the change log, "2026-12-05
    (3)"): the author edited parts A and B of the drafts file; the chat put
    them on the pages and deleted the "Draft (chat)" notes (18 deleted, 2
    made into plain sentences with their links; the author deleted 3). A8,
    all six sentences: a new function `site_vars_text()` with 17 keys and
    their guards, from 4 committed tables. Points for the author: the
    grammar slip of A5, "modeled" and "modelled", four Decision references
    in the captions, the drafts file.
  - The author's answers (2026-12-05): "f1, s3, dr2, dd1", then "sp3" — the
    A5 sentence corrected; the US spelling "modeled" in the published texts
    of the pages, the maps, the five static PNG files (`fig_03`–`fig_05`,
    `fig_07`, `fig_08`) and `tbl_03_notes.md` (scripts/07, 09 and 10 and
    `pinch_table_note()` changed; an error of the chat: it did not name the
    PNG files and the note file when it offered s3); "(Decision 4)" deleted
    in the caption of `fig_04`; the drafts file deleted by the author. Then
    (the author: "all US spellings"): the US spelling in all published texts
    (the pages, the maps, the figures, the note file, the group label and
    one entry of the reference list); the names in the code and the docs
    keep the UK forms.
  - The full run (the author, 2026-12-05; full record: the change log,
    "2026-12-05 (3)"): scripts/07, 09 and 10, then scripts/11, scripts/12,
    the render, scripts/11. STEP 20.4 201 of 201; `tbl_21` 258 of 258; STEP
    18.2 80 of 80 (0 notes on each page). Only the expected files changed:
    no table of results, so scripts/07, 09 and 10 give the same results on a
    new run. Tasks 21.2, 21.3 and 21.4 are done.
  - The commits `cdee491`, `6749599` and `4495eb6`, pushed. The author's
    look at the deployed site: "Looks good. Proceed."
  - Task 21.7 (2026-12-05; full record: the change log, "2026-12-05 (4)"):
    the chat's check of the rendered pages (the structure, the frames, the
    links, the contrast of the text, a US spell check) found no failure. The
    author's answers "sk1, ft1, hv1, kb2": a link "Skip to the content"; the
    frame titles stay; a sentence and a Limitations item on what the
    keyboard can do; the chat's check with the keyboard only. That check
    found no visible outline on a map with the keyboard focus; the author's
    answer "fv1": an outline (`MAP_FOCUS_OUTLINE`) from `map_fit_js()`.
  - The run of task 21.7 passes (STEP 20.4 201 of 201, STEP 18.2 80 of 80);
    the commits `bd7ba0d`, `f6937f9`, `89652fc`, pushed. The author's
    keyboard check after the deploy: "Everything works as expected." Task
    21.7 is done. Task 21.8: the docs close of Week 21 and the Week-22 plan
    (2026-12-05 (5)).
  - Task 21.9: `76299a2`, pushed. Week 21 is complete.
  - Week 22 (2026-12-05; full record: the change log, "2026-12-05 (6)"):
    task 22.1, the author's answers "fr1, dl1, fw1, rd1, lc2" and "le1, ci1"
    — the final report as `docs/final-report.md`; the status table of the
    Decisions and the archive of the old change log; the future work in the
    report; a short README; MIT for the code and CC BY-NC 4.0 for the text,
    the tables and the figures; a manual GitHub Action for the site part of
    a clean clone; the map files stored with their line ends (a finding of
    the chat: since Week 19 the map files on GitHub Pages had LF, the QA
    files CR LF). Task 22.2: `SITE_QA_FINAL` = `TRUE`.
  - The commits `b9aea77`, `0e253e8`, `43f3583`, pushed (2026-12-05). The
    Action `check-site.yml` passes on GitHub (the author, 2026-12-07: "It
    worked."); task 22.6 is done in this form *(2026-12-09: wrong — the
    Action did not run; see below)*. Task 22.3: the chat's draft
    of `docs/final-report.md` (2026-12-07; full record: the change log).
  - 2026-12-08 (full record: the change log, "2026-12-08"): task 22.3 is
    done (the author's edit: the draft note removed); the link from the
    Story page to the report; task 22.4 (dl1): the status table of
    Decisions 1–29 (the chat's read; the author checks it) and the change
    log of Weeks 14–17 in the archive; task 22.5: the chat's drafts of
    `README.md`, `LICENSE` (MIT) and `LICENSE-CONTENT.md` (CC BY-NC 4.0).
    A finding: `check-site.yml` is not in the local clone (probably a
    commit on GitHub only): `git fetch` and `git pull --ff-only` before the
    next push. *(2026-12-09: wrong — see below.)*
  - 2026-12-09 (full record: the change log, "2026-12-09"): the run passes
    (STEP 18.2 80 of 80); the commits `35a4431` (`site:`), `caad767`
    (`analysis:`) and `1a7c586` (`docs:`), pushed; the deploy passes and the
    live Story page has the link to the report. pt1: the drawn texts of the
    PNG files stay. **A correction:** the Action `check-site.yml` did not
    run on GitHub — no commit holds the file, the run list has no run of
    it, and the workflow list has only `publish.yml` and the Pages build.
    The chat recorded "passes" from "It worked." without a check (an error
    of the chat). Task 22.6 is open. Wrong now: row 22.6 of the plan (fixed
    in the docs), the report row "Analysis fully reproducible from a clean
    clone" and the README lines on `check-site.yml` (the author's choice,
    cs).
  - cs1 (2026-12-09 (2)): `83759f0` adds `check-site.yml` (the draft,
    unchanged), pushed; run 48472154044 passes on `main` at `83759f0`, with
    all 11 steps (the chat's read of the run list). Task 22.6 is done. The
    date of the report row is now 2026-12-09.
  - **Next:** task 22.7 (the author's look at each page, on a phone and on
    a wide screen; the milestone "Site published"); the author's check of
    the status table (task 22.4); tasks 22.8 and 22.9.
- **Week 20 (2026-11-28 to 2026-11-29; tasks 20.1–20.7; full
  record: the change log in `methodology.md`):**
  - Task 19.6 is done (the author, 2026-11-27) in two commits, not three:
    `cf1bf3d` (the analysis files of tasks 19.3–19.4, with a `docs:`
    message) and `2717e71` ("Week 19": the docs and the site files);
    pushed. The Action deployed the Growth page with the interactive
    `fig_01` and `fig_02` (`gh-pages` `a038a41`). The history does not
    change; the change log of task 20.1 is the record.
  - Task 20.1: the process choices of the maps of `fig_03`–`fig_08` —
    wk1, sp1, ro1, oh1, hf1, tx1, ec1, lg2, mk1, pm1, lc2, pn1, rn1, cc1,
    rg1, kp1, fh1, hs1 (each as the chat recommended). In short:
    - STEPs 20.1–20.3 write the maps (`fig_03`; `fig_04`–`fig_06`;
      `fig_07` and `fig_08`); STEP 20.4 is their QA by the second path. It
      gets the checks of each map in the task that writes the map, and it
      writes `tbl_21_map_qa.csv` with the rows of STEP 19.2.
    - The reserve outlines from `boundary_reserves_all_7755.gpkg`; a
      legend of own HTML with SVG symbols in each new map; circle markers
      and one mark for each 10 km cell in `fig_03`; check boxes for the
      lines and the marks; map panes in the draw order of the PNG files;
      a read list for each map; a list of allowed points for each call
      (K1).
    - The effort caveat in the legend of `fig_04`–`fig_08`, and the
      census caveat in the map of `fig_02` (a change of a built file);
      the CSS rule of the frames in `site/_quarto.yml`.
  - Found in task 20.1: the K1 functions of Week 19 do not read the
    points of a marker layer (see "Known gotchas"). `fig_02` has no
    marker, so its result stands.
  - Task 20.2 (two runs on the project machine): STEP 20.1 of
    `scripts/12` writes `fig_03_reserve_network.html` (4,565,569 bytes;
    56 reserves, 47 node marks with 12 rings, 73 edge paths with 13
    bridge links, 200 pinch points in 194 cells of 10 km); STEP 20.4 checks
    it by the second path (48 of 48) and writes `tbl_21` (104 of 104);
    STEP 18.2 58 of 58. K1 reads the marker points by pane (kp1). The map
    of `fig_02` has the line of its census caveat (ec1; written again).
    The Connectivity page has the frame of `fig_03` with a draft caption
    and description; the CSS rule of the frames is in `_quarto.yml`.
    - The author's choices after the first run: so1, cf2 with fo1, oh2,
      cv1, rd1. The reserves of `fig_03` have the fill of the PNG file
      (`FIG_RESERVE_FILL`, 0.9 opacity) and the hover on their whole area
      (this changes cc1 and oh1 for `fig_03`); the sources line stays that
      of the PNG file; the caveat text of `fig_02` stays; rg1 is
      `map_reader()`.
    - Committed and pushed by the author (`ddef281`, `cf30d99`,
      `32c0697`).
  - Task 20.3 (one run on the project machine, 2026-11-29): STEP 20.2 of
    `scripts/12` writes `fig_04_suitability_classes.html` (7,097,501
    bytes), `fig_05_suitability_value.html` (7,100,701 bytes) and
    `fig_06_effort_gistar.html` (5,731,813 bytes): the 6,969 model cells
    from their corners (Sf1) with the class, the value or the Gi* class;
    the 32 hatched cells (96 hatch lines); the reserve outlines (cc1). STEP
    20.4 checks them by the second path (132 of 132 with `fig_03`; `tbl_21`
    188 of 188); STEP 18.2 59 of 59. The Habitat page shows the three maps
    in frames (19.9 MB in all) with draft captions and descriptions.
    - The author's choices before the code: co1 (the cells at 0.9
      opacity), ca1 (`SDM_CELL_AREA_KM2`, checked by STEP 20.2), sr1 (the
      sources line of the PNG file and the outlines and state lines).
      wk1 (after the run): task 20.4 stays in Week 20.
    - Committed and pushed by the author (`a11abf0`, `4ae8789`,
      `1292ba0`).
  - Task 20.4 (one run on the project machine, 2026-11-29): STEP 20.3 of
    `scripts/12` writes `fig_07_sdm_current.html` (6,469,605 bytes; the
    6,969 model cells in five classes of the current by rank, no value;
    the 97 Stage-2 paths at 1 km on a casing; the hatch) and
    `fig_08_sdm_paths.html` (4,375,441 bytes; the 94 paths of the main
    surface through the cell centres, Q2; the 97 Stage-2 paths as grey
    dashes; the hatch). STEP 20.4 checks them by the second path (196 of
    196 with `fig_03`–`fig_06`; `tbl_21` 252 of 252); STEP 18.2 60 of 60.
    The Check page shows the two maps in frames (10.8 MB in all) with
    draft captions and descriptions; no page has an image now.
    - The author's choice before the code: nz1 (the count of the cells
      with no current comes from the text "13 cells" of a row of
      `tbl_19_sdmres_qa.csv`; STEP 20.3 checks it against the current
      file).
    - im1 (the chat's change, stated before the run): the first check of
      `b images` of STEP 18.2 asked for more than 0 images; now the count
      of the images is the count of the figures that are not maps (0).
      The author can still choose to remove the check.
    - Committed and pushed by the author (`9bd9b8d`, `e221c21`,
      `51ecc50`).
  - Task 20.5 (one run on the project machine, 2026-11-29): the checks
    across the map files. STEP 20.4 counts R13: 170 of the 200 pinch-point
    marks of `fig_03` are more than 0.5 km from the nearest drawn edge
    path of their links (30 at 0.5 km or less, 50 at 0.5–2 km, 115 at 2–5
    km, 5 above 5 km; the maximum 6.52 km); no mark moves. STEP 18.2 gives
    the bytes of the map files of each page (raw; gzip): Growth 4.23 MB
    (1.06), Connectivity 4.57 MB (1.09), Habitat 19.93 MB (3.25), Check
    10.85 MB (2.29); `_site/` 42.1 MB, below the 1 GB limit. Check b also
    checks the class, the lazy load and the CSS rule of the frames. STEP
    20.4 201 of 201 (`tbl_21` 257 of 257); STEP 18.2 72 of 72.
    - The author's choices before the code: r1, ro1, pz1, fa1 (each the
      chat's recommendation).
    - The chat's browser test (made-up layers, no tiles): each legend fits
      in its frame; on a narrow screen the legend and the sources line
      cover about half of a map.
    - Committed and pushed by the author (`9c12e6d`, `7bd7bd4`).
  - Task 20.6 (one run on the project machine, 2026-11-29): ly1 —
    `grid: body-width: 1200px` in `site/_quarto.yml`, so the body and the
    map frames grow with a wide window (989 px at 1280, 1,149 px at 1440,
    1,295 px at 1920; the empty area at the left is 26 px up to 1440 px);
    cw1 — the frame of `fig_01` is at most 900 px wide; ph1 — the
    placeholder notes say Week 21; nl0 — the narrow screen goes to the
    Week-21 plan. The CSS rule of the frames was done in task 20.2 (fh1).
    STEP 18.2 72 of 72.
    - The author's choices: ly1, ph1, nl0, cw1 (each the chat's
      recommendation).
    - Committed and pushed by the author (`7d1655b`, `0d81d33`,
      `89519fc`); the push deployed the site.
  - Task 20.7 (2026-11-29): the docs of Week 20 checked against the code
    and the runs; the Week-21 plan in `project-plan.md` (a draft); the
    Week-21 entry point and the Week-20 log entry here; `README.md`;
    `references.md`.
  - **Next: task 20.8** — the commit of the docs of task 20.7 and the push
    (by the author). Then Week 21, task 21.1.
    *(2026-12-01: done — `ebd5f24`, pushed; no deploy. Task 21.1 is done:
    see "Week 21 so far".)*
- **Week 19 so far (2026-11-26 to 2026-11-27; tasks 19.1–19.5; full record:
  Decision 29 and the change log in `methodology.md`):**
  - Task 18.8 is done: the docs commit `3bac6f1` (2026-11-21), pushed.
    The tick of task 18.8 in `project-plan.md` is its own commit
    (`ac2f48a`, by the author). The docs of task 19.1: `7cae6de`.
  - Task 19.1: **Decision 29** (the published layers) — A1, B1, P4 with
    P4a, N1, S3 with Sf1, G2, C2, Q2, H3, T2, Z2, D1, K1; the readings R11
    and R13 (as read for P4); R12 does not apply with P4. Not the chat's
    recommendation: B1 (B2), P4 with P4a (P2), H3 (H1). It closes the
    pending item "Published layers".
  - **P4a:** the Stage-2 paths go into the map files as built (1 km), with
    a maximum zoom. A reader with a road layer can find a modelled
    crossing to about 1 km; the tables and the hover texts stay at 10 km.
    `sensitive-data-policy.md` §3 is amended (Decision 29 point 3).
  - The other points: a map holds only the layers of its figure (A1); the
    reserve outlines as built (B1); the 0.2° cells from their corners,
    with the class (and the value for the suitability; S3, G2, C2); the
    SDM-based paths at 0.2° (Q2); the hatch as an outline and lines (H3);
    the labels and an attribution line in each map file (T2); a maximum
    zoom (Z2); no download (D1); a check of each coordinate of a map file,
    on the object and on the file (K1).
  - Task 19.2: the process choices of the maps and the chart — mt1, ch1,
    bm1, zm1, sc1, nm1, lv1, fg1, fr1, hv1, rd1, ht1, sz1, vy1, ck1, rv1,
    ts1 (each as recommended). In short: `leaflet` maps and a `ggiraph`
    chart, saved as self-contained files in `site/widgets/<PNG stem>.html`
    by a new script `scripts/12_build_maps.R` (with
    `R/00_functions_map.R`; `MAP_*`; QA table `tbl_21_map_qa.csv`); the
    ESRI Light Gray Canvas; a maximum zoom of 10 (`fig_02`, `fig_03`) or 9
    (`fig_04`–`fig_08`); coordinates to 5 decimals; a limit of 10 MB a
    file; a frame on the page with a link to the PNG; `site/_variables.yml`
    from `scripts/11`; a list `SITE_MAPS` in place of
    `SITE_ALLOW_WIDGETS`. **Run order:** `scripts/11`, `scripts/12`, the
    render, `scripts/11` again. Full list: the change log of task 19.2.
  - Task 19.3 (2026-11-26): STEP 19.1 of `scripts/12` — the interactive
    `fig_01` (a `ggiraph` chart; 48 bars; 207,062 bytes) and `fig_02` (a
    `leaflet` map; 56 reserves with a polygon; 3 round buttons, 2022
    first); the frames, the draft captions and the draft descriptions of
    the Growth page; `site/_variables.yml` (the numbers and two lists of
    names of the captions). The author's choices: fn1 (no font file in
    the chart file), qw1 (a temporary guard on STEP 18.2; removed in task
    19.4), mb1 with t2a (no text box in the map; the title is the heading
    of the legend; the sources are in the attribution line, T2), mp1 (the
    first view keeps the reserves free of the controls; the frame is 780
    px tall on a narrow screen), fs2 (the outlines once in the file; the
    buttons change the colours and the hover texts; it changes fg1).
    `fig_02`: 4,026,202 bytes (9,660,415 bytes before fs2).
  - Task 19.4 (2026-11-27): STEP 19.2 of `scripts/12` — K1 (ii), the
    check of each saved file by a second path: 52 of 52
    (`tbl_21_map_qa.csv`; 164,389 points of `fig_02`, each a vertex of the
    two layers). STEP 18.2: the checks b, c, f, g and i for the frames
    and the map files, and a new check l (`tbl_21` passes and holds the
    MD5 of each map file on the site): 57 of 57. `SITE_ALLOW_WIDGETS` and
    `SITE_QA_WIDGETS` are removed.
  - Task 19.5 (2026-11-27): the docs of tasks 19.3–19.5 and the Week-20
    plan.
  - **Next: task 19.6** — the commits (`analysis:`, `site:` and `docs:`
    separate) and the push, by the author. The push deploys the Growth
    page with the two interactive figures. Nothing under `data/` may be
    staged.
    *(2026-11-28: done on 2026-11-27 — `cf1bf3d`, `2717e71`; see "Week
    20 so far".)*
- **Week 18 in short (2026-11-21; tasks 18.1–18.7; full record: Decision
  28 and the change log in `methodology.md`):**
  - Task 18.1: the four open items — the author's choices a1, b1, c3, d1
    (each as the chat recommended). (a) No near-tie at 12 significant
    digits in `tbl_12_lcp_variant_comparison.csv` (the chat's read-only
    check; no rank, flag or label changes; none in `tbl_13` and `tbl_17`
    either). (b) The `I()` edit. (c) The "Sources" line of `fig_07` and
    `fig_08` names the three Stage-2 inputs; the text of the "Sources"
    lines goes with the captions. (d) The six polygon overlaps stay a
    limitation (all six are contiguous pairs of Decision 17).
  - Task 18.2: `scripts/03` reads the census text in `I()` (line 107);
    the author's console check: the same table, no warning. Split point
    `eb9557d`, `b6ce1a6`.
  - Task 18.3: **Decision 28** (the form of the story site) — a3 with t1
    and m1; b3 with P1, S1 and n2; c1; d1; e1; f2; the readings R7–R10
    (a3 and d1 are not the chat's recommendation). Seven pages (a page
    "Check" for Decision 27); interactive maps, and `fig_01` as an
    interactive chart, where the rule of "Published layers" allows; the
    PNG files stay the record in the repository and are the stand-ins of
    the skeleton; captions as page text with the numbers from
    `site/_variables.yml`; no R code in the pages (a site script copies
    the files); deploy on each push of `site/**`; a publish check in code;
    draft alt text.
  - Task 18.4: the process choices s1, f1, n1, p1, l1, w2, d1, t1, m1,
    r1, h1 (each as recommended).
  - Task 18.5: the `SITE_*` block, `R/00_functions_site.R`,
    `scripts/11_build_site.R` STEP 18.1 and the seven pages; the run and
    the render (Quarto 1.10.18) on the project machine; the author saw each
    page with its outputs.
  - Task 18.6: q1, x1, c1, v1 (as recommended); STEP 18.2, the QA of the
    render: 45 of 45 (`tbl_20_site_qa.csv`); `publish.yml` pins Quarto
    1.10.18 (the author's edit by hand: the chat cannot write
    `.github/workflows/`).
  - Commits by the author: `90ac814` (`analysis:`) and `c908447`
    (`site:`), pushed; the Action ran green and deployed the skeleton
    (https://K-bsub.github.io/tiger-network/).
  - Task 18.7: the docs close and the Week-19 plan; the author's answer
    **W19a**: Stage 4 moves by one week (Weeks 18–22).
  - Next (as of 2026-11-21): the docs commit (task 18.8); then Week 19,
    task 19.1 — Decision 29 (the pending item "Published layers").
    *(2026-11-26: both done — `3bac6f1`; Decision 29.)*
- **Week 17 in short (2026-11-14 to 2026-11-15; tasks 17.1–17.7; full
  record: Decision 27 and the change log in `methodology.md`):**
  - A text fix before Week 17: the headers of the two one-time scripts
    (kept in git) and three stale "Week 18" statements (commits
    `e2cc37c`, `e207687`).
  - Task 17.1: **Decision 27** — a2 with k1, b3, c1, d3 with t1 (reading
    R1), e1 and e3 in two phases (reading R2), f1, g3 with F2, h1; the
    sub-forks P1b (the chat's reading: phase 2 on both surfaces), P2c, Z1
    and P3a. Not the chat's recommendation: e1 and e3 (the chat: e1), g3
    (g2), P1b (P1a), F2 (F1).
  - Task 17.2 (each as the chat recommended): s1
    `scripts/10_check_sdm_connectivity.R`; f1 `R/00_functions_circuit.R`;
    n1 the names (`tbl_19_sdmres_*`, `fig_07_sdm_current.png`,
    `fig_08_sdm_paths.png`, the layers under `data/processed/`); w1
    `RUN_PHASE2`; p1 no new package (`Matrix` into the `scripts/00a` list
    with the first code); h1 the hand-made cases first.
  - The `SDMRES_*` block in `R/00_config.R` (the split-point commits
    `977d128`, `0fc73be`).
  - Task 17.3: `scripts/10_check_sdm_connectivity.R` (header, guards,
    `RUN_PHASE2`, STEP 17.1) and `R/00_functions_circuit.R`. Run on
    2026-11-14: 49 guards; hand-made case 20 of 20; the two surfaces
    (6,969 cells each); the graph of the model cells has 26,844 links and
    5 connected sets (6,958 cells and 4 small sets of 11 cells; no reserve
    in them); each reserve has 2 to 17 model cells; 34 model cells belong
    to two or more reserves; of the 97 pairs that are not contiguous in
    Decision 17, 3 are contiguous at 0.2° and none has no path: 94 to
    compare. `tbl_19_sdmres_surface.csv`.
  - Task 17.4: STEP 17.2 and the circuit functions (commits by the
    author). Run on 2026-11-14: the checks of point 5 (22 of 22;
    `gdistance` 3 of 3, 1.7e-15); 94 pairs on each surface, each with its
    checks; `main`: effective resistance median 166.1 resistance-km,
    redundancy median 12.32, path length median 140.8 km (up to 607.5);
    `negexp8`: 12.55, 13.79 and 132.3 km (up to 1,050); 2 paths cross the
    same 1 hatched cell; 6,956 cells carry current. The paths
    (`lcp_sdm_network_7755.gpkg`), the currents and
    `tbl_19_sdmres_pairs.csv`. `Matrix` is in the `scripts/00a` list.
  - Task 17.5: the process choices (each as the chat recommended): TB1
    (a sixth slug, `sdmres_compare_summary`), CC1, FC1, PL1 (inferno),
    L7a, L8a, FR1 (`fig_frame_paths()` in `R/00_functions_fig.R`), SZ1;
    the readings R3 and R4; the text fixes D1 and D2 of Decision 27.
    STEP 17.3, run on 2026-11-14 (the first run stopped at a test that
    `ggplot2` 4.0 broke; fixed): `main` against the Stage-2 baseline
    paths **"differs"** (46 of 94 pairs material; ρ 0.758; median route
    overlap 0.711); `negexp8` against `main` **"sensitive"** (29 of 94;
    ρ 0.887). Descriptive: the ρ of the effective resistance and the
    Stage-2 cost 0.570 (partial, given the gap, 0.346); the median share
    of a Stage-2 path inside the top 20 % cells by current 0.937 (LS1:
    partly a result of the method; a line in the Limitations).
    `tbl_19_sdmres_compare.csv`, `tbl_19_sdmres_compare_summary.csv`,
    `fig_07_sdm_current.png`, `fig_08_sdm_paths.png`.
  - Task 17.6: the process choices QS1, QE1, QP1, QO1, QT1, QF (each as
    the chat recommended). STEP 17.4, a second path for each result of
    phase 1 (own conjugate-gradient solve, own least-cost search, overlaps
    by points; `circ_qa_*`). The first run failed 4 of 191 checks: two SDM
    path costs equal but for the last bits were ranked as two values; the
    author chose **NT1** (ranks and ρ of point 7 on the values rounded to
    12 significant digits, `SDMRES_RANK_SIGNIF`). STEP 17.3 ran again (6
    rows of `tbl_19_sdmres_compare.csv` and the two ρ changed; the labels,
    the counts and the figures did not). Then 196 of 196.
    `tbl_19_sdmres_qa.csv`.
  - Task 17.6b: the author's answer "R5, R6 confirmed; F2a, T2a, Q2a,
    new QA slug" and RS2 (`RUN_PHASE2 = TRUE` stays in the committed
    script). STEP 17.5, phase 2
    (2.6 min on the project machine): the 1,540 pairs of the 56 reserves
    (12 contiguous at 0.2°, 1,528 solved on each surface). Point 8 on
    `main` **"differs"**: 51 of the 106 pairs of Decision 17 are among
    the 106 pairs with the lowest effective resistance (share 0.481; the
    12 contiguous pairs are among them); `negexp8` 0.575 (no label); for
    2 of the 56 reserves the partner of lowest effective resistance is
    not a pair of Decision 17 (each surface). Path length median 1,418 km
    (`main`). QA 62 of 62 (the pairs of Decision 17 = phase 1; the second
    engine of STEP 17.4 on 100 other pairs on each surface; point 8
    again). `tbl_19_sdmres_phase2.csv`, `tbl_19_sdmres_phase2_summary.csv`,
    `tbl_19_sdmres_phase2_qa.csv`.
  - Task 17.7: the docs of the Week-17 close (§5.3–5.4, ten items in
    the Limitations, `proposal.md` §8, `README.md`, this file) and the
    Week-18 plan. The author's answer "W1 + W2"; the chat's reading:
    Week 18 holds both, the open items first, then the site skeleton.
    The commit is task 17.8 *(2026-11-21: done on 2026-11-15 —
    `0ee2243`, pushed)*.
- **Week 19 plan** (the author's answer W19a of task 18.7): Stage 4 moves
  by one week (Weeks 18–22). Week 19 — Decision 29 (the published
  layers), the tool of the maps and the chart, the interactive `fig_01`
  and `fig_02`, the QA of the map files; Week 20 — the interactive maps
  that Decision 29 allows (`fig_03`–`fig_08`) and the layout item; Week
  21 — the author's text, the captions, the alt text, the references;
  Week 22 — publish and docs close. The draft task breakdown is in
  `project-plan.md` → "Week 19 — task breakdown".
- **Week 18 plan** (the author's answer "W1 + W2" of task 17.7; done):
  the four open analysis items first, then Decision 28 and the site
  skeleton.
- **Week 17 plan** (the author's choice R4 of task 16.6; done): a
  resistance surface from the suitability and a circuit-theory check
  against the Stage-2 paths. Stage 4 moved to Weeks 18–21.
- **Week 16 in short (2026-11-07; full record: Decision 26 and the change
  log in `methodology.md`):** Week 15 is committed and pushed
  (`7ae300a`; one commit, not the planned `analysis:` and `docs:` pair;
  nothing under `data/`). Task 16.1: **Decision 26** (the Gi\* settings) —
  x1, a3, b1 with C1-2, c1, d1 (k1, q2), e1, m1, f1, s2 with L1 and S-a,
  w1, g1; h1 and h2. a3, s2 and C1-2 are not the chat's recommendation.
  With C1-2, `effort_all` goes into the table only, with no figure (the
  chat's reading). `data/README.md` written again. A config block
  `GISTAR_*`. Task 16.2: the process choices (s1, f1, p1, r2, n1, t1,
  g1, z1, c1, h1, k1, d1, q1; each as the chat recommended) and
  **Amendment 1 of Decision 26** (A1): the distance between cells is on
  the sphere (haversine), not in EPSG:7755 — an error of the chat, found
  in task 16.2. Task 16.3: STEP 16.1, run on 2026-11-07 — the four Gi\*
  at 50 km: `effort_inat` 654 `hot` and `effort_all` 559 `hot`, no `cold`
  cell; `tiger_obscured` 200 `hot` (85 also `hot` in `effort_inat`);
  `tiger_5km` 52 `hot` (20 also `hot` in `effort_all`); `tbl_18_gistar.csv`
  (92 rows); committed (`b217a6f`, `464245e`). The author confirmed the
  three readings of task 16.3 and chose k-a (caption item 4 of `fig_06`
  states that no cell is `cold` at 50 km). Task 16.4: STEP 16.2, run on
  2026-11-07 — `fig_04` (the five classes), `fig_05` (the model output)
  and `fig_06` (the `effort_inat` Gi\*), 2,200 × 2,120 pixels each, with
  caption drafts. The author: "Looks good" (the chat's reading: the
  readings and the start values stay; the captions stay drafts). Task
  16.5: STEP 16.3, the QA, run on 2026-11-07 — 113 of 113 (a second path
  for the inputs, the neighbours, the Gi\* and each row of
  `tbl_18_gistar.csv`; the permutation check; the read record and the
  code of STEP 16.2); `tbl_18_gistar_qa.csv`. Task 16.6: the docs of the
  Stage-3 close and the Week-17 plan; the author's choices R4 and S1 (the
  `scripts/00a` list follows the code).
- **Stage 1 (Growth):** complete in Week 7. **Stage 2 (Connectivity):**
  complete in Week 12. **Stage 3 (Habitat suitability):** Weeks 13 and 14
  complete and committed (Week 14: `30a512d`, "Week 14 complete"); **Week
  15 complete (2026-11-01)**. Week 15 was committed on 2026-11-01
  (`7ae300a`). **Week 16 complete (2026-11-07): Stage 3 complete.**
  **Stage 4 (the story site; Weeks 18–22 since W19a):** Week 18 complete
  (2026-11-21) — the skeleton is live. Week 19 complete
  (2026-11-27; tasks 19.1–19.6): the interactive `fig_01` and `fig_02`
  are live. Week 20 done to task 20.7 (2026-11-28 to 2026-11-29): each of
  the eight figures is an interactive map or chart on the site; tasks
  20.1–20.6 are committed and pushed; task 20.8 commits the docs.
  *(2026-12-01: Week 20 complete — the docs commit `ebd5f24`. Week 21:
  task 21.1 done.)*
- **Week 15 in short** (full record: Decision 25 and the change log in
  `methodology.md`):
  - **Decision 25** (task 15.1): the prediction and its published form,
    before any prediction file — a1, b2, c1 with n5, d1, e1, f3 (two
    figures; not the chat's recommendation), t1, h1 (a reading of Decision
    24 point 9). **Point 9** (task 15.2, before any result): y1 (r2 only if
    each count of the 2 × 2 table is 3 or more) and z1 (a QA stop on a
    reserve whose presence state the outputs show).
  - **Process choices** (task 15.2): w1 (`RUN_FIT`), l1, n1, c1, t1, k1,
    e1, p1, q1 — all as the chat recommended. Task 15.5: an information
    count of the hatched valued cells (the author). Task 15.6: m1 (no note
    on it in `tbl_17` or a caption).
  - **STEP 15.1** (task 15.3): the gate is open (mean test Boyce 0.668);
    6,969 model cells, cloglog 2.1e−13 to 0.9998 (median 0.290); classes of
    1,394 (5 to 2) and 1,393 (1) cells; class 5 from 0.604; 32 cells outside
    the training range.
  - **STEP 15.2** (task 15.4): 56 of 58 reserves with a value; **r1: ρ =
    0.379, n = 51, p = 0.006 → "agrees"**; r2 not published (55 of 56
    valued reserves are above the median); z1 0; 1,564 1 km cells with no
    value in 6 reserves at the coast or the border.
  - **STEP 15.3** (task 15.5): QA 84 of 84. One reserve value (Mukundara
    Hills) uses 19 of 316 cells outside the range; the Sundarbans (the
    highest reserve value) uses none.
  - **Docs close** (task 15.6): §5.4, Limitations, `proposal.md` §8 (a
    dated note), `README.md`, this file, the Week-16 plan.
- **Week 14 in short:** Decision 23 (a model at the 0.2° grain; the count:
  104 presence cells, 1,486 background cells → `planned_model`); Decision
  24 (the settings); the fit (6 of 9 covariates; `lq`, regmult 1; mean
  test Boyce 0.668 over 5 folds of 2° blocks; both sensitivity runs
  robust); QA 133 of 133.
- **`scripts/09_model_suitability.R`:** STEPs 14.1–16.3 (STEP 16.1 since task
  16.3; it reads the two GBIF zip files, r2 of task 16.2; STEP 16.2 draws
  `fig_04`–`fig_06`; STEP 16.3 is the QA). `RUN_GRID`,
  `RUN_COVARIATES` and `RUN_FIT` are `FALSE`: STEP 14.2 is skipped, and the
  later STEPs read the model file of the record (`SDM_PRED_MODEL_FILE`).
  Each run writes the tables of STEPs 14.1, 14.3, 15.1–15.3 and 16.1–16.3
  and the three figures again (the same values). STEPs 16.1–16.3 take
  about 0.5 minutes on the project machine.
- **`renv.lock`:** no change in Week 15 (`maxnet` 0.1.4, `glmnet` 5.0
  since task 14.5). *(2026-11-07, Decision 26 g1: own code for the Gi\*;
  no new package.)* No change in Week 16 (`ggplot2` 4.0.3, `viridisLite`
  0.4.2 and `codetools` were in it). *(2026-11-07, S1 of task 16.6: the
  `scripts/00a` list follows the code; `sfdep`, `spatstat.*` and
  `predicts` are out of it.)*

### Week-22 entry point

*(Written 2026-12-05 at the Week-21 docs close (task 21.8). Read the Week-22
plan in `project-plan.md` first. The Week-21 entry point is in git
history.)*

- **Done: Week 21, tasks 21.1–21.8** (2026-12-01 to 2026-12-05). Task 21.9:
  the commit of the docs of task 21.8 and the push, by the author (no file
  of `site/` changes, so no deploy). Nothing under `data/` may be staged.
- **Task 22.1 — the process choices:** the form and the place of the final
  report; the close of the decision log; the list of the future work; the
  form of the README; a license for the repository; a check from a clean
  clone. Then 22.2 (`SITE_QA_FINAL` = `TRUE` and the full run), 22.3 (the
  final report), 22.4 (the decision log), 22.5 (the README), 22.6 (the clean
  clone, if chosen), 22.7 (the last deploy and the author's look), 22.8 (the
  docs close), 22.9 (commit).
- **Read before Week 22:** the Week-22 plan and pitfalls in
  `project-plan.md`; "Results by stage" below (the numbers of the write-up);
  the Decisions 1–29 and "Decisions pending" in `methodology.md`;
  `docs/sensitive-data-policy.md` §3; "Open items (carried)" below.
- **Files for the Week-22 chat:** the docs and `README.md`; `R/00_config.R`
  (`SITE_QA_FINAL`); the committed tables of `outputs/tables/` for the
  numbers of the report; the seven pages. No data file (rule d1).
- **Run order:** a page text only — source `scripts/11`, `quarto render
  site` in the Terminal, source `scripts/11` again. A text of a map file —
  source `scripts/11`, source `scripts/12`, the render, source `scripts/11`
  again. The QA needs an R session that uses UTF-8.
### Results by stage (a record for the write-up of Weeks 17–21)

- **Stage 1 — Growth (Weeks 3–7).** Within-reserve totals 1,586 (2014),
  1,958 (2018), 2,257 (2022); change +651; 53 reserves with census data.
  By landscape: Central India +282 (+59.7 %), Shivalik-Gangetic +239
  (+58.9 %), Western Ghats +108 (+19.8 %), North-East Hills +22 (+13.2 %),
  Sundarbans `NA`. Outputs: `tbl_01_reserve_growth.csv`,
  `tbl_02_regional_rollup.csv`, `fig_01_growth_ranking.png`,
  `fig_02_growth_animation.gif` (3 frames).
- **Stage 2 — Connectivity (Weeks 8–12).** 106 pairs: 97 paths and 9
  contiguous pairs; 85 in the network; path cost median 577.3
  resistance-km. 47 nodes from 56 reserves, 73 edges, 3 sets (33, 8 and 6
  nodes), 13 bridges. 8 linchpins: Madhav, Guru Ghasidas-Tamor Pingla,
  Sanjay Dubri; the Bandipur block, Bhadra, Parambikulam + Anamalai; Pakke
  + Nameri, Orang (Madhav is `cross_group_dependent`; Sanjay Dubri is not a
  linchpin on all four surfaces). No isolated node; 6 pendant nodes
  (Valmiki, Sundarbans, Dampa, Sahyadri, Kalakad-Mundanthurai, BRT). 556
  road crossings on 74 of 76 paths; 365 sites; 200 pinch points (tier 1:
  3, tier 2: 98, tier 3: 99). Variant labels: paths robust / robust;
  network robust / robust; pinch points **sensitive** (gHM multiplier, site
  overlap 0.520) / robust (road value). The paths cross 31 of the 59 NTCA
  corridors (share of path length inside, median 0.064). Outputs for
  publication (positions at a 10 km cell): `tbl_03_reserve_network.csv`,
  `tbl_03b_pinch_points.csv`, `tbl_03_notes.md`,
  `fig_03_reserve_network.png`. Full summary against proposal question 2:
  `methodology.md`, change log, "Weeks 3–13".
- **Stage 3 — Habitat suitability (Weeks 13–16; complete).** GBIF tiger records 4,606 → 300
  clean (1 km set: 45 records in 17 cells → no 1 km model; 5 km set: 300
  records in 44 cells; one Facebook dataset gives 273 of the 300);
  obscured set 884 records in 104 cells of 0.2°; clean background 23,901
  records. The model of Week 14 (above). The published tiger product so
  far: `tbl_15_occ_by_reserve.csv` (a count of 1 or 2 is `<3`).
  **Week 15:** the prediction at 0.2° (the gate open); the reserve check
  r1 "agrees" (ρ 0.379, n 51, p 0.006); r2 not published; the published
  reserve values in `tbl_17_reserve_suitability.csv` (56 of 58 with a
  value; 55 above the median of the model cells; the highest the
  Sundarbans, the lowest Kamlang). Record against proposal question 3:
  `methodology.md`, change log, 2026-11-01, Week 15 complete.
  **Week 16:** four Gi\* on the 6,969 model cells (Decision 26). At 50 km:
  the iNaturalist effort Gi\* 654 `hot` cells, no `cold` cell (1,408
  `cold` at the 75 km QA band); the effort of all datasets 559 `hot`; the
  obscured tiger set 200 `hot` (85 also effort `hot`, 0.425); the tiger
  5 km set 52 `hot` (20 also effort `hot`, 0.385; by landscape complex:
  Central India 12, Western Ghats 8, North-East Hills 4, outside the
  reserve polygons 28). The tiger Gi\* are never published; only these
  counts. `tbl_18_gistar.csv`; `fig_04`, `fig_05`, `fig_06` (caption
  drafts); QA 113 of 113. Record against proposal questions 3 and 4:
  `methodology.md`, change log, 2026-11-07, Week 16 complete.
- **Week 17 — SDM-based check of the connectivity result (Decision 27).**
  Two resistance surfaces from the rank of the suitability on the 6,969
  model cells (`main` linear; `negexp8`, c = 8); circuit theory and
  least-cost paths in own R code. Phase 1 (the 106 pairs of Decision 17;
  12 share a model cell): the `main` paths against the Stage-2 baseline
  paths **"differs"** (46 of 94 compared pairs material: route 29, cost
  rank 25; ρ of the costs 0.758; median route overlap at 20 km 0.711);
  `negexp8` against `main` **"sensitive"** (29 of 94; ρ 0.887).
  Descriptive: ρ of the effective resistance and the Stage-2 cost 0.570
  (partial, given the gap, 0.346); median redundancy 12.32; median share
  of a Stage-2 path in the top 20 % cells by current 0.937 (partly a
  result of the method, LS1). Phase 2 (all 1,540 pairs; 1,528 solved):
  the pair rule of Decision 17 **"differs"** — 51 of its 106 pairs among
  the 106 pairs of lowest effective resistance on `main` (share 0.481;
  `negexp8` 0.575); for 54 of the 56 reserves the partner of lowest
  effective resistance is a pair of Decision 17. Outputs:
  `fig_07_sdm_current.png`, `fig_08_sdm_paths.png` (caption drafts),
  `tbl_19_sdmres_*` (8 tables); no layer; QA 196 of 196 and 62 of 62. The
  Stage-2 outputs do not change. Record against proposal questions 2 and
  3: `methodology.md`, change log, 2026-11-15, Week 17 complete.
- **Week 18 — the open items and the site skeleton (Decision 28).** The
  four open items closed (no analysis output changed). The story site:
  seven pages at https://K-bsub.github.io/tiger-network/ (the PNG
  stand-ins, the tables of 60 rows or fewer, links to the longer tables,
  draft alt texts, placeholders for the author's text);
  `scripts/11_build_site.R`; QA 45 of 45 (`tbl_20_site_qa.csv`). Record:
  `methodology.md`, change log, 2026-11-21, Week 18 complete.
- **Week 19 — the published layers (Decision 29) and the first interactive
  figures.** The Growth page holds the interactive `fig_01` (a `ggiraph`
  chart of the 48 reserves with a value; 207,062 bytes) and `fig_02` (a
  `leaflet` map of the 56 reserves with a polygon, by round; 4,026,202
  bytes), each in a frame with a draft caption, a draft description and a
  link to its static file; live after the push of task 19.6. QA: STEP
  19.2 52 of 52 (`tbl_21_map_qa.csv`), STEP 18.2 57 of 57. Record:
  `methodology.md`, change log, 2026-11-26 and 2026-11-27, tasks
  19.3–19.4.
- **Week 20 — the interactive maps of `fig_03`–`fig_08`.** Each figure of
  the site is now an interactive map or chart in a frame, with a draft
  caption, a draft description and a link to its PNG file: `fig_03` (4.57
  MB; 73 edge paths at 1 km, 47 node marks, 200 pinch points in 194 cells
  of 10 km), `fig_04` and `fig_05` (7.10 MB each; the 6,969 model cells
  with the class or the value; the hatch of 32 cells), `fig_06` (5.73 MB;
  the effort Gi\* class), `fig_07` (6.47 MB; the class of the current; 97
  Stage-2 paths) and `fig_08` (4.38 MB; 94 paths of `main` through the
  cell centres; 97 Stage-2 paths). R13: 170 of the 200 pinch-point marks
  are more than 0.5 km from their line (the maximum 6.52 km). The map
  files of a page: 4.2–19.9 MB raw, about 16–25 % as gzip; `_site/` 42.1
  MB. QA: STEP 20.4 201 of 201 (`tbl_21` 257 of 257), STEP 18.2 72 of 72.
  Record: `methodology.md`, change log, 2026-11-28 and 2026-11-29, tasks
  20.1–20.7.

### Files that later weeks read

Field details: `docs/data-dictionary.md`. All under `data/` are gitignored.

| File | What | Rule |
|---|---|---|
| `data/processed/boundary_reserves_all_7755.gpkg` | 58 reserves (56 with a polygon; 6 polygon pairs overlap) | Key `unit_id` |
| `data/processed/stats_reserve_census_7755.gpkg` | Census series, notified area, `density_2022` | Density per total notified area (D8) |
| `data/processed/cov_stack_1km_7755.tif` | 6 bands, 3,067,467 complete-case cells | Common NA mask (D10) |
| `data/processed/resist_tiger_<surface>_7755.tif`, `lcp_reserve_network_7755.gpkg` | Stage-2 surfaces and paths (4 variants) | Path layer on the site: Decision 29 point 3 (the baseline paths as built, in the maps of `fig_03`, `fig_07` and `fig_08`); no surface layer |
| `data/processed/lcp_road_crossings_7755.gpkg` | Crossings at 1 km | Never published |
| `data/processed/occ_tiger_gbif_clean_7755.gpkg` | 300 clean tiger records | Tier T2; never published |
| `data/processed/occ_tiger_gbif_obscured_7755.gpkg` | 884 obscured records | Tier T1 |
| `data/processed/effort_background_tgs_clean_7755.gpkg`, `effort_background_inat_cell02_7755.gpkg` | Clean background; the model background | — |
| `data/processed/kde_*_1km_7755.tif` | Effort, tiger, settlement surfaces (20 km) | `kde_tiger_*` never published or committed |
| `data/processed/sdm_grid_cell02_7755.gpkg`, `sdm_cellid_1km_7755.tif` | 0.2° cells (7,450; 6,969 model cells); cell id of each 1 km cell | No presence flag |
| `data/processed/sdm_covariates_cell02.csv` | Covariates of the 6,969 model cells | Holds cell ids: no table row from it |
| `data/processed/tiger_sdm_maxnet_cell02_20261025.rds` | The main model and its settings | Under `data/` (D24 m1); the file that the prediction reads (D25 a1, `SDM_PRED_MODEL_FILE`) |
| `data/processed/sdm_prediction_cell02.csv` | The prediction: `id`, `value` (cloglog), `rank`, `class`, `out_of_range`; 6,969 rows | No presence or background field; holds cell ids: no table row from it; not published as a layer (D25 d1) |
| `data/processed/hot_<gistar>_cell02.csv` (4 files: `effort_inat`, `tiger_obscured`, `effort_all`, `tiger_5km`) | The Gi\* at 50 km (Decision 26): `id`, `value`, `n_nb`, `n_win`, `k`, `gistar`, `p_hot`, `p_cold`, `p_two`, `p_adj`, `class`; 6,969 rows each | No geometry; holds cell ids; the two tiger layers are never published or committed; the `fig_06` code reads `hot_effort_inat_cell02.csv` only (k1 of task 16.2) |
| `data/processed/resist_sdm_<surface>_cell02.csv` (2 files: `main`, `negexp8`) | The SDM-based resistance of Decision 27 (STEP 17.1): `id`, `x`, `resistance`; 6,969 rows each | No geometry; holds cell ids: no table row from it; no layer published (Decision 27 point 10) |
| `data/processed/lcp_sdm_network_7755.gpkg` (layers `<surface>_phase1` and `<surface>_phase2`) and `circ_current_<surface>_<phase>_cell02.csv` | The paths on the SDM-based surfaces and the total currents of phase 1 (STEP 17.2) and phase 2 (STEP 17.5) | Modelled paths: never a position finer than 10 km in a committed table or figure; no layer on the site; the current files hold cell ids |
| `data/processed/boundary_states_7755.gpkg` | Natural Earth states (36), for the state boundaries of the figures | State and district can disagree at a border (gotcha) |
| `site/` (`_quarto.yml`, seven `.qmd` pages, `figures/`, `tables/_*.md`, `widgets/*.html`, `_variables.yml`) and `.github/workflows/publish.yml` | The story site (Decision 28; the maps and the chart of Decision 29) and its deploy (Quarto 1.10.18 pinned) | `site/figures/`, `site/tables/` and `site/_variables.yml` come from `scripts/11_build_site.R`, and `site/widgets/` from `scripts/12_build_maps.R` (do not edit them by hand); a map file holds the coordinates of its layers (Decision 29); each push to `main` that changes `site/**` or `publish.yml` deploys to `gh-pages` (Decision 28 d1); run the QA (STEP 19.2 and STEP 18.2) before such a commit *(2026-11-27, tasks 19.3–19.4)* *(2026-11-28, task 20.2: `site/widgets/` has 3 files (`fig_03` new); the QA before a commit is STEP 20.4, which writes `tbl_21`, and STEP 18.2)* *(2026-11-29, task 20.3: 6 files (`fig_04`–`fig_06` new); `_variables.yml` holds 56 keys)* *(2026-11-29, task 20.4: 8 files (`fig_07`, `fig_08` new); `_variables.yml` holds 65 keys)* |
| `outputs/tables/tbl_00`–`tbl_21_*`, `outputs/figures/fig_01`–`fig_08` | Committed tables and figures (`tbl_20_site_qa.csv`: the QA of STEP 18.2; `tbl_21_map_qa.csv`: the QA of the map files, STEP 19.2, with the MD5 of each file and no coordinate; *(2026-11-28, sp1 of task 20.1)* written by STEP 20.4 with the rows of STEP 19.2) | Counts and statistics; positions at 10 km only; `tbl_17` is the publishable reserve table (no presence column); `tbl_18_gistar.csv` holds only the tiger counts of D26 point 7; `fig_04`–`fig_06` (STEP 16.2) show 0.2° model cells only: no point, no presence or background mark; `tbl_18_gistar_qa.csv` is the QA of STEP 16.3; `tbl_19_*` (Decision 27): counts, statistics and pair rows with reserve names, no position, no cell id; `fig_07`–`fig_08` (STEP 17.3): 0.2° cells and modelled path lines at national scale only |

### Open items (carried)

- **The site (Decision 28; 2026-11-21):** the skeleton is live with
  drafts — the PNG stand-ins with their drawn draft text, the draft alt
  texts, the draft headings and titles, the draft table of the Decisions
  (Methods) and of the data sources (Data & References), the column
  lists of `SITE_TABLES_PAGE` (w2). The author's edit is in Week 21 (the
  narrative week since W19a; the items below that say Week 20 mean Week
  21). The layout in a wide window (an empty area at the left) — Week
  20. The reference list of the Data page — Week 21, after each entry is
  verified.
  *(2026-11-27, Week 19: the Growth page holds the interactive `fig_01`
  and `fig_02` with draft captions, draft descriptions and a draft map
  title ("Tiger population by reserve, 2014-2022", the heading of the
  legend) — the author's edit is in Week 21. The placeholder notes
  "(Week 20)" on the pages are out of date since W19a, and the CSS rule
  of the map frames is in `growth.qmd` only — Week 20, task 20.6. On a
  screen of 320 px, India at the minimum zoom is wider than the frame of
  `fig_02` (zm1).)*
  *(2026-11-28, task 20.2: the Connectivity page holds the interactive
  `fig_03` with a draft caption, a draft description and a draft map
  title, labels and hover texts (`MAP_FIG03_*` in `R/00_config.R`) — the
  author's edit is in Week 21. The CSS rule of the frames is now in
  `_quarto.yml` (fh1). The chat cannot see the basemap: the author checks
  the map of `fig_03` on the project machine.)*
  *(2026-12-05, Week 21: done — the author's text, captions,
  descriptions and map texts are on the pages; no "Placeholder" or "Draft
  (chat)" note is left (check o of STEP 18.2); the narrow screen (task
  21.6); the accessibility check (task 21.7). Open for Week 22:
  `SITE_QA_FINAL` = `TRUE` (dn1).)*
  *(2026-11-29, task 20.3: the Habitat page holds the interactive
  `fig_04`, `fig_05` and `fig_06` with draft captions, descriptions,
  titles, legend lines (the two effort caveats, the line of the obscured
  presences) and hover texts (`MAP_FIG45_*`, `MAP_FIG06_*`) — the author's
  edit is in Week 21. The page loads 19.9 MB in three frames: a point for
  the Limitations (hs1 of task 20.1).)*
  *(2026-11-29, task 20.4: the Check page holds the interactive `fig_07`
  and `fig_08` with draft captions, descriptions, titles, legend lines
  (T1, the effort caveat) and hover texts (`MAP_FIG07_*`, `MAP_FIG08_*`,
  `MAP_FIG78_*`) — the author's edit is in Week 21. The page loads 10.8 MB
  in two frames (hs1). No page has an image now (im1).)*
  *(2026-11-29, task 20.5: for the Limitations (hs1) — the download of a
  page is about 16–25 % of its raw size (gzip estimate: Habitat 3.25 MB,
  Check 2.29 MB); R13 — 170 of the 200 pinch-point marks of `fig_03` are
  more than 0.5 km from their line (the maximum 6.52 km). The chat's
  browser test: on a screen of 412 px or less, the legend and the sources
  line cover about half of a map (task 20.6 or Week 21; the author
  decides).)*
  *(2026-11-29, task 20.6: the layout in a wide window is closed (ly1:
  `grid: body-width: 1200px`; the frame of `fig_01` at most 900 px, cw1),
  and the placeholder notes say Week 21 (ph1). For Week 21 (nl0): the
  narrow screen — the legend and the sources line of a map; on a screen of
  320 px India is wider than the frame of `fig_02`; at 390 px the Check
  and Data pages are wider than the screen (long names in code font, one
  URL). The Story page has no TOC, so with ly1 its text lines are up to
  1,535 px long: a narrower column for it is the author's choice.)*
  *(2026-12-01, task 21.1: nw1 and tc2 — the CSS rules of the text width
  and of the long names in task 21.6; `MAP_MIN_ZOOM` 3.5 in the run of task
  21.4; the legend that the reader can close in Week 22, or a line in the
  Limitations.)*
- `scripts/03` line 101: wrap the literal text in `I()` for `readr` ≥ 2.2
  (no output change; **closed 2026-11-21**). *(2026-11-15: in Week 18, task 18.1 (b);
  the author's answer "W1 + W2".)*
  *(2026-11-21: closed — b1 of task 18.1. The call was at line 103, not
  101. `scripts/03` now reads the text in `I()`; the author's console
  check (task 18.2) gave the same table (155 rows, 16 columns, identical
  values, 0 read problems) and no warning. No run of `scripts/03`–`05`.)*
- The NTCA overlap has no buffer (Decision 17). Transboundary links are
  absent (India-only surface).
- `fig_03`: the title, subtitle and caption, and the wording of
  `tbl_03_notes.md`, are chat drafts — the author's edit is open. The thin
  link lines are faint at width 0.3 (kept by author choice).
- `fig_04`, `fig_05`, `fig_06`: the titles, subtitles and captions are
  chat drafts (d1 of task 16.2) — the author's edit is open. The start
  values of the frame (white state lines, 3 hatch lines for each cell,
  the key box at 0.60 and 0.36 of the frame) were kept on 2026-11-07.
- **Decision 18 ranks floating near-ties as two values** (found in task
  17.6): `lcp_compare_variant()` gives two costs that are equal but for
  the last bits two ranks, not the average rank. The Stage-2 comparisons
  of Week 10 (`tbl_12_lcp_variant_*`) can have this effect; in task 17.6
  it moved a rank by 0.5/(n − 1), a ρ by less than 5e-5 and no flag. Not
  checked for Week 10; no new run is proposed. Decide in Week 20 if a
  check is wanted. *(2026-11-15: moved to Week 18, task 18.1 (a); the
  author's answer "W1 + W2".)*
  *(2026-11-21: closed — a1 of task 18.1. The chat's read-only check: no
  two costs of `tbl_12_lcp_variant_comparison.csv` are equal at 12
  significant digits; no rank, flag or label changes; no near-tie in
  `tbl_13` and `tbl_17` either. `lcp_compare_variant()` is not changed.)*
- `fig_07`, `fig_08`: the titles, subtitles and captions are chat drafts
  — the author's edit is open. The "Sources" line is the line of
  `fig_04`: check that it also covers the inputs of the Stage-2 baseline
  surface *(2026-11-15: in Week 18, task 18.1 (c))* *(2026-11-21:
  checked, c3 of task 18.1 — the line names WorldCover, gHM and
  OpenStreetMap; it does not name the NTCA and Natural Earth, which are
  in the "outlines" sentence, as in `fig_04`–`fig_06`. The text of the
  "Sources" lines goes to Decision 28 (b).)*. The colours and
  widths (PL1, L7a, L8a) are start values.
  The text is drawn in the PNG files: an edit needs a change of
  `scripts/10` (STEP 17.3; text fix of task 17.6b) and a new run (or the caption as page text on the site,
  a fork for Week 18). The narrative week is Week 20.
  *(2026-12-08, Week 22: the drawn texts of `fig_03`–`fig_08` and the
  wording of `tbl_03_notes.md` are still the chat's drafts; the fork pt
  (pt1: accept them and record it; pt2: the author's edit, then a new run
  of scripts/07, 09 and 10) is open.)*
  *(2026-12-09: closed — pt1: the drawn texts of `fig_03`–`fig_08` and the
  wording of `tbl_03_notes.md` stay as they are, accepted by the author;
  no run. This closes the drawn-text parts of the items of `fig_03` and
  `fig_04`–`fig_06` above too.)*
- `sensitive-data-policy.md`: the sentence "Bobcat-style finer
  publication…" was not reviewed against the rule for modelled paths and
  crossings.
  *(2026-12-01, task 21.1: a question to the author in task 21.5 (problem
  5 of the chat's read of the folder).)*
  *(2026-12-01: closed — pd1 of task 21.5: the sentence added no rule and
  is deleted, with a dated note in §3.)*
- **Reserve polygons overlap:** 6 pairs, 20.7 km² (Bandipur–Sathyamangalam
  10.9 km², Parambikulam–Anamalai 5.5, Periyar–Srivilliputhur-Megamalai
  3.0, Manas–Buxa 0.85, Pakke–Nameri 0.34, Bandipur–Mudumalai 0.09).
  `scripts/02` is not changed; a fix would need the runs of Weeks 10–12
  again. Decide when the reserve layer is next touched. *(2026-11-15: in
  Week 18, task 18.1 (d); a fix would now also need the runs of Weeks 15
  and 17 again.)*
  *(2026-11-21: closed as a limitation — d1 of task 18.1; no fix. All six
  pairs are contiguous pairs of Decision 17, each in one node of Decision
  19. The facts are in the Limitations of `methodology.md`.)*
- The 18 records of the tiger 1 km set from 2018–2022 are in one cell
  outside all reserve polygons; the cause is not known (not a model input).
- 13 of the 6,969 model cells carry no current in phase 1 and in phase 2
  of Decision 27: 11 are outside the largest connected set; the cause for
  the other 2 was not checked, and whether the 13 are the same cells in
  the two phases was not checked (no output depends on it).
- The AI-word list is an image-only PDF; the checks use the list of the
  source web page (humanizeai.io) as a search pattern. A text file in the
  repo would make the check exact.

### References still to verify (before they are cited on the site)

*(2026-12-01, task 21.5 (uv1): the chat checks each entry of
`references.md`, one section after the other, and marks it "Verified" or
"Not verified". Batch 1 verified Hussain et al. 2022, WHCWG 2010 and McRae
& Kavanagh 2011 of the list below. Batch 2 verified Jan et al. (the year is
2000, not 1999), Savary et al. 2022, Sharma et al. 2009 and 2011,
Johnsingh et al. 2004, the transboundary TAL report (Yadav et al. 2014),
Sarkar et al. 2021, the 2026 bioRxiv preprint (Sagar et al.), Brandes
2001, Brooks 2003, Carroll et al. 2012 and Freeman 1977. Batch 3 verified
Jhala et al. 2015 (TR2015/021), Johnsingh et al. 2009 (authors corrected;
the proceedings not found), Singh et al. 2015, the two chapter links of
Qureshi et al. 2014 (the full entry is still open), Carter et al. 2020,
Cushman et al. 2013, McRae 2012 (through two citations; the user guide not
read), Pariwakam et al. 2018 and WHCWG 2013. Batch 4 verified the news and
grey sources of "Week-12 pinch points"; Saxena & Habib 2022 is not verified
(the title and the volume were not seen; rc1). Batch 5 verified the
entries of the sections of Decisions 21 and 22: Phillips et al. 2009, van
Proosdij et al. 2016, the three iNaturalist forum posts, the GBIF technical
pages (now read through a page fetch), Barber et al. 2022 and the others.
Batch 6 verified the entries of the sections of Decisions 23 and 24:
Botella et al. 2020 and Guisan et al. 2007 (DOIs added), the iNaturalist
help page and source file, the forum thread, the `maxnet` files (at
version 0.1.4), Radosavljevic & Anderson 2014 and Warren & Seifert 2011
(records verified; the papers not read), Dormann et al. 2013, Roberts et
al. 2017 (DOI added), Hirzel et al. 2006, Valavi et al. 2019 and the
`ecospat.boyce` page. Batch 7 verified the entries of the sections of
Decisions 25 and 26: Elith et al. 2010 and Phillips & Elith 2013 (records;
the papers not read), Lei et al. 2023 (full author list), Brewer & Pickle
2002, Hastie & Fithian 2013, Phillips et al. 2017, Gilmartin & Shelton
1990, the Hirzel et al. 2007 poster, the Maxent tutorial and the
user-group thread; Getis & Ord 1992, Ord & Getis 1995, Caldas de Castro &
Singer 2006 and Benjamini & Yekutieli 2001 (records; the papers not read),
Benjamini & Hochberg 1995 (series, issue and DOI added), Anselin & Li 2019,
Anselin 2023, the Esri page, the R-sig-Geo message (address corrected)
and the `sfdep` manual.
Batch 8 verified the entries of the sections of task 16.4 and Decisions 27
and 28: Machado et al. 2009 (DOI added), `viridisLite`, Carroll et al. 2020
(authors, volume and article number added), Chandra et al. 1996 and Fouss
et al. 2007 (DOIs added), Dickson et al. 2019 (was "Review"; corrected),
McClure et al. 2016, McRae et al. 2008 (note corrected), Wright et al. 2021
(volume and pages added), the "Materials and Methods" chapter of Qureshi et
al. 2014, the Circuitscape.jl pages, `circuitscaper` (version corrected),
`gdistance`, the Posit thread (title corrected), four Quarto pages, the
`readr` NEWS and the `quarto-actions` README. The USDA record 60335 is not
verified.
Batch 9 verified the entries of the sections of Decision 29 and tasks
19.2, 20.1, 20.5–20.6 and 21.1: the `leaflet` articles and source, the
`htmlwidgets` source, vignette and NEWS, the Leaflet API reference
(address corrected to version 1.9.4), the tile providers, the zoom table,
`ggiraph`, Sievert 2020, the forum threads (not to be cited on the site),
the GitHub Pages limits, the Quarto pages and the W3C page.
Batch 10 verified the entries of the sections of Decisions 14, 15 and
11: Dutta & Krishnamurthy 2024, Dutta et al. 2016 (issue corrected), Jhala
et al. 2021, Keeley et al. 2016 (record; the c values not read),
Krishnamurthy et al. 2016, the Qureshi et al. 2014 report, Thatte et al.
2018, Habib et al. 2020 (fourth author added), the Mongabay-India report
(author added), the OSM wiki pages, Saxena & Habib 2022 (*Diversity*) and
the two Ministry texts of 2002 and 2011.
Batch 11 verified the entries of the sections "Forest and environment",
"Spatial data" and "Methods (R)" (the title of Pebesma 2018 and the year
of DataMeet corrected). The check of all 29 sections is complete; Saxena &
Habib 2022 (*Transportation Research Part D*) and the USDA record 60335
are not verified. rc1 (2026-12-03) verified Saxena & Habib 2022 (*TRD*);
only the USDA record 60335 is not verified.
The notes in `references.md` are now the
record; this list stays until the check is complete.)*

Entries marked in `references.md`. Sarkar et al. 2016, Jhala et al. 2021,
Habib et al. 2020, Hussain et al. 2022, WHCWG 2010, McRae & Kavanagh 2011,
Jan et al. 1999, Savary et al. 2022, Sharma et al. 2009 and 2011,
Johnsingh et al. 2004, the transboundary TAL report, Sarkar et al. 2021,
the 2026 bioRxiv preprint. Week 11: Brandes 2001, Brooks 2003, Carroll et
al. 2012, Freeman 1977 (volume and pages); Jhala et al. 2015 (report
number); Johnsingh et al. 2009 (authors, proceedings); Singh et al. 2015
(authors, article number); the two Qureshi et al. 2014 chapters (read in
fragments); which Pench unit Dutta et al. 2016 mean. Week 12: Carter et
al. 2020, Cushman et al. 2013, McRae 2012, Pariwakam et al. 2018, WHCWG
2013 (abstracts or extracts); Saxena & Habib 2022 (through a news report);
the 21 news and grey sources of "Week-12 pinch points" (two summary only,
one exam-preparation page, some with no day or title). Week 13: Phillips et
al. 2009 and van Proosdij et al. 2016 (abstracts); three iNaturalist forum
posts (not the official help page; the geoprivacy state of the tiger taxon
not checked); the GBIF technical pages (one through a summary); Barber et
al. 2022 (repository page and abstract). Week 14: Botella et al. 2020 and
Guisan et al. 2007 (repository records and abstracts; no DOI recorded); the
iNaturalist help page (through a summary); the iNaturalist source file
(current branch only); one more forum thread (users, not staff); the
`maxnet` source files (master branch; *2026-10-31: `maxnet.R` and
`predict.maxnet.R` read at the tag v0.1.4, the same*);
Radosavljevic & Anderson 2014 and Warren & Seifert 2011 (not read; as the
ENMeval help pages give them); Dormann et al. 2013, Roberts et al. 2017 (no
DOI on the record) and Hirzel et al. 2006 (through a summary); Valavi et
al. 2019 (package manual); the `ecospat.boyce` help page (version 3.4,
through a summary). Week 15: Elith et al. 2010 (the volume, pages and DOI
not checked; the MESS text through the GRASS `r.mess` page); Phillips &
Elith 2013 (the title, volume and pages not on the record read); Lei et
al. 2023 (the full author list not recorded); Brewer & Pickle 2002, Hastie
& Fithian 2013 and Phillips et al. 2017 (abstracts); Gilmartin & Shelton
1990, the Hirzel et al. 2007 poster and the Maxent tutorial 2017 (extracts);
the Maxent user-group thread (not to be cited on the site). Week 16: Getis & Ord 1992, Ord & Getis 1995, Caldas de Castro &
Singer 2006 and Benjamini & Yekutieli 2001 (from the PySAL reference list
only); Benjamini & Hochberg 1995 (a record and the abstract; the series,
the issue and the DOI not on the record); Anselin & Li 2019 and Anselin
2023 (extracts); the Esri page (through a fetch); the R-sig-Geo thread
(through a summary; not to be cited on the site); the `sfdep` manual.
Task 16.4: Machado et al. 2009 (the authors' page; the DOI not in the
text read); `viridisLite` (the CRAN page of version 0.4.3; the project
uses 0.4.2). Task 16.5: Clopper & Pearson 1934 (the R help page of
`binom.test()` and a bibliography record).

### Open pending Decisions (decide in the week noted)

Full text in `methodology.md` → "Decisions pending".
- **[Week 19] Published layers** *(closed 2026-11-26 by Decision 29, task
  19.1)* (was Week 18 until 2026-11-07; raised
  with Decision 20 as "Published
  path layer"; widened by Decision 25 point 4): before a path layer or a
  suitability layer goes on the site. Paths: no layer, simplified lines,
  or a zoom limit. Suitability at 0.2°: no layer, the class only, or the
  class and the value; a publish check for a layer of 0.2° cells
  (`assert_publishable_rast()` refuses a raster of 0.2° in EPSG:4326); the
  hatch and the caption items in an interactive map. *(2026-11-07, Decision 26: a Gi\*
  layer would wait for the same rule.)*
  *(2026-11-14, Decision 27 point 10: a layer of the SDM-based surfaces,
  their currents or their paths waits for this rule too.)*
  *(2026-11-21, Decision 28 R7: the site shows an interactive map where
  this rule allows the layer; a map file holds its coordinates, so the
  rule decides the geometry in the file. W19a: Decision 29, Week 19,
  task 19.1.)*

_Resolved (in `methodology.md`): Decisions 7 to 29 closed the earlier
items (missing years, area source, zeros, the NA policy, the gHM fill,
resistance values, barrier roads, water and gHM, the path set-up, the
comparison metric, the link rule, the pinch-point rule, the cleaning rule,
the settlement layer, the target-group scope, the model Decisions, the
uses of the effort surfaces, the terrain variables, the prediction and its
publication, the Gi\* settings, the SDM-based resistance and the
circuit-theory check, the form of the story site, the published layers)._

### Data on disk (raw; via `scripts/01`)

All on the 1 km EPSG:7755 grid where raster.
- **GBIF tiger occurrences** — 4,606 points (DOI 10.15468/dl.npxmxx).
  **GBIF Mammalia background** — 39,057 points, 2006–2022 (DOI
  10.15468/dl.2d523e). `scripts/08` reads the two zip files again.
- **WorldCover 2021** (1 km modal class, 11 classes; built from the 88
  unmasked tiles), **gHM 2022** (mean 0.377), **terrain** (elevation, slope,
  TRI from the raw elevatr AWS z7 DEM).
- **OSM** (`data/raw/osm/`): roads 885,669 (major); settlements 199,800
  (mostly villages; Decision 22 uses the 4,597 city and town points); zoos
  154 (63 points, 91 areas).
- **Admin boundaries:** Natural Earth states (36) in `data/processed/`;
  DataMeet Census-2011 districts (641) in `data/raw/administrative/`.
- **NTCA:** `data/raw/ntca/PA_TR_Corridor_Final/` (KML); the census reports
  2006–2022 (parsed in Week 4), ISFR 2021 Ch. 4, Singh & Sen 2015.

---

## Known gotchas (do not relearn)

*(Kept at the Week-14 close: the items that apply to later work. The items
of closed one-time work are in git history.)*

**Environment and tools**
- **PROJ / PostGIS `proj.db` clash (this machine).** PostgreSQL 16 / PostGIS
  3.6 puts an old `proj.db` on PATH, so every reprojection to EPSG:7755
  fails (`empty srs`). Fix: `PROJ_LIB` is pinned to terra's bundled
  `proj.db` in the project `.Rprofile`, set before terra loads. Run each
  script in a **fresh session**; check `crs(rast(crs="EPSG:7755"))` prints
  "India NSF LCC".
- **renv records only the packages that a script loads** (`library()`,
  `require()`, `pkg::`). A package in the `scripts/00a` list only (now
  `leaflet` and `htmlwidgets`; *corrected 2026-11-21: the text said
  `sfdep`, which S1 of task 16.6 removed from the list*) is not in
  `renv.lock`; snapshot after the first script that
  calls it. A package called through `requireNamespace()` (for example
  `gifski`) may need `renv::snapshot(packages = ...)`.
- **`rlang` lock:** if an update says "cannot remove prior installation" or
  "namespace already loaded", restart R and run `install.packages()` first.
- **Quarto / GitHub Pages:** bootstrap `gh-pages` once from the Terminal tab
  (`quarto publish gh-pages site`); do not use
  `quarto::quarto_publish_site(server = "gh-pages")` (it targets Posit
  Connect). The `gh-pages` branch shows the source as "deleted": correct.
- **`quarto render site` is a command of the Terminal tab** (Quarto 1.10.18
  on the project machine), not of the R console, where it is an R error
  (task 18.5). In R: `quarto::quarto_render("site", as_job = FALSE)`.
- **On Windows, R reports only its own heap.** Read Task Manager for the
  process peak.
- **`terra`:** `ext()` returns an S4 `SpatExtent` (use `as.vector()` before
  subsetting); `is.na()`, `mean`, `sum` on a SpatRaster are base generics —
  do not prefix them with `terra::`; `terra::nearest()` is a brute-force
  search (use `sf::st_nearest_feature()` in chunks); `terra::focal()` gives
  `NA` near the grid edge unless `fillvalue = 0`.
- **`tapply()` gives a one-dimension array**, not a vector; `identical()`
  then fails. Use `as.vector()`.
- **`dplyr::summarise` reads its own new columns.** Do not reuse an input
  column name as an output name that a later expression still reads.
- **`gganimate`:** use `transition_manual()` for a fixed-geometry map
  (`transition_states()` tweens the polygons). `gifski` is a separate
  install.
- **`ggplot2`:** one legend for marks of two kinds needs one class factor;
  `ggrepel` is not in `renv`. `facet_wrap()` has no `space = "free_y"`
  (bar thickness varies between facets in `fig_01`; a cosmetic item for the
  story-map pass).
- **A wide table wraps at the console width.** Print it at
  `options(width = 120)`; the console text is the record.
- **Non-ASCII and invisible characters.** Write a character that a result
  depends on as an escape (`\u00a9`, `\ufeff`).

**Data and keys**
- **`data_inventory_v2.xlsx` is not a file of this project.** It is the
  Phase-1 inventory (February 2026). A chat does not read it or use it. The
  inventory of this project is `data/data_manifest.csv`.
- **`unit_name` is not a unique key** (two Pench: `unit_id` 23 MP and 33 MH;
  two Rajiv Gandhi). Join on `unit_id`, or name + state.
- **`density_2022` is per total notified area**, not core only (Decision
  8); the polygon is the core protected-area outline (Decision 4). Never
  derive area or density from `poly_km2`. `area_km2` is the notified total
  in the stats layer only.
- **`BASELINE_YEAR` is the GBIF download bound (2006), not the census
  baseline** (`CENSUS_BASELINE_YEAR`, 2014). Keep them separate.
- **`census_reserve_long.csv` has a quoted `#` comment block** before the
  header; `read_csv(comment = "#")` does not strip it.
- **Census values are "within the reserve"**, not "utilising"; a `-` or `0`
  in a census table is a real zero (Decision 9).
- **Reserve polygons can overlap** (6 pairs). A count or a value by reserve
  says what it does with a point or a cell in two polygons (task 13.8: it
  counts in each, o1; Decision 24 point 9 the same).
- **State and district come from two layers** and can disagree at a border
  (Natural Earth states; DataMeet 2011 districts). The district layer is in
  `data/raw/administrative/`, the state layer in `data/processed/`.
- **"5km" has two meanings in the `tbl_15` tables:** as a value of
  `uncert_set` it is above 1 km and ≤ 5 km only; "the 5 km set" is all
  kept records.
- **Keep the raw inputs:** `data/raw/worldcover/tiles_1km/` and
  `data/raw/terrain/dem_india_aws_z7_4326.tif` are required by `scripts/06`.
- **The GBIF registry cache needs the network on the first run**
  (`data/raw/gbif/dataset_meta/`). A new dataset with a word of the check
  list stops `scripts/08` until it is cleared (`OCC_DATASET_CLEARED`); a hit
  is a reason to read the description, not a finding.
- **The audit (`00b`) checks file presence, not coverage**, and its glob is
  recursive: keep `data/raw/<subfolder>/` clean.

**Publish and sensitive data**
- **No position finer than 10 km for a modelled path or crossing** in a
  committed table or figure (`assert_publishable_table()`).
  *(2026-11-26, Decision 29 P4a: a map file of the site holds the
  Stage-2 paths at 1 km; the crossings and the pinch points stay at 10 km
  in each table, figure, caption and hover text.)*
- **A published total can give a suppressed count.** Do not publish a total
  next to a table with `<3` values.
- **"Pinch point" is a network label** (Decision 20): not each crossing, not
  a measure of traffic, not circuit theory. A road inside a node has no
  crossing; a documented crossing place can be a crossing that is not a
  pinch point. The road layer has no road name.
- **A geometry rule can make a link that the literature does not know**
  (for example Orang–Dampa, 305 km). Check a named link against
  `references.md` before it goes into the story. The metrics table is per
  reserve, the values per node: count by `node_id`.
- **The Boyce index of this project is not the `ecospat.boyce()`
  default.** Implementation point 3 of Decision 24 keeps repeated P/E
  values; `ecospat.boyce()` removes successive repeats by default. A text
  that gives a Boyce value says so.

**Code patterns**
- **QA the file on disk, not only the object in memory.** Use
  `write_processed_rast()` (explicit `datatype`, read-back); its default
  read-back tolerance cannot see a file of zeros when the mean is about
  1e-5 — pass a smaller `rel_tol` for such a layer.
- **`write_processed_vec()` deletes the whole GeoPackage.** For a file with
  one layer per surface, write one layer (`lcp_write_layer()`).
- **Mask on the final template**, never on an intermediate grid (a one-cell
  edge shift otherwise).
- **An imputed value must not feed a rule meant for observed values**
  (Decision 16).
- **A point exactly on a grid line or cell edge needs a rule** (east/south
  for the 10 km grid; north/east for the 0.2° cell). A polygon ring built
  from a corner plus 0.2° steps does not close in floating point; close it
  with its first point.
- **A QA check for a table that the same run writes later enters the QA
  table one run late.** Say so in the run instructions.
- **Each run of `scripts/09` fits the models again** (w1). It writes the
  STEP-14.2 tables, `tbl_16_sdm_qa.csv` and a model file with the date of
  the run; a run on another date gives one more
  `tiger_sdm_maxnet_cell02_<date>.rds`. The run of task 14.6 gave the same
  values as the run of task 14.5. Add a switch (w2) if the fits become slow
  or the model file must not change.
- **The radius of a quartic kernel is not its sigma** (support radius =
  √8 × `sigma`; Decision 22).
- **`RUN_FIT` is `FALSE`** (w1 of task 15.2): STEP 14.2 is skipped and the
  later STEPs read `SDM_PRED_MODEL_FILE`. With `TRUE`, the fits run, one
  more dated model file is written, and STEP 14.3 checks its coefficients
  against the record file; a run on 2026-10-25 would write over the
  record, and a guard stops it.
- **A QA STEP uses its own `sdm_qa_*` functions** (a second path): it does
  not call a function of the STEPs that it checks. The hand-made cases of
  STEPs 14.2, 15.1 and 15.3 use the example data of `maxnet`
  (`bradypus`).
- **The centre rule of the reserve cells:** the main path is
  `sf::st_intersects()` on the cell centres (an edge counts); the QA path is
  `terra::extract()` on the polygons (GDAL). They agree on the real
  reserves (task 15.5); a centre exactly on an edge would make them differ.
- **A distance in EPSG:7755 is not a distance on the Earth.** The scale
  factor is 1.018 at 8° N and about 0.98 at 24° N. A rule with a fixed
  distance must say where the distance is measured (Decision 26 Amendment
  1: on the sphere). Check a count that a rule gives in the CRS that the
  code uses, not by arithmetic on the sphere.
- **QA check (c) of STEPs 14.3, 15.3 and 16.3 counts the files under
  `outputs/` that exist when those STEPs run**, before the later STEPs
  write their files. A file that a run writes for the first time is
  counted in the next run (2026-11-07: "0 of 68 files" with
  `tbl_18_gistar.csv`; "0 of 71 files" with the three figures; the next
  run "0 of 72 files" with `tbl_18_gistar_qa.csv`). The value text of
  `tbl_16_sdm_qa.csv`, `tbl_16_sdm_pred_qa.csv` and `tbl_18_gistar_qa.csv`
  then changes. This is expected: commit them.
- **The text of a figure is in the image** (`fig_03`–`fig_08`). The
  title, the subtitle and the caption are drawn in the PNG file, so an
  edit of the text needs a change of the code and a new run.
  *(Corrected 2026-11-07, task 16.4: the note of task 16.3 gave
  `tbl_18_gistar.csv` as the cause of "66 to 67"; it was not counted in
  that run.)*
- **At 50 km no effort cell is `cold`** (STEP 16.1, 2026-11-07); at the
  75 km QA band, 1,408 (`effort_inat`) and 949 (`effort_all`). A text must
  not read the absence of `cold` cells as records everywhere (Decision 26
  point 6).
- **Compare a text file by its bytes** (task 18.5): `identical()` on a
  text with a non-ASCII character and the same text read from the file
  is `FALSE` (different encoding marks). `site_write_if_changed()` uses
  `charToRaw(enc2utf8(...))` and `readBin()`.
- **`paste0()` of an empty vector and a fixed text gives one element**
  (`paste0("_", character(0), ".md")` is `"_.md"`), not none (task
  18.5).
- **`sort()` depends on the locale** (task 18.6): a sorted list that is
  written to a file changes when the locale changes. `sort(method =
  "radix")` gives byte order in each locale (`site_links_all()`).
- **`xml2::read_html()` reads a page with no charset as Latin-1** (task
  18.6). Quarto writes a charset; `site_qa_page()` reads UTF-8.
- **The HTML comments of a `.qmd` page go into the public HTML** (task
  18.6). Put no private note in a page comment.
- **A new table under `outputs/tables/` changes the list of the Data
  page** (`tbl_20_site_qa.csv`, task 18.6): source the script, render,
  source again (the NOTE of `scripts/11`).

**Process (chat)**
- **`gdistance::commuteDistance()` grounds the last cell of the grid**, so
  that cell cannot be a point node (an index error), and it multiplies the
  effective resistance by `sum(transitionMatrix(x))` (task 17.4). CRAN is
  not open from the chat's workspace; the chat's `gdistance` is 1.6.4 from
  GitHub, the project's 1.6.5.
- **A CSV keeps 15 significant digits** (task 17.6): two values that
  differ only in the last bits in memory can be one value after a write
  and a read. A rank or a ρ of Decision 27 rounds to 12 significant digits
  first (NT1, `SDMRES_RANK_SIGNIF`); a QA that recomputes a rank from a
  CSV must do the same.
- **From `ggplot2` 4.0 the layers of a plot have names** (task 17.5):
  `which()` over `p$layers` gives a named number, so `identical(..., 8L)`
  is FALSE. Compare positions with `unname()`. The chat can install
  `ggplot2` 4.0.3 from its GitHub source into a test library.
- **A git command from the chat's shell can leave a lock file**
  (2026-11-14). The project folder allows no delete from the chat's shell,
  so git cannot remove its own `.lock` files there. The chat runs only
  read-only git commands, with `GIT_OPTIONAL_LOCKS=0`, and never `git
  fetch`; the author runs every git command that writes.
- **`.github/workflows/` is a protected folder for the chat's tools**
  (task 18.6): the chat cannot write `publish.yml`; it gives the full
  file, and the author edits it by hand.
- **A push under `site/` deploys the site** (found 2026-11-15, task 17.7):
  `.github/workflows/publish.yml` renders `site/` with Quarto (no R) and
  deploys it to `gh-pages` on each push to `main` that changes
  `site/**`. A page is public at the push. Pages with R code need a
  committed `site/_freeze/`.
- **RStudio on Windows saves with CRLF line endings** (task 17.6b: after
  an edit of `scripts/10`). `.gitattributes` has `* text=auto`, so git
  stores LF and warns "CRLF will be replaced by LF". No action.
- **Fork codes repeat across Decisions** (Decision 17 P3, the
  through-reserve rule; Decision 27 P3a, the current of `fig_07`). Write
  the Decision with the code: "Decision 27 P3a".
- **A list of expected `git status` lines starts from the last commit.** Ask
  which tasks are committed (or for `git log -1`) before writing one.
- **The chat's tests use other versions** *(2026-11-27, tasks 19.3–19.4:
  `ggiraph` 0.9.8.36 and `gdtools` (development versions) and pandoc
  3.1.3 in the chat; `ggiraph` 0.9.7, `gdtools` 0.6.0 and pandoc 3.10 on
  the project machine)* (R 4.3.3, `glmnet` 4.1.8 in the
  chat; R 4.5.2, `glmnet` 5.0 on the project machine; `ggplot2` 3.4.4 in
  the chat, 4.0.3 on the project machine; the chat cannot install a
  package from CRAN). The project-machine
  run is the record. A chat cannot rebuild every input; it tests on
  made-up records.
  *(2026-11-26, ts1 of task 19.2: neither the cloud workspace nor the
  shell of the desktop app has R; `apt` gives R 4.3.3 and some R
  packages (`htmlwidgets` 1.6.4, `plotly` 4.10.4, `sf` 1.0-15,
  `ggplot2` 3.4.4); `leaflet`, `leaflet.providers` and `ggiraph` are
  not in `apt` and are built from GitHub; CRAN is blocked.)*
- **A forecast in a Decision can be wrong** (Decision 20: "robust" was
  named as likely; the result was "sensitive"; Decision 24 point 1 expected
  slope or TRI to stay). Record the result; do not change the Decision text.
- **An inference is not a check.** When a fix targets one band or table,
  check the others for the same cause.
- **One letter code can name two process choices.** Write the task with the
  code ("s1 of task 13.2").
- **Table numbers are not unique keys.** Refer to a table by its full file
  name.
- **A web page read through a fetch can give a summary only.** Mark such an
  entry in `references.md`.
- **A short answer of the author can be read in two ways** (task 15.1: "n5,
  22."). State the reading in the reply and in the change log.
- **A chosen option can conflict with the reasons of another chosen
  option** (task 15.1: f3, a value map, against the reasons of c1 and e1).
  Raise it before the Decision is written.
  *(2026-11-26, task 19.3: an option can also conflict with a fixed point
  of a Decision — mb1, as the chat first wrote it, took the title and the
  sources out of the map file against Decision 29 point 10 (T2). Read the
  points that an option touches before the option is raised.)*
- **Two outputs that are safe alone can link a name to a state together**
  (task 15.2: r2 with the reserve table and the median; the hatch with
  the reserve outlines). Check each new published output against the
  others, as for a total next to a `<3` value.
- **"r2 not published" is a result, not an error.** With 55 of 56 reserves
  above the median, a count of the 2 × 2 table is below 3 (Decision 25
  point 9).
- **The console of STEP 15.2 prints the reserve table** (names and values;
  publishable). A block marked "NOT FOR THE DOCS" (z1) can come to a chat,
  but its names go into no doc.
- **The Phase-1 documents are not an input** (the author, 2026-11-07: "This
  is not Phase 1 and it is a different project"). Do not raise a
  discrepancy inside them. Decision 26 x1 removed the Phase-1 comparison.
- **A sparse 0/1 Gi\*:** at 104 of 6,969 cells, the normal approximation is
  far from the exact p, and no cell can be a cold spot (Decision 26 point
  6). A text about the tiger Gi\* says so.
- **A widget file can hold large fonts** (2026-11-26, task 19.3). In the
  chat's test (`ggiraph` 0.9.8.36, a development version), the default
  font set put font files into the chart file (9.2 MB);
  `MAP_FIG01_FONT_FILE <- FALSE` keeps them out (fn1; 207,062 bytes on
  the project machine with `ggiraph` 0.9.7).
- **The SVG id of a `ggiraph` chart** (`canvas_id`) must differ from the
  element id of the widget; else the browser gives a script error.
- **The highlight of `leaflet`** (`highlightOptions`) sets the style of the
  creation again on mouse-out. If a hook changes the colours, the hook
  also holds the highlight (fs2 of task 19.3).
- **A map with its controls at the minimum zoom needs a taller frame on a
  phone** (mp1 of task 19.3: 780 px below 768 px of screen width). The fit
  of `map_fit_js()` keeps the controls off the bounds of the first view
  only; after a zoom or a pan a control can cover a reserve.
- **A check of a widget file reads the parsed JSON** (task 19.4). The
  serializer writes `</` as `<\/`; the scripts of a library hold tags as
  text (`leaflet-providers` holds an `<img>` with a web address in the
  credit of another basemap); `ggiraph` escapes each hover text twice in
  its SVG.
- **The layers control of `leaflet` lists numeric group names in
  ascending order** (2014, 2018, 2022 from the top), whatever the order of
  the call; the first group of the call is the one selected (fg1).
- **The markers of `leaflet` are two plain arrays** (2026-11-28, task
  20.1). `addCircleMarkers()` writes `lat`, then `lng`, as two arguments
  of the call, not as an object with the names `lng` and `lat` (as the
  polygons and the lines). A check that looks for lng/lat objects does
  not see a marker. `map_widget_points()` and `map_qa_points()` get a
  path for the markers in task 20.2 (kp1).
- **The highlight of `leaflet` brings a feature to the front** on
  mouse-over and does not put it back on mouse-out (only `sendToBack`
  moves it). With one pane, a hovered cell stays above the hatch and the
  outlines. A pane for each layer keeps the order (pn1 of task 20.1).
- **`addLegend()` draws a square of one colour** for each class (the
  colour is the CSS `background`). It cannot show a dashed line, a ring
  or a size. The maps of `fig_03`–`fig_08` have a legend of own HTML
  (lg2 of task 20.1).
- **The PNG file of `fig_03` fills the reserves and draws no outline**
  (2026-11-28, task 20.2): `geom_sf(data = res_net, fill =
  FIG_RESERVE_FILL, colour = NA)` in `scripts/07` STEP 12.7. Read the
  drawing code of a PNG file before a map layer takes its style (cc1);
  the chat once said the opposite in a question.
- **A fill makes the whole polygon take the pointer** (2026-11-28, task
  20.2). With `fill = TRUE`, the hover and the popup of a reserve work
  on its whole area (oh2). The `svg` element of each map pane has
  `pointer-events: none` (the CSS of Leaflet), so a feature in a lower
  pane still gets the pointer where a higher pane has no feature.
- **`leaflet` writes a fill colour and an opacity also with `fill =
  FALSE`** (2026-11-28, task 20.2): the line colour and 0.2. A check of
  "no fill" reads `fill`, not `fillOpacity`.
- **`SDM_ID_BASE` is in `R/00_functions_sdm.R`, not in `R/00_config.R`**
  (2026-11-29, task 20.3): a script that rebuilds a 0.2° cell from its id
  sources that file. `viridisLite` gives colours with an alpha (8 hex
  digits); a map writes 6. A legend with an SVG gradient needs `url(#id)`,
  which the legend check refuses: the colour bar of `fig_05` is small
  rectangles.
- **A `leaflet` layer id is unique in its kind of layer** (2026-11-29, task
  20.4): a second shape with the same id takes the place of the first. A
  line drawn twice (a casing below a coloured line, as in `fig_07`) has an
  id on one of the two only.
- **"°" as a character and "\u00b0" as an escape are not identical in an
  R session that does not use UTF-8** (2026-11-29, task 20.4). The project
  machine uses UTF-8 (R 4.5.2 on Windows), so both pass there; a test that
  compares the two can fail in another session. Write the escape in code
  that a test compares.
  *(2026-11-29, task 20.5: the en dash of the code of task 20.4 is now an
  escape too. The QA code of the maps as a whole needs a session that
  uses UTF-8: with the C locale, several hand-made cases of STEP 20.4
  fail.)*
- **A map with the reserve outlines and the state lines starts at about
  4 MB** (2026-11-29, task 20.4): `fig_02` 4.03 MB, `fig_08` 4.38 MB. A
  size forecast starts from this, then adds the own layers and the hover
  texts.
- **Inline code on a page of the site does not wrap** (2026-12-01, task
  21.1): the CSS of Quarto gives `code` the style `white-space: pre`, so a
  long file name in code font makes a page wider than a narrow screen;
  `overflow-wrap` alone does not change it. A width in `ch` is a count of
  the "0" glyph, not of characters: at the 17 px text of the site, 60ch
  holds about 78 characters and 75ch about 97 (the chat's measure).
- **A new entry of `references.md` needs a tag line** (2026-12-04, rl2 of
  task 21.5): its first line is `<!-- ref: <type> -->` (paper, data,
  software, news, forum, or dup), and it needs a note "Verified <date>" or
  "Not verified". Else the guards of STEP 18.1 stop the run. A second entry
  of the same document gets `dup`.
- **The line ends of the map files** (2026-12-05, le1 of task 22.1): R on
  Windows writes the map files with CR LF, and `* text=auto` would store
  them with LF, so the files in git and on GitHub Pages would not have the
  MD5 of `tbl_21`. `.gitattributes` holds `site/widgets/*.html -text`; a new
  map file is added with its line ends. A file of another type that the QA
  checks by its MD5 needs the same line.
- **The result of a GitHub Action** (2026-12-09): the docs record the
  result of an Action only after the chat reads the run in the public run
  list (`https://api.github.com/repos/K-bsub/tiger-network/actions/runs`):
  the workflow, the commit and the conclusion. On 2026-12-07 the chat
  recorded "passes" for `check-site.yml` from "It worked.", but the file
  was not in the repository and the Action had not run.

---

## Weekly log (newest first)

*(Weeks 0–13: git history, and the change log of `methodology.md` with its
archive.)*

### Week 21 — the author's text, the Limitations, the reference list, the narrow screen and the accessibility check · 2026-12-01 to 2026-12-05
- Entry state: Week 20 complete and pushed (`ebd5f24`).
- Did: task 21.1 the process choices; task 21.5 the reference check (batches
  1–11, all 29 sections; rc1), the Limitations (lm1), the reference list
  (rl2); task 21.6 the narrow screen (tc2, nw1 (i)–(iii), dc1, tb1, the
  legend button, ft1, opaque cells); tasks 21.2–21.4 the author's texts on
  the pages, the A8 keys (`site_vars_text()`), the US spelling on the site
  (also in the PNG files: scripts/07, 09 and 10 run again, the same
  results); task 21.7 the accessibility check, the keyboard check, the skip
  link and the focus outline of the maps; task 21.8 the docs and the Week-22
  plan.
- Decisions made: none. Choices: task 21.1 or2, lp1, hd1, tc2, nw1, dn1,
  wk1; task 21.5 pd1, uv1, rf1, rg1, li1, rc1, lm1, rl2; task 21.6 dc1, tb1,
  hl2, the legend button and ft1; tasks 21.2–21.4 the author's texts, A8
  (keep all), f1, s3, sp3, dr2, dd1, all US spellings; task 21.7 sk1, ft1,
  hv1, kb2, fv1.
- Outputs: `site_vars_text()` and `site_vars_refs()` and the reference list
  in `R/00_functions_site.R`, the checks n and o of STEP 18.2; the hover
  labels, the legend button, the focus outline and the chart text in
  `R/00_functions_map.R`; the `SITE_*` and `MAP_*` settings of Week 21 in
  `R/00_config.R`; the published texts of scripts/07, 09 and 10; the seven
  pages; `site/_quarto.yml` (the text width, the narrow frame, the skip
  link); `site/_variables.yml` (84 keys); `tbl_20_site_qa.csv` (80 rows);
  `tbl_21_map_qa.csv` (258 rows); the six PNG files of `fig_03`–`fig_08`;
  `tbl_03_notes.md`. Commits by the author: `0297ca0`, `4e33b1b`, `69865d7`;
  `b19d232` and the commits of 2026-12-05 to `2b419a0`; `cdee491`,
  `6749599`, `4495eb6`; `bd7ba0d`, `f6937f9`, `89652fc`. The commit of the
  docs of task 21.8 is task 21.9.
- Errors of the chat: the literal minimum zoom in two made-up maps of STEP
  19.2; the tc2 rule for paragraphs and list items only (dc1, tb1); the
  count of the notes (22, then 23); s3 offered without the PNG files and the
  note file (sp3).
- Carried forward / next session: task 21.9 (the commit of the docs); then
  Week 22, task 22.1.
### Week 20 — the interactive maps of `fig_03`–`fig_08`, their QA and the layout · 2026-11-28 to 2026-11-29
- Entry state: Week 19 complete and pushed (`cf1bf3d`, `2717e71`).
- Did: task 20.1 the process choices of the maps; task 20.2 `fig_03`
  (STEP 20.1) and the QA STEP 20.4, with the path of the markers in K1;
  task 20.3 `fig_04`–`fig_06` (STEP 20.2); task 20.4 `fig_07` and `fig_08`
  (STEP 20.3); task 20.5 the checks across the map files (R13, the sizes,
  the frames); task 20.6 the layout in a wide window and the placeholder
  notes; task 20.7 the docs and the Week-21 plan.
- Decisions made: none (Decision 29 fixes the layers). Choices: task 20.1
  wk1, sp1, ro1, oh1, hf1, tx1, ec1, lg2, mk1, pm1, lc2, pn1, rn1, cc1,
  rg1, kp1, fh1, hs1; task 20.2 so1, cf2 with fo1, oh2, cv1, rd1 (cf2 is
  not the chat's recommendation); task 20.3 co1, ca1, sr1, and wk1 again
  (task 20.4 stays in Week 20); task 20.4 nz1, and im1 (a change of the
  chat to check b, stated before the run); task 20.5 r1, ro1, pz1, fa1;
  task 20.6 ly1, ph1, nl0, cw1.
- Outputs: STEPs 20.1–20.4 of `scripts/12_build_maps.R`; the sections of
  tasks 20.2–20.5 in `R/00_functions_map.R`; `site_vars_fig03()`,
  `site_vars_fig04()`, `site_vars_fig06()`, `site_vars_fig07()` and the
  new checks of STEP 18.2 in `R/00_functions_site.R` and `scripts/11`; the
  `MAP_*` blocks of tasks 20.2–20.5 in `R/00_config.R`; `site/widgets/`
  (8 files), `site/_variables.yml` (65 keys), the frames of the
  Connectivity, Habitat and Check pages, the CSS rule of the frames and
  `grid: body-width` in `site/_quarto.yml`; `tbl_21_map_qa.csv` (257
  rows); `tbl_20_site_qa.csv` (72 rows); the docs. Commits by the author:
  `2c1e752`; `ddef281`, `cf30d99`, `32c0697`; `a11abf0`, `4ae8789`,
  `1292ba0`; `9bd9b8d`, `e221c21`, `51ecc50`; `9c12e6d`, `7bd7bd4`;
  `7d1655b`, `0d81d33`, `89519fc`. The commit of the docs of task 20.7 is
  task 20.8.
- Gotchas found: see "Known gotchas" (the arrays of the markers; the
  pointer and the panes; a fill with `fill = FALSE`; `SDM_ID_BASE`; the
  colours of `viridisLite`; a gradient in a legend; the layer id of
  `leaflet`; "°" as an escape and the UTF-8 session; the start size of a
  map).
- Errors of the chat: the question cf of task 20.2 (the PNG file of
  `fig_03` has a reserve fill); the size forecasts of `fig_03` (1 byte),
  `fig_07` and `fig_08`, and the count forecast of STEP 20.4 in task 20.4;
  the en dash of the code of task 20.4 (fixed in task 20.5). Found by the
  chat's own tests before delivery: `SDM_ID_BASE`, two made-up tables, the
  "°" escape.
- Carried forward / next session: task 20.8 (the commit of the docs of
  task 20.7, by the author); then Week 21, task 21.1. For Week 21: the
  author's text, the edit of the drafts, the Limitations (the sizes, R13),
  the narrow screen (nl0), the column of the Story page.

### Week 19 — Decision 29, the interactive `fig_01` and `fig_02`, and their QA · 2026-11-26 to 2026-11-27
- Entry state: Week 18 complete and committed (`3bac6f1`, pushed).
- Did: task 19.1 Decision 29; task 19.2 the process choices; task 19.3
  STEP 19.1 (the chart and the map; the frames, the captions and the
  descriptions of the Growth page; `site/_variables.yml`); task 19.4 STEP
  19.2 (the QA of the map files) and the checks of STEP 18.2; task 19.5
  the docs and the Week-20 plan.
- Decisions made: **Decision 29** (A1, B1, P4 with P4a, N1, S3 with Sf1,
  G2, C2, Q2, H3, T2, Z2, D1, K1; R11 and R13; B1, P4 with P4a and H3 are
  not the chat's recommendation). Choices: task 19.2 mt1, ch1, bm1, zm1,
  sc1, nm1, lv1, fg1, fr1, hv1, rd1, ht1, sz1, vy1, ck1, rv1, ts1; task
  19.3 fn1, qw1, mb1 with t2a, mp1, fs2 (fs2 changes fg1).
- Outputs: `scripts/12_build_maps.R` and `R/00_functions_map.R` (new); the
  blocks `MAP_*` and `MAP_QA_*` and the list `SITE_MAPS` in
  `R/00_config.R`; the changes of `scripts/11` and
  `R/00_functions_site.R`; `site/widgets/` (2 files),
  `site/_variables.yml`, the Growth page; `tbl_21_map_qa.csv`;
  `tbl_20_site_qa.csv` (57 rows); `renv.lock` (29 packages added); the
  docs. Commits by the author: `7cae6de`, `ac2f48a`, `689d999`; the
  commits of tasks 19.3–19.5 are task 19.6.
- Gotchas found: see "Known gotchas" (the fonts in a widget file; the SVG
  id; the highlight of `leaflet`; the frame on a phone; the parsed JSON;
  the order of the layers control; an option against a fixed point of a
  Decision).
- Errors of the chat: mb1, as first raised, took the title and the sources
  out of the map file against Decision 29 point 10 (corrected to t2a
  before the run); the draft caption of `fig_01` said that the titles of
  the panels count the reserves with no value (they count 9 of 10:
  Sundarbans has no panel; found in the console text of the run); the
  link text "Static version (PNG)" of fr1 for a GIF file. Found by the
  chat's own tests before delivery: the font files in the chart file, the
  script error of the SVG id, the page padding of `htmlwidgets`, the scan
  that read the text of a script, the hover texts escaped twice, the
  reset of the highlight, the tie of the two fits at the minimum zoom.
- Carried forward / next session: task 19.6 (the commits and the push, by
  the author); then Week 20, task 20.1.
  *(2026-11-28: task 19.6 done on 2026-11-27 — `cf1bf3d`, `2717e71`.)*

### Week 18 — the open items and the site skeleton (Decision 28) · 2026-11-21
- Entry state: Week 17 complete and committed (`0ee2243`, pushed).
- Did: task 18.1 the forks of the four open items; task 18.2 the `I()`
  edit and the author's console check (split point `eb9557d`,
  `b6ce1a6`); task 18.3 Decision 28; task 18.4 the process choices; task
  18.5 STEP 18.1 and the seven pages; task 18.6 STEP 18.2 (the QA) and the
  pin of Quarto; task 18.7 the docs close and the Week-19 plan.
- Decisions made: **Decision 28** (a3 with t1 and m1; b3 with P1, S1 and
  n2; c1; d1; e1; f2; the readings R7–R10; a3 and d1 are not the chat's
  recommendation). Choices: task 18.1 a1, b1, c3, d1; task 18.4 s1, f1,
  n1, p1, l1, w2, d1, t1, m1, r1, h1; task 18.6 q1, x1, c1, v1; task 18.7
  W19a.
- Outputs: `scripts/03` (`I()`); the blocks `SITE_*` and `SITE_QA_*` in
  `R/00_config.R`; `R/00_functions_site.R` and `scripts/11_build_site.R`
  (new); the seven pages, `site/figures/`, `site/tables/`;
  `tbl_20_site_qa.csv`; `publish.yml` (Quarto 1.10.18); the live skeleton;
  the docs. Commits by the author: `eb9557d`, `b6ce1a6`, `90ac814`,
  `c908447`.
- Gotchas found: see "Known gotchas" (the render is a Terminal command;
  compare a text file by its bytes; `paste0()` of an empty vector;
  `sort()` and the locale; the protected `.github/workflows/`; `xml2` and a
  page with no charset; the HTML comments of a page are public; a new QA
  table and the list of the Data page).
- Errors of the chat: the docs gave line 101 for the call of `scripts/03`
  (it was line 103); the text of choice t1 of task 18.4 said 73 tables
  (74). Found by the chat's own tests before delivery (each in the change
  log): the `paste0()` guard, the comparison of a non-ASCII text, the sort
  by locale, the test text "0.123 N-S", a raw degree sign in the code.
- Carried forward / next session: the docs commit (task 18.8, by the
  author); then Week 19, task 19.1 — Decision 29.

### Week 17 — SDM-based resistance and the circuit-theory check (Decision 27) · 2026-11-14 to 2026-11-15
- Entry state: Week 16 complete and committed; the text fix before Week
  17 (`e2cc37c`, `e207687`).
- Did: task 17.1 Decision 27; task 17.2 the process choices; task 17.3
  STEP 17.1 (the surfaces, the graph, the cells of the reserves); task
  17.4 STEP 17.2 (phase 1: the circuit and the paths); task 17.5 STEP
  17.3 (point 7; `fig_07`, `fig_08`); task 17.6 STEP 17.4 (the QA of
  phase 1; NT1); task 17.6b STEP 17.5 (phase 2, point 8, its QA); task
  17.7 the docs close and the Week-18 plan.
- Decisions made: **Decision 27** (a2 with k1, b3, c1, d3 with t1, e1 and
  e3 in two phases, f1, g3 with F2, h1; P1b, P2c, Z1, P3a; e1 and e3, g3,
  P1b and F2 are not the chat's recommendation). Process choices: task
  17.2 s1, f1, n1, w1, p1, h1; task 17.5 TB1, CC1, FC1, PL1, L7a, L8a,
  FR1, SZ1, the readings R3 and R4, LS1; task 17.6 QS1, QE1, QP1, QO1,
  QT1, QF, NT1; task 17.6b R5, R6, F2a, T2a, Q2a, RS2; task 17.7 "W1 +
  W2".
- Outputs: the `SDMRES_*` block in `R/00_config.R`;
  `R/00_functions_circuit.R` (new; with the QA second path) and
  `fig_frame_paths()` in `R/00_functions_fig.R`;
  `scripts/10_check_sdm_connectivity.R` (new; STEPs 17.1–17.5;
  `RUN_PHASE2 = TRUE`); `Matrix` in the `scripts/00a` list; the surfaces,
  the paths and the currents under `data/processed/` (gitignored); eight
  `tbl_19_sdmres_*` tables; `fig_07_sdm_current.png`,
  `fig_08_sdm_paths.png`; the docs. Commits by the author: `977d128`,
  `0fc73be`, `48c672b`, `6447076`, `c782e8d`, `041e3c4`, `6aa8b59`,
  `d7cc9b2`, `fc479f0`, `f9856d8`, `5f29355`, `4454621`, `422ca5f`.
- Gotchas found: see "Known gotchas" (`gdistance` grounds the last cell;
  a CSV keeps 15 significant digits; `ggplot2` 4.0 names the layers; a
  git command from the chat's shell can leave a lock file; a push under
  `site/` deploys the site; Windows line endings).
- Errors of the chat: two counts in the text of Decision 27 (points 9 and
  10: 97 for 94; D1, D2); a frame test that `ggplot2` 4.0 broke; the
  ranks of point 7 gave two values to costs equal but for the last bits
  (NT1), with a wrong forecast of the ties and too large an estimate of
  the change of ρ; a file name in the handoff (`scripts/09` for
  `scripts/10`). Errors found by the chat's own tests before delivery are
  in the change log. Each is recorded there.
- Carried forward / next session: the commit of task 17.7 (task 17.8, by
  the author); then Week 18, task 18.1 — the forks of the four open items;
  then Decision 28. The caption drafts of `fig_03`–`fig_08` (the author's
  edit; Week 20, or page text by Decision 28).

### Week 16 — Stage 3: Decision 26, the Gi*, the figures and the QA · 2026-11-07
- Entry state: Week 15 complete and committed (`7ae300a`).
- Did: task 16.1 Decision 26; task 16.2 the process choices and Amendment
  1; task 16.3 STEP 16.1 (the four Gi*; `tbl_18_gistar.csv`); task 16.4
  STEP 16.2 (`fig_04`, `fig_05`, `fig_06`); task 16.5 STEP 16.3 (QA 113 of
  113); task 16.6 the docs close and the Week-17 plan.
- Decisions made: **Decision 26** (x1, a3, b1 with C1-2, c1, d1 (k1, q2),
  e1, m1, f1, s2 with L1 and S-a, w1, g1; a3, s2 and C1-2 are not the
  chat's recommendation) and **Amendment 1** (A1). Process choices of task
  16.2: s1, f1, p1, r2, n1, t1, g1, z1, c1, h1, k1, d1, q1. The author:
  the readings of task 16.3 and k-a; "Looks good" (task 16.4); R4 (Week
  17 works on the SDM-based resistance; Stage 4 moves to Weeks 18–21) and
  S1 (task 16.6).
- Outputs: the `GISTAR_*` block and the figure settings in
  `R/00_config.R`; `R/00_functions_gistar.R` (new; with the QA second
  path) and `R/00_functions_fig.R` (new); STEPs 16.1–16.3 in `scripts/09`;
  the four Gi* layers under `data/processed/` (gitignored; the tiger
  layers never committed); `tbl_18_gistar.csv`, `tbl_18_gistar_qa.csv`;
  `fig_04_suitability_classes.png`, `fig_05_suitability_value.png`,
  `fig_06_effort_gistar.png`; the docs; the `scripts/00a` list (S1).
- Gotchas found: see "Known gotchas" (a distance in EPSG:7755 is not a
  distance on the Earth; QA check (c) counts the files that exist when the
  STEP runs; at 50 km no effort cell is `cold`; the figure text is in the
  image; the chat's tests use `ggplot2` 3.4.4).
- Errors of the chat: Decision 26 point 4 put the distance in EPSG:7755
  while its counts came from the sphere (Amendment 1); the run
  instructions of tasks 16.3 and 16.4 said that QA tables would not
  change; the cause given for "66 to 67" (corrected in task 16.4); the
  cell range 396–488 km² (the model cells give 404–489 km²). Each is in
  the change log.
- Carried forward / next session: the commit of task 16.6 (task 16.7, by
  the author); then Week 17, task 17.1 — Decision 27. The caption drafts
  of `fig_03`–`fig_06` (the author's edit; Week 20).

### Week 15 — Stage 3: Decision 25, the prediction and the reserve check · 2026-10-31 to 2026-11-01
- Entry state: Week 14 complete and committed (`30a512d`).
- Did: task 15.1 Decision 25; task 15.2 the process choices and Decision
  25 point 9; task 15.3 STEP 15.1 (the prediction, the gate open); task
  15.4 STEP 15.2 (the reserve check: r1 "agrees", r2 not published, z1 0;
  the reserve table); task 15.5 STEP 15.3 (QA 84 of 84; the information
  count); task 15.6 the docs close and the Week-16 plan.
- Decisions made: **Decision 25** (a1, b2, c1 with n5, d1, e1, f3 with two
  figures, t1, h1; f3 and the two-figure form are not the chat's
  recommendation; point 9, added in task 15.2: y1, z1). Process choices of
  task 15.2: w1, l1, n1, c1, t1, k1, e1, p1, q1. The author: the
  information count (task 15.5) and m1 (task 15.6).
- Outputs: a Decision-25 block in `R/00_config.R`; `RUN_FIT`, STEPs
  15.1–15.3 and the STEP-14.3 changes in `scripts/09`; 25 functions in
  `R/00_functions_sdm.R` (8 for STEP 15.1, 9 for STEP 15.2 and 8 for the
  QA, each set with its hand-made case) and two field lists; `data/processed/sdm_prediction_cell02.csv`;
  `tbl_16_sdm_prediction.csv`, `tbl_16_sdm_reserve_check.csv`,
  `tbl_16_sdm_pred_qa.csv`, `tbl_17_reserve_suitability.csv`; the docs.
- Gotchas found: see "Known gotchas" (a short answer read in two ways; a
  conflict between two chosen options; two outputs that link a name to a
  state together; `RUN_FIT`; the QA second path; the centre rule; "r2 not
  published").
- Errors of the chat: the fork text of d1 named a table of cell id →
  class + flag (the value was also needed; Decision 25 point 4 adds it);
  points 1–8 of Decision 25 did not see that r2, the reserve table and the
  hatch can link a reserve name to a presence state (point 9 closes it);
  the first example of the r2 counts in the QA hand-made case was
  symmetric and could not catch a swap (changed before delivery). Each is
  in the change log.
- Carried forward / next session: the commit of Week 15 (task 15.7, by
  the author); then Week 16, task 16.1 — Decision 26.

### Week 14 — Stage 3: Decisions 23–24, the model and the QA · 2026-10-18 to 2026-10-25
- Entry state: Week 13 complete and committed; outcome `no_1km_model`.
- Did: task 14.1 Decision 23; task 14.2 the process choices, the
  iNaturalist background (`scripts/08` STEP 13.3 again) and the header and
  35 guards of `scripts/09`; task 14.4 the count (STEP 14.1) —
  `planned_model`; task 14.3 Decision 24; task 14.5 the fit (STEP 14.2);
  task 14.6 the QA (STEP 14.3); task 14.7 the docs close, the Week-15 plan
  and the cleanup of `methodology.md` and this file.
- Decisions made: **Decision 23** (a2, b3, v1, c1, r2, s1, m1, e1, f2;
  f2 is not the chat's recommendation) and **Decision 24** (c1, z1, k1, f3,
  b1 with b2 as a sensitivity run, a1, v1, g2, r3, s3, m1). The process
  choices are listed under "Current state".
- Outputs: `scripts/09_model_suitability.R`, `R/00_functions_sdm.R` (new);
  two `SDM_*` blocks and two QA tolerances in `R/00_config.R`; seven
  `tbl_16_*` tables; the grid, the cell-id raster, the covariate table and
  the model file under `data/processed/`; `renv.lock` (`maxnet`, `glmnet`).
- Gotchas found: see "Known gotchas" (the polygon ring, the QA one run
  late, renv and `scripts/00a`, the `git status` list, the Boyce tie rule,
  the fits in each run, the package versions).
- Errors of the chat: the Decision-24 fork text said "eight covariates"
  (nine candidates); a quote of Roberts et al. 2017 was a summary (fixed
  before delivery); the run instructions of task 14.2 said that no table
  would change (`tbl_15_occ_qa.csv` changed); the expected `git status`
  list of task 14.5 assumed a commit; process choice t1 said that the
  correlation table shows the kept candidates; the estimates of task 14.6
  (checks and time) and its function count. Each is recorded in the change
  log.
- Carried forward / next session: the author commits Week 14 (task 14.8);
  then Week 15, task 15.1 — Decision 25.

## Template — copy this block for each new week

### Week N — <topic> · <date>
- Entry state:
- Did:
- Decisions made:
- Outputs:
- Gotchas found:
- Errors of the chat:
- Carried forward / next session:
