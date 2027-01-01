successfully downloaded text file (SHA: e08de2971e9597183a9f66c9a41de915f6901b23)successfully downloaded text file (SHA: ad09c02a54b112fa766e775336ca23c78df4993e)successfully downloaded text file (SHA: 059298a29d5b3f520467a6c93787a1e95626e248)# Documentation Map — the KRI hub

> *Few documents, each excellent.* The hub holds no product code; it holds
> the org's shared paper. This page maps every shelf, so nothing has to be
> found twice.

Living page — maintained with the hub (org principle: one canonical source,
never copies). Dates are written in plain text on every surface.

---

## Reading paths

| Where you land | Start with |
|---|---|
| A new chat or session, anywhere in the org | [PROJECT-STATUS.md](../PROJECT-STATUS.md) — org-wide state; then the sibling repo's own `PROJECT-STATUS.md` |
| An agent (Vibe, Claude Code, VS Codium) about to work | [AGENTS.md](../AGENTS.md) — the org operating standard; each repo carries its own rules |
| New to KRI entirely | [ORG-CONTEXT.md](../ORG-CONTEXT.md) — what the forge is, Cyber Shinto, glossary, pull graph |
| Browsing the repos in Obsidian | [Home.md](../notes/Home.md): guided paths and the [Forge Map](../notes/Forge%20Map.canvas); [VAULT.md](../notes/VAULT.md) holds setup and folder names |
| Touching any KRI file, asset, or note | [ORGANIZATION-SYSTEM.md](../ORGANIZATION-SYSTEM.md) — organization canon; consult before creating, naming, moving, or tagging |

---

## Root canon

| File | Purpose |
|---|---|
| `README.md` | The front door — org intro, contents, repo index |
| `AGENTS.md` | Org-wide AI agent operating standard |
| `CLAUDE.md` | Claude Code entrypoint (imports AGENTS.md) |
| `ORG-CONTEXT.md` | What KRI is: philosophy, glossary, repo split, pull graph, history |
| `ORGANIZATION-SYSTEM.md` | How KRI organizes files — pillars, tags, sync, media toolchain |
| `PERSONA-ATTRIBUTION.md` | Ensemble attribution standard — branch prefixes, commit trailers, PR titles |
| `BRAND.md` | Brand palette canon — five-color core + persona sub-palettes (ADR-0001) |
| `BRAND-TYPOGRAPHY.md` | Typography canon — KRI Sans / Mincho / Mono, size scale (ADR-0002) |
| `BRAND-AESTHETIC.md` | Design language — Kitsune Modern (ADR-0003) |
| `BRAND-WORDMARK.md` | Wordmark & seal spec — the hanko (ADR-0004) |
| `STUDIES.md` | Index of Studies — the tier canon (ADR-0005) |
| `Forge Tasks.md` | The task layer (Now / Next / Someday) — Task Hub is a reading pane, never the source |
| `PROJECT-STATUS.md` | The status ledger — read live, never from memory |
| `SETUP-UI-CHECKLIST.md` | GitLab-era UI setup checklist — historical |
| `LICENSE` | Proprietary license — © 2026 KRI / Kitsune Kits |
| `.editorconfig`, `CODEOWNERS` | Housekeeping — formatting and review ownership |

---

## The docs tree

