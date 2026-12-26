---
type: kri-guide
aliases: [Repo reading guide, Reading documentation]
---

# How to Read a Repo

> [!guide] Use the right document for the right question
> A repo contains orientation, live state, tasks, decisions, evidence, and source files. They are related, but they are not interchangeable.

## The reading order

1. **README.md** answers “what is this and why does it exist?”
2. **PROJECT-STATUS.md** answers “where is the project now?”
3. **Forge Tasks.md**, when present, answers “what is queued?”
4. **ADRs** answer “what was decided, and what superseded it?”
5. **Design and bench documents** answer “how does it work, and what did we measure?”
6. **Source files** answer “what exactly does the repo contain?”

> [!live] When documents disagree
> The repo wins over the vault. PROJECT-STATUS.md wins for project state. An accepted ADR wins for the decision it governs until a newer ADR supersedes it. A task list is a queue, not a status report.

## Reading firmware in Obsidian

- Start with the repo README and its system or architecture map.
- Use [[kri/notes/VAULT|the vault’s code-reading setup]] for syntax-highlighted source reading.
- Treat BENCH-LOG and bench reports as evidence with a date and a seat, not as universal current status.
- Follow [[kitsuneOS/docs/design/system-map|the kitsuneOS system map]] before wandering through individual crates.
- Use the room’s live links to return to status, tasks, and decisions.

## Reading CAD and fabrication documentation

- Start with the repo’s CAD README or fabrication plan, then open the source model.
- Separate **source models**, **exported artifacts**, and **dimensioned documentation**. They serve different readers.
- Read dimensions and tolerances in the governing document, not from a screenshot alone.
- Use the repo’s documented external viewer for formats Obsidian does not render natively; the vault should link to that ritual rather than imitate it badly.
- Begin with [[Project-Kogane/cad/README|Kogane’s CAD reading point]] or [[Study-First-Light/docs/s3-cad-plan|First Light’s CAD plan]] when exploring those rooms.

## Return without losing your place

Every repo room links back to [[kri/notes/Home|Home]], the [[kri/notes/Forge Map.canvas|forge map]], and [[kri/notes/Forge Notes|reading guides]]. Bookmarks and backlinks are there for the path you choose to keep.
