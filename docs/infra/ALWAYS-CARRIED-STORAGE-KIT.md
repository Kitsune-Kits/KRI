# Always-Carried Storage Kit and NAS — Consolidated Recommendations

Status: v3 (ProRes workflow) ratified 2026-12-25, pending hardware fit tests and purchases. GitHub is canonical; this document collects the decisions from the Pocket Forge sessions. Supersedes v2 (12TB HDD tier), which was sized for H.264/H.265; the Architect now shoots ProRes / ProRes RAW.

## 0. Workload driving the spec

Primary content: product shots and product videos, sound-effect production, and cosplay convention coverage (KRI Vessel documentation). Footage is **ProRes / ProRes RAW**, not H.264. Reference rates for 4K: ProRes 422 = 147-220 GB/hr, ProRes 422 HQ = 318-500 GB/hr, ProRes RAW = 500 GB/hr-1.5 TB/hr (driveless.in, shade.inc 2026). Heavy-year archive need: ~6.2 TB (ProRes 422), ~13.4 TB (422 HQ), ~32 TB (RAW).

## 1. Always-carried drive (ratified)

- **PNY PRO Elite V3 Type-C 256GB**, model P-FD256PROV3C-GE. Metal enclosure, textured grip, captive sliding connector. No loose parts, no adapters.
- Filesystem: GUID Partition Map with a single APFS (Encrypted) data partition (Apple requires one data partition for direct iPhone/iPad support).
- Encryption posture: APFS volume encryption is host-managed; removable-storage encryption does not use Secure Enclave. Accepted by the Architect.

## 2. Universal print-shop handoff

- A **separate small exFAT companion drive** (not another partition on the PNY). exFAT has no native encryption, so it carries non-sensitive handoff files only.
- Model/capacity still open; must pass a real handoff test on the shop computer (mixed/unknown OS environment).

## 3. Tracker

- **Chipolo ONE Spot** recommended (unratified); AirTag 2 is the alternative and requires iOS/iPadOS 26.2.1+ to add. Attach to the same keyring/pouch as the carry drive.

## 4. NAS (proposed): UGREEN NASync DXP2800 — v3 ProRes spec

Two SATA bays (3.5"/2.5", up to 32TB per drive) plus two M.2 2280 NVMe slots (up to 8TB each). UGOS supports Basic, JBOD, RAID 0, RAID 1 only — no RAID 2/3/4/5 on this unit. Two bays means growth = swap both drives, not add.

Layout (three zones):

1. **SSD project pool: 2x 4TB NVMe in RAID 1 (~3.6 TiB usable).** Pick: Samsung 990 EVO Plus 4TB (TLC, high TBW, 5-yr, low-power Gen4, no heatsink) or WD Red SN700 4TB if on sale. M.2 2280, no heatsink, PCIe 3.0 or low-power Gen4 per UGREEN. Avoid QLC budget drives for an edit pool. Edit on **proxies** (ProRes 422 Proxy / LT); originals live on the HDD pool. The N100 + 2.5GbE (~280 MB/s cap) handles 2-3 proxy streams, not 422 HQ masters.
2. **HDD archive pool: 2x Seagate IronWolf Pro 20TB, part ST20000NT001** (CMR, helium, 7200 RPM, 256MB, 550 TB/yr, 5-yr warranty + 3-yr Rescue; on UGREEN's DXP2800 compatibility list; NT-series not NE-series). ~18.2 TiB usable in RAID 1 = ~3.2 years of archive at ProRes 422, ~1.5 years at 422 HQ, ~7.5 months at RAW. Verify part number on listing. HDD prices are elevated (AI data-center demand); recheck at checkout.
3. **Time Machine volume:** separate quota'd volume/share on the HDD pool, restricted account, SMB/Bonjour. First full backup over Ethernet, then incrementals plus a restore test.

Workflow rules: move source footage to the HDD archive as soon as a project ships; cull convention B-roll hard (keep selects, not every take); SSD pool holds live projects only.

Redundancy doctrine: RAID 1 everywhere (only redundancy available on 2 bays; ~0.09% double-failure over 5 years at Backblaze 2025 fleet AFR 1.36% vs ~6.6% single drive); snapshots on UGOS volumes for corruption/deletion; **one offsite copy is mandatory at ProRes data rates** (still unselected). RAID is failure insurance, not corruption insurance. Do not reformat the NAS pool as APFS from a Mac. RAID 1 is not backup.

## 5. Thunderbolt question (answered 2026-12-25)

No current mainstream direct-plug Thunderbolt "flash stick" exists; genuine Thunderbolt storage is sold as portable SSDs (SanDisk PRO-G40 dual TB3/USB-C; OWC Envoy Ultra TB5). Historical: Sonnet Fusion Thunderbolt 3 PCIe Flash Drive (discontinued). USB-C is the connector shape, not the protocol. The PNY kit is unchanged.

## 6. Open items

- Companion exFAT drive model/capacity and shop-computer handoff test.
- Tracker ratification and purchase.
- Fit gate: test the PNY in every cased Apple device and the print-shop port without adapters before purchase.
- Offsite copy selection (mandatory at ProRes rates).
- Recheck current availability/pricing before any purchase.
