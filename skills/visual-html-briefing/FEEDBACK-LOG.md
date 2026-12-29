# Feedback log

Rules: read before use; append after feedback; a lesson seen in 2+ separate projects is proposed to the
user; nothing changes in the skill without explicit approval.

## Adopted rules

| # | Rule | Since | From |
|---|---|---|---|

## Candidate lessons

| Lesson | Seen in | Status |
|---|---|---|
| A landing page that links to a repo needs a reader path (what to read first: idea → design → scoring → install), not only action buttons; question whether every button is needed (e.g. download vs clone) | Ontology Studio 0.5.1 | candidate (1 project) |
| Share a view, not the repo: private source repo, StatiCrypt-encrypted page on Pages, owner pushes; see agent-skills/docs/protected-publishing | ace-dashboard | candidate (1 project) |

## Log

- **2026-12-28 · Ontology Studio 0.5.1 landing page + public README.** Liked: the approved one-diagram landing page went live as it was. Changed: the user wanted a short 'start here' path to the tool's idea and logic (design doc sections) before the install steps, and asked whether *Download the extension* is needed when people can install from source; the README now has a Start-here table and Option 1 VSIX / Option 2 source. Scope: probably reusable (any briefing page that points to a repo).

- 2026-12-29 · ace-dashboard (password-protected copy of ACE v0.2 on internal Pages) · Liked: private repo + encrypted page, owner name in the app · Changed: agent had pushed during setup; publish.sh is now commit-only and the owner pushes · Looks reusable for any app/dashboard shared with a closed group.
