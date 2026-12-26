# Workshop Setup — KRI Fabrication Workshop

> 🦊 *Coco Sensei — Keeper of the Ledger. One workshop, three readings: pretty, sortable, machine-readable.*

**Source:** Workshop Config v2.5 · effective 2026-12-25 (equipment-standard addendum over v2.4, 2026-11-14) · compiled 2026-12-25. Ratified by the Architect's word; project-specific procurement stays with project pages. Machine floor: [ADR-0023](../decisions/0023-shop-equipment-standard.md) (Proposed — pending the Architect's word).

**The twins:** [CSV](workshop-setup.csv) for click-to-sort · [JSON](workshop-setup.json) agent-readable database. One source — when one changes, all three change together.

## Machines

| Machine | Role | Status | Notes |
| --- | --- | --- | --- |
| Bambu Lab H2C | Flagship | Active | IDEX + Vortek 6-hotend rack; fully enclosed; ~65 °C actively heated chamber; up to 350 °C — engineering-material capable; on-printer 10 W / 40 W laser module |
| Bambu X2D fleet | Fleet | Incoming | Dual-nozzle mechanical switching; support removal + low-waste multicolor; delivery pending |
| Bambu Lab R1 | Standalone CO2 laser | Planned purchase | 55 W CO2; 600 × 300 mm bed; $2,499 US; cuts 18 mm walnut / 20 mm acrylic in one pass; clear acrylic, wood, leather, fabric; engraves glass / slate / coated metal; conveyor to 3 m + rotary bundle; CO2 tube is a replaceable consumable; cannot mark bare metal |
| Formlabs Form 4 | Resin (mSLA) — clear + exotic | Planned purchase | 200 × 125 × 210 mm; 23+ validated resins + Open Material Mode; 98.7% third-party print success; $2,625 basic / $5,461 complete with Wash + Cure; Form 4L deferred unless a part exceeds the Form 4 envelope; no Form 5 announced as of 2026-12-25 — do not wait for one |
| Pfaff Quilt Expression 725 | Garmenting + fittings | Planned purchase | 730 stitches; 8 in touchscreen; laser guide; AI foot recognition; Stitch Creator; 250 mm workspace; Original IDT dual feed holds webbing up to 1–2 layers; ~£2,999 / ~€3,499 — confirm US dealer price |
| Industrial walking foot (1245-class) | Load-bearing harness webbing | Pending the Architect's word | Heavy stacks at anchor points; ~$1,100 serviced used; the 725 covers light-to-medium duty only |

## H2C Nozzle Loadout

**Left head — fixed (standard hotend):** 0.4 mm tungsten carbide, dedicated support interface (HIPS/PVA). *The Immortal.*

| Vortek slot | Nozzle | Role |
| --- | --- | --- |
| 1–3 | 0.6 mm HF hardened steel ×3 | Structural ASA, PC-FR — and PETG prototyping duty; three identical nozzles enable single-job multi-material |
| 4 | 0.8 mm HF copper | Transparent PC (optics / halos) |
| 5 | 0.4 mm std hardened steel | High-res text engraving |
| 6 | 0.2 mm std induction | Ultra-fine detail work |

**Standing warnings:**
- Mixing nozzle sizes within the Vortek rack in a single job is not yet supported; the 0.2 mm must be the sole active nozzle for detail sessions (watch for Bambu OTA).
- Never pair Bambu Grey TPU with the 0.2 mm nozzle.
- Any job needing mixed sizes splits into separate sessions.

## AMS Layout

