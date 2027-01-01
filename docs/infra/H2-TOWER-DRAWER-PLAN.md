successfully downloaded text file (SHA: be81f7eb0bc6fb834dbfa2b6c3faf48222166914)successfully downloaded text file (SHA: 9d7017b6b1ead99f015fd4b1f1b93a4997a5f4ea)successfully downloaded text file (SHA: 4e63cd1403f5f28de117373c94e129366e1ecc37)successfully downloaded text file (SHA: b3f002d22a29e600938520168d67aa9b4121bbd4)successfully downloaded text file (SHA: 5d0616a1198d150136b4455abcf7d3d6f8a3a17a)successfully downloaded text file (SHA: b637140d6fbdfa3aa444313738e66cb447c18cec)successfully downloaded text file (SHA: a178ddcb339b2e3e4b174889af8a07efe33b0d6f)# H2 Tower Drawer Plan — 3D Printing Tower (H2D / H2C spares)

Status: ratified 2027-01-01, amended 2027-01-01: hotend area consolidated into a per-side 30 dual (socks left-only on the H2C); liquid glue + glue sticks (3 sticks / 2 bottles), scraper, and finishing-kit contents moved into the daily 30 drawer; dimensions read as unpacked part sizes on the BaBo 30 mm / Gridfinity 41.5 mm insert basis (custom Babo inserts) by the Architect's word, from the Pocket Forge session. GitHub is canonical. Drawer grid: 30 / 60 / 90 mm heights in dual, mono, and slot configurations. Ordered by most likely to use.

## 1. Spare-part dimensions (driving the drawer heights)

Dimensions are treated as **unpacked part dimensions** (not packaging): the tower uses custom Babo inserts cut to each part, so drawer heights are budgeted from the part itself in its flattest stable orientation. Published figures below are reseller packaging sizes and overstate the part; inserts absorb the difference.

| Part | SKU | Published packaging | Unpacked estimate (BaBo/Gridfinity insert basis) | Drawer class |
|---|---|---|---|---|
| Silicone Sock for Hotend | — | 60 × 60 × 30 mm | ≤ 1 BaBo unit tall (30 mm) | 30 |
| Replacement Filament Cutter | FAC196 | 60 × 60 × 30 mm | ≤ 1 unit tall | 30 |
| Flow Blocker (H2D/H2C) | FAC125 | 60 × 60 × 30 mm | ≤ 1 unit tall | 30 |
| Nozzle Cleaning Sponge | FAC232 | small pad | ≤ 1 unit tall | 30 |
| PTFE Tubes | — | coiled | BaBo PTFE insert = 6 mm tall each, 5 stack per 30 mm drawer | 30 |
| Bambu Hotend H2/P2S (standard flow) | FAH026/FAH059 class | 60 × 60 × 30 mm | 1×1 BaBo unit footprint (30 × 30 mm), lies flat ~1 unit tall; Gridfinity hotend bins are 1×1 (41.5 mm pitch) | 30 |
| H2C Induction Hotend, right | — | 60 × 60 × 30 mm | same hotend cartridge class, 1×1 unit | 30 |
| Nozzle Wiping Pad (H2) | FAW005 | 63 × 62 × 32 mm | ~2×2 BaBo units (60 × 60 mm), just over 1 unit tall | 60 |
| Hotend Heating Assembly, right | FAH029 | 105 × 55 × 33 mm | ~2×1 units (60 × 30 mm), ~1 unit tall | 60 |
| Cooling Fan for Hotend (H2) | FAH047 | 105 × 54 × 33 mm | small 40 mm fan, 1×1 unit, ~half unit tall | 30 |
| MC Board Fan (H2) | FAF015 | 105 × 55 × 33 mm | small 40 mm fan, 1×1 unit, ~half unit tall | 30 |
| Part Cooling Fan (H2) | FAF020 | 137 × 100 × 56 mm | blower ~2×2 units (60 × 60 mm), ~1 unit tall | 60 |
| Glue Stick for Build Plate | — | 105 × 55 × 33 mm | lies flat in the daily 30; stock 3 | 30 |
| Mag-Alloy Scraper | — | 200 × 88 × 40 mm | ~6×2 units (180 × 60 mm) lying flat, ~1 unit tall | 60 |
| Chamber Exhaust Fan | FAF017 | 125 × 94 × 130 mm | fan itself ~4×4 units (~120 mm) × ~40 mm tall; packaging, not the part, was the blocker | 60 (verify) |
| Chamber Heat Circulation Fan | — | 120 × 90 × 120 mm | 12 W fan ~3×3 units (~90 mm) × ~25 mm tall | 60 (verify) |
| Induction Heating Assembly, right | FAC191 | unpublished | large module, budget 3×3 units × ~80 mm | 90 (verify) |
| Air Filter (H2) | FAC116 | 155 × 78 × 268 mm | panel ~5×5 Gridfinity units (~207 mm) × ~25 mm thick | 90 (verify) |

Insert basis: BaBo original system grid is 8×7 units of 30 × 30 mm per drawer module (30 mm module usable volume 240 × 210 × 30 mm), inserts sized in whole units (e.g. the BaBo nozzle insert is 2×2 = 60 × 60 mm); the BaBo Gridfinity adapter maps a 5×5 Gridfinity base (41.5 mm pitch) into a drawer module. Gridfinity Bambu hotend bins (MakerWorld #440942, #212673, #124042) are 1×1-footprint holders, confirming hotends as ~30 × 30 mm-class parts. All unpacked figures are estimates for insert cutting; verify against the physical part before printing inserts.

## 2. Drawer assignments (top to bottom, by frequency of use)

1. **H2 printer stacker (H2D / H2C)**
2. **30 mono — daily drawer:** filament cutters, PTFE tubes, mag-alloy scraper (lies flat), print-finishing kit contents, and adhesives — **3× glue sticks + 2× liquid glue bottles** (working stock)
3. **30 dual — hotend area, one side per drawer:**
   - **Left:** left hotend(s) + left Hotend Heating Assembly + **silicone socks (left only — the sock only fits the left side of the H2C)** + nozzle wiping pads + nozzle cleaning sponges + flow blockers
   - **Right:** right hotend (H2C Induction Hotend right) + right Hotend Heating Assembly (FAH029) + wiping pads/sponges as stocked
4. **30 dual** — small fans: Cooling Fan for Hotend + MC Board Fan (1×1 unit each)
5. **60 mono** — Part Cooling Fan
6. **60 dual** — chamber fans: Chamber Exhaust Fan (unpacked; verify — packaging was 130 mm, part should not be) + Chamber Heat Circulation Fan (verify)
7. **90 mono** — Induction Heating Assembly, right (verify)
8. **90 mono** — Air Filter

## 3. Notes

- **Chamber Exhaust Fan:** the 125 × 94 × 130 mm figure is packaging; the unpacked fan is estimated to fit a 60 mm drawer. Verify before printing the insert.
- Left/right hotend parts are not interchangeable (FAH028 left vs FAH029 right) — hence the per-side hotend-area drawers. The silicone sock only fits the left side of the H2C, so socks live in the left drawer only.
- Consumables (socks, cutters, blockers, sponges, tubes) are shared across H2D and H2C.
