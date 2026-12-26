# Bench kit scripts — kitsuneOS stale-PR rebase round (2026-12-25)

Canonical home: this folder in the KRI hub, so the kits survive clone moves
(the clone of record moved from ~/Developer/kitsuneOS to ~/Documents/kitsuneOS
on 2026-12-25; the kits themselves are location-independent, they cd to the
repo toplevel).

## Sequence (run from anywhere inside the clone of record)

```bash
bash docs/bench/kitsuneOS/preflight.sh                 # or: bash preflight.sh ~/Documents/kitsuneOS
bash docs/bench/kitsuneOS/kit-c2-strip-rebase-74.sh    # strip + rebase #74 (may stop FMT_UNCLEAN by design)
bash docs/bench/kitsuneOS/kit-c3a-fmt-push-74.sh        # rustfmt + full checks + push #74
bash docs/bench/kitsuneOS/kit-c4-push-31-28.sh          # rebase + push #31 and #28
```

(If the scripts are not in your clone, fetch them from this branch of
Kitsune-Kits/KRI, e.g. via the Zed GitHub MCP read tools, and place them under
`docs/bench/kitsuneOS/` or anywhere; they only need a cwd inside the clone.)

## Guardrails (all scripts)

- Every push is force-with-lease pinned to the pinned remote head; a moved remote = STOP.
- #74's strip guard: whole-tree grep, exactly 3 removed lines, else STOP.
- Local check set mirrors ci.yml: thumbv8m release build, clippy -D warnings,
  kri-golden host tests on the host triple, cargo fmt --check, mkdocs --strict when present.
- No merges, no branch deletions, no amends outside the kits. Merges happen forge-side
  (Vibe) under the Architect's per-PR word; squash titles conventional with Piko trailers.
- Report verbatim output back to the forge chat; the forge polls PR check runs live.
- preflight.sh pins EXPECT_MAIN; the forge re-pins it each round.