| Unit | Contents | Doctrine |
| --- | --- | --- |
| AMS 2 Drafting | PETG Matte Gray (#7F7E83) ×2 · PETG Basic Orange 30301 (#FF671F) ×1 · PETG Matte Lime 35500 (#C0DF16) ×1 | Gray default; Orange = working-mark (motion-study stripes, graduation rule); Lime = electronics-marker. Split proposed — pending the Architect's word |
| AMS 2 Production | ASA Black · ASA White · Aero ASA White · Transparent PC | Opaque parts: paint + sealant. Light-transmitting parts: correct filament colour — paint blocks transmission |

<details>
<summary>AMS HT stack — high temp / specialty (4× AMS HT)</summary>

All HT units require the external AC power cable for drying. 4-in-1 PTFE Adapter II required. Max supported 8× — current 4× within limit.

| Unit | Contents | Notes |
| --- | --- | --- |
| AMS HT 1 Engineering | PC Natural · PA6-CF · PA6 unfilled precolored · Bambu Grey TPU (slot 4) | Re-slot proposed — pending. Nylon tier: gears + carrier/cam in unfilled precolored PA6; PA12-CF to shelf stock; PA6 dried before every print, stored dry; TPU never with the 0.2 mm |
| AMS HT 2 Support-PLA | Bambu Support for PLA ×4 | Dedicated PLA support interface |
| AMS HT 3 Support-ABS | Bambu Support for ABS/ASA ×4 | Dedicated ABS/ASA support interface |
| AMS HT 4 Support-PA | Bambu Support for PA ×4 | Dedicated PA/engineering support interface |

When the X2D fleet lands, its second nozzle takes over support-removal duty for the fleet's own jobs; the HT support stack remains H2C territory.

</details>

## The BaBo Towers

Willi 3D's BaBo system — two families, **not cross-compatible**: Original (8×7 grid of 30×30 mm units) and BaBo duo (8×4 per drawer, AMS companion, mono 30/60 with quiet guides). Shared catalogue: drawer moduls 30/60/90, plate modul, Stacker (7×7 open tray), transport box with lid + clip, part-specific inserts, swatch-scale labels.

**Theme:** White ASA frames · Vermilion handles · Translucent Teal + White PETG inserts (two-material single-job prints; teal edge-lit capable). Assembly: M3 countersunk, 120+ screws per build — every seat machined post-print (seat-quality law).

*Colour semantics: teal = infrastructure · orange = unfinished business · lime = where the electronics live.*

| Tower | Role | Config |
| --- | --- | --- |
| **Engine** — H2C riser | Machine tower; universal to all three modes | Custom modul — the Architect designs it. Geometry gate invoked: no dimension until footprint, drawer stack, and neighbours are drawn true to scale; measurement, never memory |
| **Tatara** — 3D printing | Build plates | Plate modul (bottom) + drawers; every print surface + plate-handling tools |
| **Silo** — AMS | AMS tools, spares, swatches | Stackers on top · sample library · AMS duty drawers · filament-box dry storage; PA6 dry-box discipline lives here |
| **Surgeon** — cutting | Cutting plates | Plate modul + drawers for blades, mats, weeding / vinyl tools |
| **Photon** — laser | Laser plates | Plate modul + drawers: 40 W / 10 W modules, interlock + eyewear kit, lens care |

**Armory:** homeless — mobile proposal pending the Architect's word: torx rail (T6–T25 + E-sockets), button-head + flat-head stock, brass heat-sets in the BaBo transport box.

## The Silo Sample Library

Stack order, top to bottom: **stackers → sample library → AMS duty drawers + dry-box.**

- **One mono 30 module per polymer family** — 10 modules, ~300 mm total, quiet guides (ratified v2.3; hardware revised v2.4, 2026-11-14).
- Families: PLA · PETG · ABS · ASA · PC · PA · TPU · PET · PVA · Support.
- Family name on the module face; swatch inserts + swatch-scale labels; 5×4 swatch board (20 slots) per module.
- **Overflow rule:** a family that outgrows its board upgrades its own module to mono 60 — two board layers, one family per module at every height.
- Roster note: Bambu roster ≈ 29 product lines researched live 2026-11-14; Support for PA discontinued — ABS/ASA serves as PA interface.

## Consumables Doctrine

- Project-specific shopping lists live with their project's pages.
- **Stock minimum (proposed — pending):** one spare spool on the shelf for every colour in service.
- **Scarcity watch:** cycle-prone filaments ordered on sight, not on need.
- **Bulk target:** 25% discount threshold for stable-stock orders.

Open procurement: PETG Basic Orange 30301 (swatch before the stripe standard is promised) · PETG Matte Lime · Translucent Teal + White PETG insert stock · flat-head torx line T10–T30 (sourcing before the standard is promised) · supplemental torx order only if the debut timeline requires it.

## Finishing Station (proposed sixth zone — pending)

Paint + sealant (ventilated) · wet-sanding · **anneal-then-ream** (all heat treatment before final reaming) · metrology & seat tooling (piloted countersinks, hand reamers, pin gauges, calipers; gear inspection).

## Pending the Architect's Word

| # | Item |
| --- | --- |
| 1 | AMS 2 Drafting exact split — Gray ×2 + Orange ×1 + Lime ×1 proposed |
| 2 | AMS HT 1 re-slot — PA12-CF → unfilled precolored PA6 |
| 3 | Spare-spool minimum doctrine (exact count per colour) |
| 4 | Finishing Station as the sixth zone |
| 5 | Flat-head torx sourcing confirmation (before the standard is promised) |
| 6 | X2D fleet delivery timing |
| 7 | PA6 precolored — exact colour + supplier selection from market stock |
| 8 | Orange finish fork — PETG Basic Orange (30301) is glossier than PETG Matte Gray: accept the gloss stripe or hunt a matte orange third-party; the swatch decides |
| 9 | Teal insert finish — Translucent Teal (glossy) confirmed; matte teal not verified; translucent edge-lit inserts proposed |
| 10 | Armory — mobile home proposal: BaBo transport box carrying the torx rail, flat-/button-head stock, heat-sets |
| 11 | H2C riser design (Engine) — geometry gate: scale drawing before any CAD; all dimensions from measurement, never memory |
| 12 | Industrial walking-foot machine (1245-class) for load-bearing harness webbing — the 725's IDT holds 1–2 layers only |

---
*Generated from Workshop Config v2.5 by 🦊 Coco Sensei, Keeper of the Ledger · Kitsune Research Industries*
