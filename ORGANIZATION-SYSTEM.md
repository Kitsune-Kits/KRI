# KRI Organization System

> The canonical reference for how Kitsune Research Industries organizes its files, tags, tools, and media.
> Established September 2026. When doing *anything* with KRI files, consult this document first.

---

## 1. The Pillar Structure (iCloud Drive)

All KRI work lives in the **business iCloud Drive** under five numbered pillars:

```
iCloud Drive/
├── 00-KRI/           # Org hub: decisions, templates, standards
├── 01-Internal/      # Internal projects (one folder per project)
├── 02-Client/        # Client projects (one folder per client)
├── 03-Resources/     # Shared reusable library
├── 04-Operations/    # Business operations
└── 05-Archive/       # Completed projects, by year
```

### 00-KRI — Org Hub
- `Decisions/` — decision records
- `Templates/` — README-template.md, POSTMORTEM-template.md, project folder templates

### 01-Internal / 02-Client — Project Folders
Per-project template structure:

```
[Project]/
├── README.md
├── Design/
├── Engineering/
├── Media/
│   ├── Audio/
│   ├── Video/
│   └── Photos/
└── Business/
```

Client deliverables: `02-Client/[Client]/Deliveries/[YYYY-MM-DD]-[Type]/`

### 03-Resources — Shared Library
```
03-Resources/
└── Media/
    ├── Audio/
    │   ├── Logic-Pro/Templates/      # Mechanical, Electronic, Ambient sound templates
    │   ├── MainStage/                # KRI Demo Rig concerts
    │   └── Sound-Effects/Libraries/  # Reusable prop sounds (by type)
    ├── Video/
    │   ├── Final-Cut/                # Shared FCP libraries
    │   └── Motion/                   # Motion graphics working files
    ├── LUTs/                         # KRI look library (.cube) — applied in the edit, never baked into export presets
    └── *.app                         # Compressor droplets (see §4)
```

### 05-Archive
`05-Archive/[YYYY]/[Project]-Completed/` — includes `POSTMORTEM.md`.

---

## 2. Finder Tag Vocabulary

Order: `Context · Project · Department · Content · Status · Format`

| Tag class | Values |
|---|---|
| Context | `Internal`, `Client`, `Resource`, `Reference` |
| Project | Project/client name (e.g. `Saffron-Blossom`, `Kogane`) |
| Department | `Design`, `Engineering`, `Media`, `Business` |
| Content | `Sound-Effect`, `Video`, `Photo`, `CAD`, `Firmware`, `Logic-Pro`, `Final-Cut`, `Motion`, `MainStage`, `Compressor` |
| Status | `Draft`, `Final`, `Client-Review`, `Urgent` |
| Format | `WAV`, `MP3`, `MOV`, `STL`, etc. |

Examples:
- Work file: `Internal · Saffron-Blossom · Engineering · CAD · Draft · STL`
- Tool/template: `Resource · Media · Logic-Pro · Final · Reference`

**Rules:** pick one vocabulary and stay consistent; tools and templates always get `Resource ... Final · Reference`.

---

## 3. Git — The Single Home (Oct 2026; GitHub homecoming Nov 2026)

- Local clones live in `~/GitLab/` (folder name kept); the canonical remote
  is the `Kitsune-Kits` organization on github.com (kri ADR-0007) — **the
  repos are the single home for project truth**, and MacBook and iPad connect
  to them directly. The `kitsune-kits` GitLab group is the read-only mirror
  until the post-AWA review.
- **The iCloud mirror is RETIRED (Architect ruling, 2026-10-14).** The rsync mirror (`~/GitLab/sync-to-icloud.sh`, 30-min cron, `sync.log`) is discontinued — remove the cron line, delete the script, and remove the mirrored repo copies from the pillar folders. Do not resurrect mirrored repo copies: a second copy of the truth goes stale and lies.
- **MacBook:** clones in `~/GitLab/` — also the Obsidian vault root (§7). Commits via VS Code or terminal.
- **iPad:** Working Copy clones linked into an Obsidian vault — the iPad ritual in `kri/notes/VAULT.md`.
- iCloud keeps its role for Apple-native files and media (§1 pillars, §4 toolchain) — never for repo copies.

---

## 4. Media Toolchain (Apple Creator Studio)

### Compressor presets & droplets (in `03-Resources/Media/`)

| Droplet | Format | Use |
|---|---|---|
| `KRI-Client-Delivery` | 1080p H.264, 12 Mbps, AAC 256 | Everything sent to a client |
| `KRI-Web-Demo` | 720p H.264, 6 Mbps, AAC 192, fast-start | Web embeds & quick shares |
| `KRI-Archive` | ProRes 422, source resolution, PCM 24-bit | Archival masters |
| `KRI-Social-Vertical` | 1080×1920 H.264, 8 Mbps | Instagram/TikTok |
| `KRI-Review-Proxy` | 540p H.264, 3 Mbps | Internal review copies |

**Philosophy:** no LUTs or creative grading in export presets — grade in the timeline (Final Cut), export clean. Droplets are tagged `Resource · Media · Compressor · Final · Reference`.

