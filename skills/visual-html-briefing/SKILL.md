---
name: visual-html-briefing
description: 'Design and build visual-first, single-file HTML for decision-makers: executive dashboards, strategy explainers, evidence studies, capability maps, workflow / pipeline flow diagrams and one-page briefings. Use when the user asks for an HTML page, dashboard, web visual, explainer, interactive report, "make it visual", "less text", or to redesign text-heavy HTML. Sketch-first with approval, diagrams instead of tables, every claim labelled by evidence level, fits one screen per view, verified by screenshot.'
argument-hint: '[source content or files] [audience] [number of views] [theme: dark | light | brand]'
---

# Visual HTML briefing

Turns content into a calm, visual, self-explaining HTML page that a C-1 reader understands in
seconds. The model decides **what each view must answer and which picture answers it**; the
starter shell and check script take care of layout mechanics and verification.

Distilled from two reference builds (quality bar, not templates to copy):
- **ACE v0.2 dashboard** – dark analytics shell, 5 question-led views: staircase, fit map, Sankey, risk matrix, verdict checker, timeline, maturity track.
- **Ontology Studio** – light shell with a large animated **flow diagram** (SVG lanes, nodes, moving dots) to show how a workflow runs.

## Non-negotiables
1. **Sketch before code.** Propose views → panels → visual per panel (see [patterns](references/patterns.md)) and get approval. Never invent numbers, structure or diagrams the source does not support; ask.
2. **One question per panel, one message per view.** Panel titles are the reader's questions ("Where is the gap?"); each panel ends with a one-line bold takeaway.
3. **Picture first, words last.** Tables and bullet lists are a last resort. Detail goes into tooltips, click-to-open drawers or an export – not onto the main canvas.
4. **Evidence honesty.** Tag every panel: `Research` (external source) · `Hypothesis` (our proposal or derived rule) · `To verify` (unknown config/data). Say when logic is derived. Show zero as zero.
5. **Fits the screen.** Each view fits 1440×900 without page scroll and no panel clips. Below 1100px it stacks and scrolls.
6. **Single self-contained file.** Inline CSS/JS/SVG, no CDN, no web fonts; works from `file://` and GitHub Pages. Data lives in one `const D = {...}`; views render from it.
7. **Verify by looking.** Run [check.sh](scripts/check.sh): zero overflow, zero JS errors. Then **open every screenshot** and fix what looks wrong before reporting.

## Workflow
1. **Clarify (one round, only unknowns):** audience and the decision they must make · source files · number of views · theme (dark analytics / light editorial / brand) · interactivity (filters, drill-down, what-if) · where it will be published.
2. **Extract** facts into `D`; verify counts with a quick script. Mark each fact research / hypothesis / unknown.
3. **Sketch** for approval with `ask_user`: per view → question title, KPI strip (≤4 numbers), 2–3 panels with chosen visual and one-line takeaway. Apply [principles](references/principles.md).
4. **Build** from [assets/starter.html](assets/starter.html): tokens, brand, views, render functions. Use SVG / CSS-grid visuals from [patterns](references/patterns.md). For a product that will evolve, keep an editable template + a build step that injects data; never hand-edit generated output.
5. **Check:** `bash <skill>/scripts/check.sh path/to/index.html [outdir]` → fix → re-run → read screenshots. Expect 2–3 rounds. Full list: [qa.md](references/qa.md).
6. **Report** briefly: the idea behind each view, what is hypothesis, how to open it. The user commits and pushes unless they ask you to.

## Picking the visual
| Reader's question | Visual |
|---|---|
| Where do we stand? | KPI strip (number + micro-chart) + one hero visual |
| How does it grow or mature? | Staircase / ladder (levels as rising steps, items as dots) |
| Who or what covers which level? | Fit map (rows = items, columns = levels; solid / hatched / empty) |
| Who gets what, through which channel? | Sankey / routing flow (left → middle → right) |
| What is allowed or risky? | 2-axis matrix with items as dots + checker returning an explained verdict |
| How does the process or system work? | **Flow diagram**: lanes, nodes, animated edges (Ontology pattern) |
| What happens when? | Timeline: phases + gate diamonds + exit criteria |
| How solid is each claim? | Maturity track: dot moves through stages left → right |
| What needs a decision? | Decision queue: severity bar, owner, what it blocks |

Avoid by default: pies with >4 slices, 3D, gauges, word clouds, dense tables on the canvas, a paragraph above every chart, identical card grids with nothing to compare, decoration without meaning.
