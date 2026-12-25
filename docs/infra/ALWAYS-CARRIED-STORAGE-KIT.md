# Always-Carried Storage Kit and NAS — Consolidated Recommendations

Status: ratified recommendations as of 2026-12-25, pending hardware fit tests and purchases. GitHub is canonical; this document collects the decisions from the Pocket Forge sessions.

## 1. Always-carried drive (ratified)

- **PNY PRO Elite V3 Type-C 256GB**, model P-FD256PROV3C-GE. Metal enclosure, textured grip, captive sliding connector. No loose parts, no adapters.
- Filesystem: GUID Partition Map with a single APFS (Encrypted) data partition (Apple requires one data partition for direct iPhone/iPad support).
- Encryption posture: APFS volume encryption is host-managed; removable-storage encryption does not use Secure Enclave. Accepted by the Architect, so the PNY stands.

## 2. Universal print-shop handoff

- A **separate small exFAT companion drive** (not another partition on the PNY). exFAT has no native encryption, so it carries non-sensitive handoff files only.
- Model/capacity still open; must pass a real handoff test on the shop computer (mixed/unknown OS environment).

## 3. Tracker

- **Chipolo ONE Spot** recommended (unratified); AirTag 2 is the alternative and requires iOS/iPadOS 26.2.1+ to add. Attach to the same keyring/pouch as the carry drive.

## 4. NAS (proposed): UGREEN NASync DXP2800

Two SATA bays (3.5"/2.5", up to 32TB per drive) plus two M.2 2280 NVMe slots (up to 8TB each). UGOS supports Basic, JBOD, RAID 0, RAID 1 only — no RAID 2/3/4/5 on this unit.

Layout (three zones):

1. **SSD project pool:** 2x 2TB NVMe in RAID 1 (~1.8 TiB usable) for active Final Cut Pro projects (6-12 concurrent; ~30GB per long-form, 3-6 long-form max) and local repo mirrors (GitHub: kitsuneOS ~190MB, KRI <1MB; 7 GitLab projects, same order of magnitude). Mid-range PCIe 3.0 or low-power Gen4; the N100 + 2.5GbE (~280 MB/s cap) bottlenecks before flagship SSDs matter.
2. **HDD archive pool:** 2x Seagate IronWolf Pro (CMR, 7200 RPM, 550 TB/yr, 5-yr warranty, 3-yr Rescue) in RAID 1 for long-term storage of finished builds. Capacity tier 16-20TB per drive recommended (UGREEN lists IronWolf Pro up to 32TB). RAID 1 gives ~0.09% double-failure odds over 5 years (Backblaze 2025 fleet AFR 1.36%) vs ~6.6% for a single drive.
3. **Time Machine volume:** separate quota'd volume/share on the HDD pool, restricted account, SMB/Bonjour. First full backup over Ethernet, then incrementals plus a restore test.

Redundancy doctrine: RAID 1 everywhere (only redundancy available on 2 bays); snapshots on UGOS volumes for corruption/deletion; one offsite copy still unselected. RAID is failure insurance, not corruption insurance. Do not reformat the NAS pool as APFS from a Mac. RAID 1 is not backup.

## 5. Thunderbolt question (answered 2026-12-25)

No current mainstream direct-plug Thunderbolt "flash stick" exists; genuine Thunderbolt storage is sold as portable SSDs (e.g., SanDisk PRO-G40 dual TB3/USB-C; OWC Envoy Ultra TB5). Historical: Sonnet Fusion Thunderbolt 3 PCIe Flash Drive (discontinued). USB-C is the connector shape, not the protocol. The PNY kit is unchanged; Thunderbolt would only be a separate fast working drive for a compatible Mac/iPad Pro.

## 6. Open items

- Companion exFAT drive model/capacity and shop-computer handoff test.
- Tracker ratification and purchase.
- Fit gate: test the PNY in every cased Apple device and the print-shop port without adapters before purchase.
- Offsite copy selection.
- Recheck current availability/pricing before any purchase.