### Logic Pro (sound design for props)

- Templates in `03-Resources/Media/Audio/Logic-Pro/Templates/`: `Mechanical-Sound-Template`, `Electronic-Sound-Template`, `Ambient-Sound-Template`. Modern instruments only (Alchemy, Retro Synth, ChromaVerb) — no legacy ES synths.
- Save via File → Save as Template (internal folder), then mirror to 03-Resources.
- Export presets: `KRI-High-Quality` (WAV 24-bit/48k stereo), `KRI-Embedded` (WAV 16-bit/44.1k **mono**, normalize off — firmware files), `KRI-Web` (MP3 320).
  - In Logic 12's bounce dialog, WAV lives under the **Uncompressed** family.
- Firmware audio filenames: lowercase, underscores, no spaces, no version numbers.

### Final Cut Pro
- Per-project libraries in `[Project]/Media/Video/[Project].fcpbundle`; shared assets in `03-Resources/Media/Video/Final-Cut/`.
- Keep active libraries local-first; let iCloud sync a copy (FCP bundles are sluggish mid-sync).

### Motion
- Working files in `03-Resources/Media/Video/Motion/`; publish templates to Final Cut under the `KRI` category.

### MainStage
- KRI Demo Rig concerts in `03-Resources/Media/Audio/MainStage/` — live prop-sound triggering from the shared sound library.

---

## 5. Shortcuts (macOS 27 "Describe a Shortcut")

Built with the AI shortcut builder; tag application uses a native **Run AppleScript** step (Finder has no native Shortcuts tag action — no third-party dependencies).

| Shortcut | Purpose |
|---|---|
| `KRI Media Ingest` | Ask project + category → save media to the right pillar folder → apply tags |
| `KRI Client Delivery` | Ask client (dynamic menu from 02-Client folders) + delivery type → create dated deliverables folder → copy, tag, zip, share |
| `KRI New Project` | Ask internal/client + name → scaffold project folder template + README.md → apply tags |
| `KRI Archive Project` | Move project to `05-Archive/[YYYY]/[Project]-Completed/` + add POSTMORTEM.md |

Tagging AppleScript pattern (additive):

```applescript
on run {input, parameters}
    tell application "Finder"
        repeat with f in input
            set f to (f as alias)
            set existingTags to tagNames of f
            set tagNames of f to existingTags & {"Project-Name", "Department", "Draft"}
        end repeat
    end tell
    return input
end run
```

Known limitation: batch-retagging entire archived folder trees is not native — do it via Terminal or accept legacy tags.

---

## 6. Guiding Principles

1. **Apple-inspired:** few things done exceptionally; standards enforced by tooling, not memory; craft on every surface; say no to bloat.
2. **No third-party dependencies** where macOS can do it natively (rsync, cron, AppleScript, afconvert, stock apps).
3. **The Obsidian Protocol spirit:** tools must be removable and modular — no glue, no lock-in.
4. **Decisions are written down** — this file, the decision records in `00-KRI/Decisions/`, and the ADRs in this repo's `docs/decisions/`.
5. **The Vessel's kami must always feel welcome.**

---

## 7. Obsidian Vault Layer (reading room pass, December 2026)

Obsidian is the reading room, not the archive: **the repos remain the source of truth.**

- **Vault root:** open ~/GitLab/ (the local repos folder, §3) as one vault spanning all clones. The folder name is retained local convention; canonical remotes live in the Kitsune-Kits GitHub organization. The .obsidian/ config stays at ~/GitLab/.obsidian/, outside every repo. Never open a single repo as its own vault.
- **The layer lives in kri/notes/:** Home (front door), Forge Map.canvas (clickable native JSON Canvas), Forge Notes (guide and room index), rooms/ (eight stable orientation notes), guides/ (Start Here and How to Read a Repo), archive/ (dated historical snapshots), theme/ (Kitsune Modern), and VAULT.md (doctrine, setup, and the canonical-repo-to-local-folder map). See notes/VAULT.md. The layer remains removable without loss of repo data.
- **Notes link and guide; they never fork state.** PROJECT-STATUS.md in each repo stays canonical for current state. Room notes intentionally omit copied phases, countdowns, CI claims, and status tables. When a note and a repo disagree, the repo wins and the note gets fixed.
- **Native interaction first:** Canvas cards and labelled edges, collapsible path callouts, wiki-links, backlinks, bookmarks, and Mermaid. Home keeps a plain linked-list fallback. Dataview waits for task-file cleanup; custom HTML or JavaScript requires a demonstrated need.
- **One shared surface vocabulary:** semantic light and dark tokens, guide/path/live/archive callouts, visible keyboard focus, contrast-checked text and links, mobile type sizing, reduced motion, and reduced transparency. Meaning is carried by text and structure, never color alone.
- **Under the surface, nothing changes:** git, CI, PRs, persona attribution, and VS Code. A note edit is a commit like any other; commits happen in VS Code or the terminal, not blindly inside Obsidian.
- **Later reading passes remain separate:** firmware and CAD documentation become more readable one repo at a time after their own grounding and viewer-support checks. No firmware or CAD source files are changed by the reading-room layer itself.
