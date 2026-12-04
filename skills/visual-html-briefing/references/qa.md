# QA checklist

Run `bash scripts/check.sh <file.html> [outdir]` first. It renders every `.view` in headless
Chrome at 1440×900, prints page and panel overflow plus JS errors, and saves one screenshot per
view (`shot_<view>.png`). Then **open each screenshot** and go through this list.

## Blocking
- [ ] `errors=[]` and every view `scroll<=2`, no panel listed in `clip`.
- [ ] No invented numbers: every figure traces to `D` / the source; zero shown as zero.
- [ ] Every panel has an evidence tag; hypotheses and derived rules are labelled.
- [ ] Opens offline from `file://` (no external URL in `src`/`href` except source links).
- [ ] No secrets, internal URLs or personal data if the page will be public.

## Visual
- [ ] Each view: one obvious hero; the main finding uses the same warning colour everywhere.
- [ ] No text overlapping, truncated labels or wrapped KPI values; SVG labels readable (≥10px).
- [ ] Legends present for every colour / pattern used.
- [ ] Text budget respected (no paragraphs on canvas; takeaway ≤ 30 words).
- [ ] Empty space is intentional – no half-empty panels or stretched cards.

## Interaction
- [ ] Every clickable element opens the right drawer; Esc closes; hash routing works.
- [ ] Filters and presets update visuals; checker verdicts match the rule table.
- [ ] Keyboard: nav and buttons focusable, visible focus ring; `aria-label` on SVG and icon buttons.
- [ ] Print / PDF shows all views; below 1100px width the layout stacks.

## Caveats
- The VS Code integrated browser may report a small viewport (e.g. 838×523); always measure with `check.sh`, not with it.
- Chrome path differs on Windows/Linux: set `CHROME=/path/to/chrome`.
