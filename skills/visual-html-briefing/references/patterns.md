# Visual patterns

Each pattern: when to use · data shape · how to build. All are plain CSS grid or inline SVG –
no chart library. The starter ships `staircase`, `fitMap`, `flow`, `sankey` and `matrix` helpers.

## KPI strip
- **Use:** top of every view, 4 cards max. One card may be the *finding* (warning border).
- **Data:** `[label, value, context, micro?]`; micro = bars `[n…]` or a stacked segment bar.
- **Build:** grid `repeat(4,1fr)`; micro-chart is 5–8 small flex bars aligned right.

## Staircase (growth / maturity levels)
- **Use:** capability levels, maturity stages, seniority of use. Shows demand per level and coverage under it.
- **Data:** `levels[]`, `items[] {level, category}`, optional `coverage[row][level] = 0|1|2`.
- **Build:** grid `labelcol + repeat(n,1fr)`; each column = dots (items, coloured by category) above a step whose height grows with the level; coverage rows beneath (solid / hatched / dashed). Highlight the finding column.

## Ladder (what each level adds)
- **Use:** explaining cumulative capability (each step adds X).
- **Build:** vertical `column-reverse` list of rungs: badge · name + one-liner · meter `k/N` with `+new`. Tooltip lists the new items.

## Fit map (who covers which level)
- **Use:** tools / vendors / teams vs. levels or requirements. Replaces the classic comparison table.
- **Data:** `rows[] {name, group, fit: [0|1|2…]}`.
- **Build:** grid `200px repeat(n,1fr)`; cells are 24px pills: 2 = solid accent, 1 = hatched (`repeating-linear-gradient`), 0 = dashed outline. Group header rows (Today / Next / Reference) + filter chips. Mark the gap column on header and cells (don't add grid items that shift columns).

## Sankey / routing flow (who → channel → what)
- **Use:** personas → governed workspace → tool; demand → process → system.
- **Data:** `left[]`, `mid[]`, `right[]`, `links [{from,to,strength}]`.
- **Build:** SVG; nodes as rounded rects in three columns; links as cubic Béziers `M x1 y1 C mx y1, mx y2, x2 y2`; strength = solid vs. dotted (`stroke-dasharray`). Selecting a left node highlights its paths and dims the rest; a summary card below lists the result in words.

## Flow diagram (how a workflow runs) – Ontology pattern
- **Use:** pipelines, agent orchestration, request lifecycle, A/B arms, data lineage.
- **Data:** `stages[]` (column headings), `nodes [{id, stage, lane, label, kind}]`, `edges [{from,to,lane}]`.
- **Build:** one large SVG (`viewBox` ~1280×560, `width:100%`) on a contrasting stage panel. Stage names as a top row of tracked labels; lanes as horizontal bands (e.g. Arm A top, Arm B bottom, shared centre hub as a circle). Nodes = rounded rects with 1px outline; edges = curves. **Motion with meaning:** a moving dot (`<circle>` + `<animateMotion>` along the edge path) or animated `stroke-dashoffset` only while that step runs / on replay. Click node → inspector drawer with the real detail (SQL, rows, timing). Dashed edge = optional / mentioned, colour = lane.

## Matrix (allowed / risk)
- **Use:** capability × authority, likelihood × impact, effort × value.
- **Build:** grid `rowlabels + repeat(n,1fr)`; cell colour = policy class (Standard / Conditional / Formal / Outside), items plotted as small dots inside cells; click cell → drawer listing items. Pair with a checker that highlights the matching cell.

## Checker / verdict
- **Use:** "would this request be allowed?", eligibility, routing.
- **Build:** compact form (example presets + 3–4 selects + "edit context" chips) → big verdict word in its colour → stage track (Standard → … → Blocked) → top 3 reasons (+ more) → export JSON. Logic is a pure function, labelled as advisory.

## Timeline
- **Use:** plans and roadmaps. Phases as cards with a coloured top bar, a gate diamond between phases, exit criterion with ✓, owners in tooltip, an end marker ("Then decide").

## Maturity track
- **Use:** evidence or readiness per element. Rows = elements, columns = stages; filled dot = reached, ring = current, line fills up to current. Basis in tooltip.

## Decision queue
- **Use:** open issues that block progress. Header with count; items with left severity bar, title + tag, one-line body, chips "Blocks X" + "Owner: Y".

## Drawer, tooltip, export
- Drawer: right side sheet, title + kicker, `dl.kv` facts, chips, table only here. Esc / backdrop closes.
- Tooltip: one global `#tip` positioned from `[data-tip]` on hover/focus; supports `\n`.
- Export: CSV via `Blob`, JSON for verdicts, Print/PDF via `@media print` showing all views.
