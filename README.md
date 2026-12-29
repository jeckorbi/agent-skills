# agent-skills

Personal [Agent Skills](https://agentskills.io) (open `SKILL.md` format) for GitHub Copilot (VS Code, CLI, coding agent) and other skill-aware agents (Claude Code, Codex).

| Skill | Use it for |
|---|---|
| [visual-html-briefing](skills/visual-html-briefing/SKILL.md) | Visual-first single-file HTML for decision-makers: dashboards, explainers, capability maps, workflow flow diagrams. Sketch-first, evidence-labelled, fits one screen, screenshot-verified. |

## Docs
- [protected-publishing](docs/protected-publishing/README.md): share an HTML app or dashboard behind a password while the repo stays private (StatiCrypt + Pages, with a `publish.sh` template).
- [MAC_Quickstart_Public.md](docs/MAC_Quickstart_Public.md): Mac setup, Git/GitHub daily loop and tooling notes (personal details replaced with examples).

## Install
**All projects on this Mac (VS Code Copilot + Copilot CLI):**
```zsh
mkdir -p ~/.copilot/skills
ln -s "$PWD/skills/visual-html-briefing" ~/.copilot/skills/visual-html-briefing
```
**One repository (also used by the Copilot coding agent on github.com):** copy the folder to `<repo>/.github/skills/visual-html-briefing/`.

Then ask e.g. *"Build a visual HTML dashboard from strategy.md for the CIO"*, or call it explicitly with `/visual-html-briefing`.

## Contents of a skill
`SKILL.md` (when + workflow + non-negotiables) · `references/` (principles, patterns, QA, loaded on demand) · `assets/starter.html` (tested shell) · `scripts/check.sh` (headless-Chrome fit check + screenshots).

## Credits
Distilled from the ACE v0.2 dashboard and Ontology Studio builds. Process ideas (plan → critique, avoid templated defaults) align with Anthropic's open [frontend-design](https://github.com/anthropics/skills) skill; no content copied.
