# The KRI Vault: Doctrine & Setup

> Obsidian is the reading room. The repos are the archive.
> This layer is designed for people: orientation, visual explanations, and deliberate paths into the work.

## The Three Laws of the Vault Layer

1. **The repos are the truth.** Every PROJECT-STATUS.md, ADR, design doc, and plan lives in its repo. Vault notes link and guide; they never fork state. If a note and a repo disagree, the repo wins and the note gets fixed.
2. **One vault, spanning all clones.** Open ~/GitLab/ (the existing local repos folder, per ORGANIZATION-SYSTEM §3) as a single Obsidian vault. The folder name is local history; the canonical remotes are in the Kitsune-Kits GitHub organization. The Obsidian config lands in ~/GitLab/.obsidian/, outside every repo. **Never open a single repo as its own vault.**
3. **Removable, no glue: the Obsidian Protocol spirit.** The entire layer is kri/notes/ plus ~/GitLab/.obsidian/. Delete both and zero repo data is lost. Obsidian can be uninstalled tomorrow with nothing of value inside it.

*Amended 2026-10-31 (Door 2): the vault root is a local-only meta-repo, not truth. Amended 2026-12-23: the reading room gains a visual map, guided rooms, and a shared surface vocabulary.*

## Under the Surface (what does NOT change)

- Git, CI, PRs, persona attribution: untouched. A note edit is a commit like any other, with branch prefix and trailers.
- VS Code edits these same files happily. Wiki-links, Canvas JSON, and plugin blocks remain ordinary text to non-Obsidian tools.
- Commits are made in VS Code or the terminal. Obsidian stays the reading room. If Obsidian Git is used, pick one owner per file state; never let two tools commit blindly.

## Setup (once, about 2 minutes)

1. Obsidian → Open folder as vault → ~/GitLab.
2. Core plugins on: **Canvas**, Graph, Backlinks, Outline, Tags.
3. Optional: Homepage can make Home the landing note. **Dataview is deferred** until task-file names and stale task references are cleaned up; the reading room does not need it.
4. Start at [[kri/notes/Home|Home]], then open [[kri/notes/Forge Map.canvas|the Forge Map]].
5. Keep the clone folder names in the map below. Wiki-links use these local folder names, which are not always identical to canonical repo names.

## What Lives Where

- **Each repo:** the truth, including PROJECT-STATUS.md, ADRs, design docs, plans, firmware, CAD, and bench evidence.
- **kri/notes/Home.md:** the front door, with guided paths, an embedded Forge Map, and a plain linked-list fallback.
- **kri/notes/Forge Map.canvas:** a native JSON Canvas with clickable room cards and labelled relationship edges.
- **kri/notes/Forge Notes.md:** the guide and room index, not a copied status digest.
- **kri/notes/rooms/:** eight stable orientation rooms. They explain what a repo is and where to read next; they do not duplicate phases, countdowns, CI claims, or current-status tables.
- **kri/notes/guides/:** [[kri/notes/guides/Start Here|Start Here]] and [[kri/notes/guides/Reading a Repo|How to Read a Repo]].
- **kri/notes/archive/:** dated historical snapshots with explicit archive banners, including [[kri/notes/archive/2026-10-14-Forge-Notes|the 2026-10-14 Forge Notes snapshot]]. Archive material is never presented as current.
- **kri/notes/theme/kri-theme.css:** the removable Kitsune Modern surface.
- **kri/notes/VAULT.md:** this doctrine and setup record.
- **kri/notes/TASKS-DOCTRINE.md:** existing task-layer canon, awaiting its own freshness pass.

### Clone folder map

| Canonical GitHub repo | Vault folder | Reason |
|---|---|---|
| KRI | `kri` | Existing local name retained |
| kitsuneOS | `kitsuneOS` | Exact repo name |
| Project-Kogane | `Project-Kogane` | Exact repo name |
| Project-Lantern-Vigil | `Project-Lantern-Vigil` | Exact repo name |
| Project-Saffron-Blossom | `Project-Saffron-Blossom` | Exact repo name |
| Project-Lazy-Comet | `Project-Lazy-Comet` | Exact repo name |
| Study-First-Light | `Study-First-Light` | Exact repo name |
| kitsunebiOS | `kitsunebios` | Existing local name retained; retired history |

Do not rename a clone casually. If a folder changes, update every affected wiki-link and Canvas file target in the same reviewed change.

### Interaction vocabulary

- **Canvas cards and edges:** open a room from its card in the full-size map; read edge labels for doctrine, build-time, shared-Soul, and retirement relationships; use Zoom to fit when needed.
- **Collapsible path callouts:** choose a reading path without front-loading every route.
- **Wiki-links, backlinks, and bookmarks:** move between orientation and live repo documents while keeping a trail back.
- **Mermaid:** the Start Here guide carries a small organization diagram.
- **Plain links:** Home always retains a non-visual route to every room. Custom HTML or JavaScript requires a demonstrated need; native Obsidian features come first.

## The iPad Ritual (Working Copy)

The iPad cannot open the Mac's folders. Working Copy is the bridge: a real git client that clones, pulls, commits, and pushes.

