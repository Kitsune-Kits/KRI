# Reference shelf — agent access

> 🦊 *Coco Sensei — the front door for agents. Few files, each excellent; one canonical dataset, three views.*

This shelf holds the Bambu PLA color reference in three forms, all generated from the same six official Bambu Lab hex-code tables (saved by the Architect 2026-12-05 and 2026-12-30):

| File | Meant for | What it gives you |
|---|---|---|
| `bambu-pla-colors.json` | **Agents / code (canonical data)** | 88 structured records with an embedded schema (`fields`), `families`, `sources`, and `method` |
| `bambu-pla-colors.csv` | Humans who want to sort | GitHub renders it as a sortable, searchable table — click any column header |
| `bambu-pla-colors.md` | Humans who want to look | Swatches, collapsible hue families, hue-sorted rows, provenance |

**Maintenance law:** the JSON is the canonical dataset. The CSV and Markdown are generated views of it. When data changes, all three change together in one commit — never edit only one.

## Querying the database

Path from the repo root: `docs/reference/bambu-pla-colors.json`. No server, no dependencies — read it with any JSON parser.

### jq examples

```bash
# Every Basic color
jq '.colors[] | select(.line=="Basic") | {name, hex}' docs/reference/bambu-pla-colors.json

# Look up one hex
jq '.colors[] | select(.hex=="#FF6A13")' docs/reference/bambu-pla-colors.json

# Everything in a hue family
jq '.colors[] | select(.family=="Blue") | .name' docs/reference/bambu-pla-colors.json

# All chromatic colors sorted by hue (neutrals sort last)
jq '.colors | sort_by(.h_deg // 999) | .[] | [.family, .name, .h_deg] | @tsv' docs/reference/bambu-pla-colors.json

# Count per line
jq '.colors | group_by(.line) | map({line: .[0].line, count: length})' docs/reference/bambu-pla-colors.json
```

### Python

```python
import json

db = json.load(open("docs/reference/bambu-pla-colors.json"))
blues = [c for c in db["colors"] if c["family"] == "Blue"]
orange = next(c for c in db["colors"] if c["hex"] == "#FF6A13")
print(orange["rgb"])  # {'r': 255, 'g': 106, 'b': 19}
```

### Nearest color to a target hue

```python
target = 200.0
chromatic = [c for c in db["colors"] if c["h_deg"] is not None]
nearest = min(chromatic, key=lambda c: min(abs(c["h_deg"] - target), 360 - abs(c["h_deg"] - target)))
```

## Adding or changing colors

1. Add the color to the relevant source table data (Bambu's published hex only).
2. Recompute HSV and family with the same rules as `method` in the JSON.
3. Regenerate JSON, CSV, and Markdown together; update the counts in the chart's summary table and the docs map if a line is added.
4. Open a PR — this shelf changes by PR only, like the rest of the hub.

*Shelf maintained by ✨ Nui (color) and 🦊 Coco Sensei (agent access), KRI.*