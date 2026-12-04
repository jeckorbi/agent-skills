# Principles

What separates the good builds (ACE v0.2, Ontology Studio) from zero-shot output.

## Story
- **The reader has a decision to make.** Name it. Every view answers one question on the way to it; the order of views is the storyline (e.g. *Where do we stand → What can tools do → Who gets what → Is it safe → How do we prove it*).
- **Title = question, footer = answer.** Panel `h2` is the reader's question; the takeaway bar states the answer in one bold sentence plus at most one supporting clause.
- **One hero per view.** The largest panel carries the main message; supporting panels are narrower (e.g. 2:1 grid).
- **Name the gap.** If the analysis has one main finding (a gap, a risk, an outlier), mark it the same way everywhere (one warning colour, one "MAIN GAP" flag) so the eye links views.

## Visual language
- **Encode, don't decorate.** Every colour, size, border and position must mean something and be in a legend. Hatched = partial, dashed outline = outside / not available, solid = strong, faint = reference only.
- **Few colours with fixed meanings.** 1 accent for the subject, 1 warning colour for the main finding, green / red only for good / bad, 3 tag colours for evidence level. Domain colours only when categories matter (≤9, with legend).
- **Position beats colour beats size.** Put ordinal things (levels, phases, maturity) on an axis.
- **Dots for items.** Plotting each real item (task, request, system) as a dot on the visual makes counts tangible and every dot can be clickable.
- **Numbers big, labels small.** KPI: label (12px muted) → value (26–30px bold) → context line (11px dim) → optional micro-chart.
- **Contrast**: body text ≥ 4.5:1; never rely on colour alone (add pattern, label or icon).

## Text budget
- Subtitle under a panel title: ≤ 12 words. Takeaway: ≤ 30 words. Card body: ≤ 2 lines.
- No paragraph on the canvas. Explanations → `data-tip` tooltip; lists and tables → drawer; full data → CSV/JSON export.
- Use the source's own vocabulary; define each code (H3, P2, A4) once in a tooltip or legend.

## Interaction (only where it helps the decision)
- Click a visual element → drawer with its detail (keeps the canvas clean).
- Filter chips for one dimension (e.g. Today / Next / Benchmark) – not dropdown stacks.
- One "what-if" or checker per product if useful: inputs on the left, verdict + reasons on the right, export.
- Hash routing (`#view`) so views are linkable; Esc closes drawers; print / PDF prints all views.

## Evidence
- Three tags, always visible on panels: **Research** · **Hypothesis** · **To verify**. A short legend lives in the rail.
- Sources live in a drawer with links; any mapping you made yourself is labelled as such.
- Show what is *not* there: "0 measured scores so far", "no strong tool in use today".

## Layout
- Shell: left rail (brand, nav with question subtitles, evidence legend, small framework full-form) + main (title row with action buttons, KPI strip, panel grid).
- Grids: `2fr 1fr` (hero + side), `1fr 1fr`, `1fr 2fr`; use `minmax(0,1fr)` to stop overflow.
- Heights: the main area is a flex column of `100vh`; panel bodies flex and must not overflow. Tighten copy before shrinking fonts below 10.5px.
- Brand: logo + organisation / programme line in the rail; full name of any acronym in small text at the bottom and in `<title>`.