1. Install Working Copy, connect your GitHub account, and add each repo by its canonical URL: `https://github.com/Kitsune-Kits/<repo>.git`.
2. In Obsidian on iPad, create an empty vault named kitsune-kits, stored On My iPad.
3. In each Working Copy repo, use Share → Link Repository to Folder → choose a subfolder inside the vault. Name that subfolder exactly as shown in the **Clone folder map** above, not automatically after the canonical repo name.
4. Rhythm: pull in Working Copy before reading; edit deliberately; commit and push in Working Copy or another git client afterward.
5. The iPad vault's .obsidian config lives in the vault root, never inside a repo. The three laws hold on both devices.

## The Theme: Kitsune Modern

*Tradition is the structure, the future is the light.* The snippet uses semantic tokens for two deliberate appearances: Foxfire White paper with Sumi Ink in light mode, and Foxfire White reading on Sumi Ink in dark mode. Sans carries working headings and body text, Mincho is earned for the inline title and ceremony, and Mono carries code. Gold-Leaf lives at joints and large dark-ground lettering, not small text on light paper. Jade marks links and living states; crimson is reserved for errors and seals.

- **Canonical source:** [[kri/notes/theme/kri-theme.css|kri-theme.css]]. Presentation only; the theme never changes repo content.
- **Shared callout forms:** `guide` for orientation, `path` for collapsible reading routes, `live` for canonical current documents and freshness rules, and `archive` for historical material. Every form has a text label; color is never the only carrier of meaning.
- **Accessibility:** visible keyboard focus, contrast-checked text and link tokens, a mobile type scale, reduced-transparency solid surfaces, and a static Foxfire glow when reduced motion is requested.
- **Mac ritual:** install the Mincho once with `brew install --cask font-shippori-mincho`, then copy the snippet into the vault:

      mkdir -p ~/GitLab/.obsidian/snippets
      cp ~/GitLab/kri/notes/theme/kri-theme.css ~/GitLab/.obsidian/snippets/

  Enable **kri-theme** under Settings → Appearance → CSS snippets.
- **iPad ritual:** copy kri-theme.css from the Working Copy kri clone into the iPad vault's .obsidian/snippets/ folder, then enable it under Settings → Appearance. New York is the graceful Mincho fallback.
- **Removable:** delete the snippet and the theme is gone. No glue, no lock-in.

## Code in the Reading Room

Source files live in the repos, and the vault spans the repos.

1. **Settings → Files & Links → Detect all file extensions: on.** Source files appear in the file explorer and quick switcher. Hidden folders such as .git and .obsidian stay hidden.
2. **Optional community plugin: Code Viewer** adds syntax highlighting for supported source extensions. Native Markdown reading does not depend on it. Firmware and CAD passes must verify actual Mac and iPad support before calling any source or model format readable.

- Wiki-links can reach source directly, for example [[Project-Kogane/kogane.rhai|kogane.rhai]] or [[kri/notes/theme/kri-theme.css|the theme itself]].
- The file explorer becomes dense when every extension is visible. Home, the Forge Map, and room notes are the curated routes; the explorer is not the front door.
- Real editing sessions belong to VS Code or the terminal. An in-vault editor is not default doctrine.
- STL, STEP, and other CAD exchange formats need a documented external viewing ritual where Obsidian has no native renderer. The vault links to that ritual rather than imitation rendering.

## Door 2 — the Vault Root Meta-Repo (ruling of 2026-10-31)

**The ruling.** `~/GitLab/` is a **local-only git meta-repo**. The clones inside it are registered as **submodules**. The meta-repo commits exactly two files — `.gitignore` and `.gitmodules` — and **never gets a remote**; it is never pushed anywhere. It is scaffolding, not truth: dissolving it (`rm -rf ~/GitLab/.git .gitmodules .gitignore`) leaves every clone untouched, with its own history and remote. Law 3 holds.

**Why.** Obsidian Git needs one git root to see. With the meta-repo, in-vault pull works natively at the vault root while commits stay deliberate, per repo, as always. Door 1's terminal loop remains the fallback.

**Migration (once, on the Mac — non-destructive; it absorbs the existing clones. Commit or stash any uncommitted work in a clone first):**

```sh
cd ~/GitLab
git init
git config submodule.recurse true   # root pulls reach into the clones
for d in */; do
  d="${d%/}"
  [ -d "$d/.git" ] || continue
  git submodule add -b "$(git -C "$d" rev-parse --abbrev-ref HEAD)" "$(git -C "$d" remote get-url origin)" "$d"
done
cat > .gitignore <<'EOF'
/*
!/.gitignore
!/.gitmodules
EOF
git add .gitignore
git commit -m "chore(vault): door 2 — local-only submodule meta-repo"
```

**Obsidian Git (now allowed at the root only).** Install the plugin, turn **off** auto commit-and-push (the root has no remote; the clones still commit from VS Code / terminal per existing law), turn **on** pull on startup plus a pull interval. Pull is the reading ritual; commit stays deliberate.

**Accepted costs.** Submodule clones sit on detached HEAD by nature — branch work inside each clone is unchanged, and the `-b` pin keeps the meta-repo tracking each clone's main. A fresh re-clone of the whole arrangement needs `git clone --recurse-submodules` (rare — the root never lives on a server). `git status` at the root shows submodule dirt as noise; read it as weather.

**Door 1 fallback.** If the meta-repo ever sours, dissolve it with the `rm -rf` above and the terminal pull loop resumes — nothing else changes.