| Path | What lives there |
|---|---|
| [`decisions/`](decisions) | The decision log — ADRs (convention below) |
| [`infra/`](infra) | [CI-RUNNERS.md](infra/CI-RUNNERS.md) — the self-hosted GitLab group runner runbook (mirror era; the archive review decides its successor posture); [ALWAYS-CARRIED-STORAGE-KIT.md](infra/ALWAYS-CARRIED-STORAGE-KIT.md) — storage/NAS recommendations; [AMS-TOWER-DRAWER-PLAN.md](infra/AMS-TOWER-DRAWER-PLAN.md) — Babo AMS tower drawer layout; [H2-TOWER-DRAWER-PLAN.md](infra/H2-TOWER-DRAWER-PLAN.md) — H2 3D-printing tower drawer layout; [WORKSHOP-TOWER-OVERVIEW.md](infra/WORKSHOP-TOWER-OVERVIEW.md) — top-level map of the BaBo storage towers incl. the H-series plate module |
| [`lessons/`](lessons) | [hardware-bringup.md](lessons/hardware-bringup.md) — bench lessons that generalize across repos |
| [`reference/`](reference) | [bambu-pla-colors.md](reference/bambu-pla-colors.md) — Bambu PLA colors by HSV hue · [CSV](reference/bambu-pla-colors.csv) click-to-sort · [JSON](reference/bambu-pla-colors.json) agent database ([schema & queries](reference/README.md)) | · [iphone-camera-look.md](reference/iphone-camera-look.md) — the ratified stock-iOS KRI camera look (Film texture + grain, scene-dependent slider law)
| [`reference/`](reference) | [workshop-setup.md](reference/workshop-setup.md) — KRI fabrication workshop record (Workshop Config v2.4): machines, nozzles, AMS, BaBo towers, Silo sample library · [CSV twin](reference/workshop-setup.csv) for click-to-sort · [JSON](reference/workshop-setup.json) agent database |
| `WORKSPACE-INFRA-PROPOSAL.md` | Piko's GitLab Workspaces proposal — draft, awaiting the Architect's word; GitLab-era posture |

### ADR convention

Numbered, immutable, and merged by PR. Acceptance is final: a changed
decision gets a new ADR that supersedes the old — never an edit. The live
index is [decisions/README.md](decisions/README.md) (do not duplicate it
here); `TEMPLATE.md` is the blank.

Accepted on main today: ADR-0001 brand, 0002 typography, 0003 Kitsune
Modern, 0004 wordmark, 0005 Study tier, 0006 shared CI templates, 0007
platform sovereignty (the GitHub homecoming).

In flight: the ISO standards alignment rail — ADR-0008 through 0017, all
Proposed (PR #15).

Known seam (still open): **two files carry the number 0007** — the
platform-sovereignty homecoming ADR and the earlier P4 face-wing display
doctrine (Oct 26). ADRs are immutable, so the seam is flagged here rather
than silently renumbered; a convention ruling is pending the Architect's
word.

---

## The other wings

| Path | What lives there |
|---|---|
| [`notes/`](../notes) | The Obsidian reading room: [Home](../notes/Home.md), [Forge Map](../notes/Forge%20Map.canvas), [guide index](../notes/Forge%20Notes.md), [rooms](../notes/rooms), [guides](../notes/guides), [dated archive](../notes/archive), [task canon](../notes/TASKS-DOCTRINE.md), and [Kitsune Modern theme](../notes/theme); doctrine and folder map in [VAULT.md](../notes/VAULT.md) |
| [`pocket-forge/`](../pocket-forge) | The ensemble as Managed Agents — the deployable scaffold; keeps its own `README.md` + `PROJECT-STATUS.md` (first live run pending the bench) |
| [`bench-triage/`](../bench-triage) | Bench session triage tool (own README) |
| [`tools/`](../tools) | Forge tooling: `git-identity.sh`, `persona-router`, `apple-reminders-mcp`, `vscodium-brand` |
| [`.github/`](../.github) | CI: the reusable `agents-guard` workflow (every sibling repo calls it) + `repo-link-check` |
| [`.gitlab/`](../.gitlab) | GitLab-era templates + wiki content — dormant until the post-AWA archive decision |
| [`.vscode/`](../.vscode) | Bench workspace settings |

---

## Where state lives

- **State:** `PROJECT-STATUS.md` — here and in each repo; the source of truth, read live.
- **Tasks:** [Forge Tasks.md](../Forge%20Tasks.md) — Git-canonical; status prose stays in PROJECT-STATUS.md.
- **Decisions:** `decisions/` — immutable ADRs, superseded, never edited.
- **Vault notes:** link and guide; they never fork repo state.

---

*Built by Kitsune Research Industries (KRI).*
