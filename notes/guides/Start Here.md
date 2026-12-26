---
type: kri-guide
aliases: [New to KRI, Orientation]
---

# Start Here

> [!guide] Welcome to the forge
> KRI builds **Vessels**, physical shells for digital souls. This vault is a reading room over the repos. It helps you find the story and the right document; it does not replace the repo’s own state.

## The shape of the organization

```mermaid
flowchart LR
  Hub[KRI · shared doctrine] --> Soul[kitsuneOS · prop OS]
  Soul --> Kogane[Project Kogane]
  Soul --> Lantern[Lantern Vigil]
  Soul --> Saffron[Saffron Blossom]
  Soul --> Comet[Lazy Comet]
  Soul --> First[First Light]
  Shell[kitsunebiOS · retired] -.-> Soul
```

The KRI hub holds shared doctrine. kitsuneOS is the prop OS. Vessel and Study repos hold their own prop, hardware, CAD, garment, and bench work. kitsunebiOS is retained as history.

## Choose your first path

> [!path]- I am new to KRI
> 1. [[kri/ORG-CONTEXT|Read the org context and glossary]]
> 2. [[kri/notes/rooms/kitsuneOS|Visit the kitsuneOS room]]
> 3. Choose one Vessel room from [[kri/notes/Forge Notes|Forge Notes]]
> 4. Open that repo’s live PROJECT-STATUS.md

> [!path]- I am here to build
> 1. Open the relevant repo room
> 2. Read its README and architecture document
> 3. Check PROJECT-STATUS.md and Forge Tasks.md when present
> 4. Read AGENTS.md before changing anything

> [!path]- I am reviewing a decision
> 1. Open the repo’s decision log
> 2. Read the accepted ADR and any superseding ADR
> 3. Use PROJECT-STATUS.md for the current implementation state

## Words you will meet

- **Vessel:** the physical shell that houses a digital soul.
- **Soul:** the prop OS and logic that animate a Vessel.
- **Blade Sled:** the removable, modular brain carrier.
- **Stage-Play:** the Rhai prop model for authored behavior and improv.
- **Study:** a focused craft project that also records its principles.

Full glossary: [[kri/ORG-CONTEXT|ORG-CONTEXT.md]].

---

[[kri/notes/Home|Home]] · [[kri/notes/Forge Map.canvas|Forge map]] · [[kri/notes/guides/Reading a Repo|How to read a repo]]
