# Sensitive Data Policy

**Status:** Active — applies from Week 1 onward
**Applies to:** all branches and all published outputs

---

## 1. Why this document exists

Precise location data for tigers carries a poaching and disturbance risk, as it
does for any large cat. The risk here is **lower than for pumas** in the Bay Area
project, for two reasons: the analysis is at reserve scale (not sub-reserve), and
tiger reserves are already public, mapped places. But GBIF still holds some
precise occurrence points, and this repository is public and permanent. A
lightweight guard is therefore kept, adapted from the Bay Area policy.

This project is public. Anything committed or rendered to the site is
permanently public. Treat every commit as irreversible.

---

## 2. Data sensitivity tiers

| Tier | Definition | Examples | Handling |
|---|---|---|---|
| **T0 — Open** | Public, no location risk | Reserve boundaries, roads, land cover, DEM, census tables | Normal use |
| **T1 — Open, coarse** | Public but already obscured at source | iNaturalist tiger records (obscured), GBIF records with high `coordinateUncertaintyInMeters` | Normal use; document the obscuring |
| **T2 — Sensitive** | Precise unobscured locations of a sensitive species | Any precise tiger detection at sub-reserve precision | Not published at native precision |

There is no T3 (partner data) in this project — it uses public open data only.
If partner or telemetry data is taken up in a future phase, add a T3 tier and a
written agreement, following the Bay Area policy §4.

---

## 3. Hard rules

- [ ] **Published continuous surfaces are generalised to ≥1 km.** This covers SDM
      suitability, KDE, and resistance rasters. Enforced in code by
      `assert_publishable_rast()`.
- [ ] **Published occurrence products are aggregated**, never raw points — to
      reserve level or grid cell. Enforced by `assert_no_raw_points()`.
- [ ] **No precise coordinates in any figure, table, caption, popup, or commit
      message.**
- [ ] **Modelled least-cost paths and road crossings are published at a
      generalised position** (Decision 20, `docs/methodology.md`). A path is
      a modelled line from public data (T0); it is not a tiger location. A
      road crossing or a pinch point is given as a 10 km grid cell with its
      state and district, in every committed table, figure, caption and
      popup. The 1 km cells stay in a gitignored layer under `data/`. Path
      lines are drawn in static figures at national scale only; a path layer
      that a reader can zoom or download needs its own rule first. Each
      published path or crossing is labelled as modelled, not observed.
      Enforced in code by `assert_publishable_table()`.
      *(Amended 2026-11-26, Decision 29 point 3 (P4a): the 10 km position
      stays for the road crossings and the pinch points. The Stage-2 paths
      are also in the interactive maps of the story site, as built (1 km),
      with a maximum zoom; this replaces "Path lines are drawn in static
      figures at national scale only". A map file holds the coordinates,
      so a reader with a road layer can find a modelled crossing to about
      1 km. Each path line is labelled as modelled, not observed. The check
      of the coordinates of a map file is Decision 29 point 13.)*
- [ ] **Watch small-n.** A reserve or cell with very few underlying records can
      reverse-narrow a location. `warn_small_n()` flags these; suppress or
      coarsen before publishing.
- [ ] **Check before every commit** that nothing under `data/restricted/` is
      staged: `git status --short`.

*(2026-12-01, pd1 of task 21.5: a sentence on a "Bobcat-style finer
publication" at reserve scale is deleted. It added no rule: the second
rule above allows values at reserve level, the rule "Watch small-n" limits
them, and the first rule holds for each published continuous surface. Its
term came from the Bay Area project and was not defined here. The old text
is in git history.)*

---

## 4. Accidental disclosure

If precise sensitive data is committed:

1. Do not simply delete it in a new commit — the history retains it.
2. Rewrite history (`git filter-repo`) or, if the repository is small and young,
   delete and recreate it.
3. Force-push, then confirm the data is gone from all branches and any fork.
4. Log the incident and the remediation in `docs/methodology.md`.
