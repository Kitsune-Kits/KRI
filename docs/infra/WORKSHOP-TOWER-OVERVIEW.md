successfully downloaded text file (SHA: 255b6d439daebff8292668a682bcfa47401546b8)successfully downloaded text file (SHA: 1537a7bf29754226e3b1ec514e55baf2f8b6b811)successfully downloaded text file (SHA: 75f5a9afbdc1be02dc79863d27623bb76963e0f2)successfully downloaded text file (SHA: c356f569e3d3389205cba2ef4e313f2418d38bf3)# Workshop Tower Organization — Overview

Status: ratified 2027-01-01 by the Architect's word, from the Pocket Forge session. GitHub is canonical. This is the top-level map of the forge's BaBo storage towers; per-tower drawer layouts live in their own docs (linked below).

## 1. The storage system

All towers are **BaBo organizer** builds (MakerWorld, Willi 3D): stackable modules with drawers in **30 / 60 / 90 mm** heights, in **dual / mono / slot** configurations. Each module's drawer grid is **8 × 7 units of 30 × 30 mm** (a 30 mm drawer module has 240 × 210 × 30 mm usable). Inserts are sized in whole 30 mm units (e.g. the BaBo nozzle insert is 2×2 = 60 × 60 mm), and the original BaBo drawer modules take a **5×5 Gridfinity adapter** (41.5 mm pitch). We print custom BaBo inserts for every part, so all dimensions are read as **unpacked part sizes**, verified against the physical part before an insert is cut.

## 2. Tower map

### Tower A — Babo AMS tower (2× AMS 2 Pro stackers + 1× AMS HT stacker)

Full layout: [AMS-TOWER-DRAWER-PLAN.md](AMS-TOWER-DRAWER-PLAN.md). Top to bottom, by frequency of use:

1. AMS HT stacker
2. 30 mono — PTFE tubes + desiccant pouches (flat)
3. 30 slot — filament swatch book (MakerWorld #468999)
4. 30 mono — bus cable + AMS tools
5. 60 mono — Easyspooler Babo insert
6. AMS 2 Pro stacker 1 → 60 dual (feeder + hub) → 60 mono (heating unit)
7. AMS 2 Pro stacker 2 → 60 dual (feeder + hub) → 60 mono (heating unit)

### Tower B — H2 3D printing tower (H2D / H2C)

Full layout: [H2-TOWER-DRAWER-PLAN.md](H2-TOWER-DRAWER-PLAN.md). Top to bottom, by frequency of use:

1. H2 printer stacker
2. 30 mono — daily drawer: cutters, PTFE tubes, scraper (flat), print-finishing kit contents, adhesives (3× glue stick + 2× liquid glue)
3. 30 dual — hotend area, per side: left = left hotend + left heating assembly + silicone socks (left-only on H2C) + wiping pads/sponges/flow blockers; right = H2C induction hotend right + FAH029
4. 30 dual — small fans (hotend cooling + MC board)
5. 60 mono — part cooling fan · 6. 60 dual — chamber fans (exhaust + heat circulation)
7. 90 mono — induction heating assembly right · 8. 90 mono — air filter

### Build plates — H-series plate module

The H2 tower base gets the **[BaBo duo] plate module H-series** ([MakerWorld #1680904](https://makerworld.com/en/models/1680904-babo-duo-plate-module-h-series)): holds **up to 10 H-series build plates** (H2D plate spans the 350 × 320 mm build area), with BaBo insert space in the front area for plate-adjacent small parts. Cutting/laser plates fit too.

## 3. Conventions

- Drawer heights budget the **unpacked part in its flattest stable orientation**; packaging sizes are ignored except where flagged.
- Estimates derived from the BaBo 30 mm unit grid and Gridfinity 41.5 mm pitch are marked **verify** in the per-tower docs; measure the physical part before cutting an insert.
- Consumables shared across machines (PTFE tubes, desiccant, cables) live in the top 30 mm drawers of each tower for daily access; failure spares sit lowest.
