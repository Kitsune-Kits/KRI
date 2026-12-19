# KRI iPhone Camera Look — Stock iOS

> ✨ *Nui — finish, surface, color. One look, grain included, no third-party apps.*

**Status:** Ratified by the Architect, 2026-12-19. Tuned on the Architect's iPhone Duo ("Michi") across the 2026-12-19 bench sessions; the same recipe carries to the iPhone 18 Pro when it is picked up. Reference shots: IMG_0041 (roadside, Film 60) and IMG_0045 (parking garage, wet brick) — both in the Architect's photo library, not committed here.

**Scope:** stock iOS Camera and Photos apps only. Everything below is native; nothing is installed.

## The ratified recipe

| Setting | Value | Where |
|---|---|---|
| Format | High Efficiency (HEIF) · Photo Mode 24 MP | Settings → Camera → Formats |
| Grid / Level | On / On | Settings → Camera |
| Smart HDR | Off (flatter base for the grade to bend) | Settings → Camera |
| Preserve Settings | On — keep Photographic Style + Exposure Adjustment | Settings → Camera → Preserve Settings |
| Style base | Tone down (~−35), Warmth slightly up | Camera app → swipe up → Styles |
| Texture | **Film** | Camera app → Styles carousel |
| Grain | **On** — always | Camera app → Styles |
| Texture/grain slider | 40–60 in bright, open scenes · 30–40 in dark frames or low light | Camera app → Styles |
| Exposure | −0.3 to −0.7 EV per shot | Viewfinder, swipe down after focus |
| Night mode | Short or Off when texture is wanted | Camera app |

## The slider law

The grain toggle stays on; the **slider is scene-dependent, not a fixed number**. Daylight gives the sensor enough clean signal that even Film 60 reads as intentional grain rather than noise (IMG_0041, IMG_0045). Dark frames and low light stack sensor noise under the texture, and the same slider reads chunky — back off to 30–40. Glow at 30 through glass produced the rejected "storm" look (IMG_0039); Glow is reserved for soft-diffusion portraits, not landscapes.

## Calibration method

Shoot each test scene twice, same frame: **Film 60 and Film 30**. The pair is the calibration curve — six pairs across a mall or a parking structure map the slider law faster than any single shot. No people required; light and surface alone carry the test.

## Post-capture (still stock)

Photos → Edit → **Noise Reduction stays near zero** to preserve grain. Nudge it up only until dark-frame speckle smooths, and stop before reflections or fine detail soften. Never smooth a whole frame to fix one corner.

## Watch-outs

- **Film lives in the Camera app's Styles carousel, not in Settings → Camera.** Settings only sets the default style; the full texture list (Standard, Soft Skin, Glow, Film) is in-app.
- **HEIF required.** Texture and Grain do not apply to ProRAW, and shooting HEIF keeps the style editable later in Photos.
- Texture/Grain controls are limited to iPhone 18 Pro models and the iPhone Duo (Main, Ultra Wide, Center Stage cameras). Older iPhones get Tone/Warmth styles only — no native grain.
