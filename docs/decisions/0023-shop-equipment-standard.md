# ADR-0023: Shop equipment standard — the forge's machine floor

- **Status:** Proposed (filed at the Architect's word, 2026-12-25; acceptance pending the Architect's word)
- **Date:** 2026-12-25
- **Persona:** 🔨 Zaku (lead, fabrication) · ✨ Nui (garmenting)
- **Scope:** org-wide (the Pocket Forge workshop)

## Context

The forge's machine floor was decided sitting by sitting through the 2026-12-25
session and needs one durable record. Constraints: the H2C is already owned and
carries the existing AMS 2 Pro / AMS HT stack; no nine-colour mixing is needed
("we don't print rainbow dragons"); clear and exotic resin work must be
possible; garmenting and load-bearing webbing are in scope; every purchase is
judged against what the forge actually builds.

Alternatives considered and rejected:

- **Formlabs Form Studio 1** ($699, launched 2026-10-14) as the primary resin
  printer — rejected: only 9 validated resins vs Form 4's 23+, ±0.5% accuracy
  vs ±0.15%, no resin mixer or debris detection, cartridges not interchangeable
  with the Form 4 ecosystem ([Formlabs press release](https://formlabs.com/company/press/formlabs-introduces-form-studio-1/)).
- **Formlabs Form 4L** — deferred unless a part exceeds the Form 4's
  200 × 125 × 210 mm envelope; 353 × 196 × 350 mm, from $7,125 basic, ~$20k
  with Wash L / Cure L ([Formlabs store](https://formlabs.com/products/3d-printers/)).
- **Bambu H3C** — rejected: sold only with the fixed 9-slot AMS 3H, no laser
  module, over 1 m tall, 2250 W, $2,499; the H2C keeps the existing AMS units
  and takes the 10 W / 40 W laser module ([H2C product page](https://us.store.bambulab.com/products/h2c), [H2C vs H3C](https://bambuhub.net/h2c-vs-h3c)).
- **Waiting for a "Form 5"** — rejected: no Form 5 is announced or credibly
  rumored as of 2026-12-25. Formlabs' current professional desktop resin line is
  Form 4 / 4B (+ 4L / 4BL); the Formlabs CPO's forum guidance is to wait for
  public announcements, and PreForm release notes show active Form 4
  development through December 2026 (Tough 2000 V2, Flexible 80A V2, Z-bleed
  thread-fit compensation) ([Formlabs forum](https://forum.formlabs.com/t/when-will-form-5-be-released/46133), [PreForm release notes](https://formlabs.com/support/PreForm-Release-Notes/)).
- **Budget aftermarket walking foot for the Pfaff** — rejected as moot: a
  walking foot cannot mount on an IDT Pfaff (the IDT cannot fully disengage,
  unlike Bernina), and $15 generic walking feet are loud, wobbly, and scoot
  the top layer ([r/quilting on IDT](https://www.reddit.com/r/quilting/comments/16uijvx/do_i_need_a_walking_foot_with_a_pfaff/), [The Colorful World of Sewing](https://www.thecolorfulworldofsewing.com/products/pfaff-walking-foot-with-interchangeable-soles-for-models-without-dual-feed-idt)).

## Decision

The forge's machine floor is four machines, one per craft:

| Machine | Craft | Status | Key facts |
| --- | --- | --- | --- |
| **Bambu Lab H2C** | FDM structure + enclosures; on-printer laser engraving | Owned, active | IDEX + Vortek 6-hotend rack; ~65 °C chamber; 330 × 320 × 325 mm; 10 W / 40 W laser module; existing AMS 2 Pro / HT stack carries over |
| **Bambu Lab R1** | Standalone CO2 laser — complex cutting + engraving | Planned purchase | 55 W CO2, 600 × 300 mm bed, $2,499 US; cuts 18 mm walnut / 20 mm acrylic in one pass; handles clear acrylic (a 455 nm diode cannot), wood, leather, fabric; engraves glass, slate, coated metal; conveyor to 3 m + rotary bundle; CO2 tube is a replaceable consumable; cannot mark bare metal ([Bambu R1](https://bambulab.com/en-us/r1)) |
| **Formlabs Form 4** | Clear + exotic resin (optics, silicone, castable, engineering) | Planned purchase | mSLA/LFD; 200 × 125 × 210 mm; 23+ validated resins + Open Material Mode; 98.7% third-party print success; $2,625 basic / $5,461 complete with Wash + Cure; Clear Resin V5 ~$79/L ([Formlabs](https://formlabs.com/products/3d-printers/)) |
| **Pfaff Quilt Expression 725** | Garmenting, fittings, everything that touches the skin | Planned purchase | 730 stitches; 8 in color touchscreen with on-screen stitch editing; laser guide; AI presser-foot recognition; Stitch Creator; 250 mm workspace; Original IDT dual feed; ~£2,999 / ~€3,499 — confirm current US dealer price before ordering ([SewShop](https://www.sewshop.eu/en/p/pfaff-quilt-expression-725/), [ThreadWorks 2026 Pfaff guide](https://threadworks.com/blogs/buying-guides/best-pfaff-sewing-machines-2026-every-model-compared-idt-explained)) |

Webbing doctrine on the 725: the built-in Original IDT is the feed — with a
fresh 16/100 or 18/110 needle, bonded nylon or polyester thread, a 3.5–4 mm
stitch, and slow speed it sews one or two webbing layers cleanly (box-X on
single/double layers, strap ends, keepers) ([Szoneier webbing guide](https://szoneierwebbing.com/blog/2025/05/30/how-to-sew-nylon-webbing/), [Country Brook](https://countrybrookdesign.com/blog/how-to-sew-webbing-tips-for-clean-strong-stitches)). It stops at multi-layer anchor stacks.

## Open dependency — pending the Architect's word

An **industrial walking-foot machine (1245-class)** for load-bearing harness
webbing and heavy stacks (quarter-inch-thick assemblies at hardware points).
Domestic machines skip stitches, deflect needles, and risk timing damage there
([JustAnswer heavy-webbing guide](https://www.justanswer.com/appliance/skf87-type-sewing-machine-need-sew-multiple-layers.html), [r/myog](https://www.reddit.com/r/myog/comments/163zciz/tips_sewing_thick_webbing_to_coated_nylon/));
~$1,100 serviced used, $1.5k–$3k new. Until it lands, load-bearing seams wait —
the 725 covers light-to-medium duty only.

## Consequences

- One machine per craft; no capability overlap is bought twice (the R1's CO2
  laser and the H2C's diode module cover different materials by design).
- Form 4 buys into the Formlabs resin/cartridge ecosystem; a future Form 5
  would be an upgrade decision, not a blocker — the Form 4 generation's resins,
  Wash, and Cure carry the value.
- The workshop reference twins in [docs/reference/workshop-setup.*](../../docs/reference/) carry the machine rows (v2.5).
- Blast radius: org-wide workshop only. No product code, firmware, or build
  configuration changes; no other repo is affected.
