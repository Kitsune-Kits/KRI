# ADR-0022: KRI foundation retention and foundational tenets

- **Status:** Accepted
- **Date:** 2026-12-21
- **Persona:** 🦊 Coco Sensei (lead)
- **Scope:** org-wide

## Context

The Design Bible and Personal Knowledge are working drafts. The previous
maintenance rule allowed passages to graduate into the KRI repo only after
they proved out repeatedly, so a new foundational addition could remain
outside the retained repo record. The Architect has supplied two foundation
tenets for retention: inherited standards must not hold back the future,
and practicality and functionality must not outrank aesthetics and
enjoyment.

## Decision

1. **Forward motion:** standards serve the work, not the reverse. We do not
   preserve an existing standard merely because it has always been the
   standard. We ask what can be, not only what is, and move toward that
   future even when it requires replacing an inherited standard.
2. **Joy:** products are made to be enjoyed, not merely accepted. We do not
   put practicality and functionality above aesthetics and enjoyment. A
   more practical or capable option is not automatically the better choice;
   we favor the design that inspires joy and makes people want to use it.
3. **Foundation retention:** every addition to KRI foundational doctrine,
   including Design Bible foundations and philosophy tenets, must also be
   added to the canonical `Kitsune-Kits/KRI` GitHub repo in the same work
   session, through the normal PR workflow. Use the relevant canonical
   document or a new ADR. The Design Bible and Knowledge are working drafts,
   not the retention copy.
4. A foundation addition is retained only when its repo change lands on
   `main`. Until then it remains proposed. Accepted ADRs are immutable;
   changes to accepted doctrine require a superseding ADR.

The philosophy summary lives in [ORG-CONTEXT.md](../../ORG-CONTEXT.md), and
the agent-facing rule lives in [AGENTS.md](../../AGENTS.md).

## Consequences

- Foundational additions gain a durable, reviewed home instead of depending
  on a chat or a Knowledge edit.
- Every foundation addition now carries a repo PR, even before repeated
  proof; this is intentional retention cost.
- Blast radius: org-wide doctrine and every agent or repo that consumes the
  KRI hub. No product code, firmware, or build configuration changes.
