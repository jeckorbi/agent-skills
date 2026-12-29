# Protected publishing: private repo, password-protected page

A pattern for sharing a single-file HTML app or dashboard with a small group while keeping the source private. People get **the page only**: not the repo, not the `.md` files, not a readable copy of the HTML.

Proven on an executive dashboard, published on an internal GitHub Enterprise Server Pages site.

## When to use it
- You want to share a view (dashboard, briefing, static app) with invited colleagues only.
- The source, notes and docs must not be cloned or re-used.
- A shared password is good enough. You do **not** need to know who opened it (see [Limits](#limits)).

## The pattern

```
private repo ── main ──────► readable index.html, README, notes   (only you)
             └─ gh-pages ──► encrypted index.html + .nojekyll     (published)
                                   │
                                   ▼
                      Pages URL → lock screen → password → app
```

1. **Source stays private.** Keep the readable `index.html` and all docs on `main` in a **private** repo. Never add readers as collaborators.
2. **Encrypt the page.** [StatiCrypt](https://github.com/robinmoisson/staticrypt) wraps the page in AES-256 encryption with a PBKDF2-derived key. The browser decrypts it after the right password is entered.
3. **Publish only the encrypted file.** The `gh-pages` branch holds just `index.html` (encrypted) and `.nojekyll`: no README and no source.
4. **The owner pushes.** [publish.sh](publish.sh) encrypts and commits locally, then prints the push command. Nothing goes live without your own `git push`.
5. **Show the owner in the app.** Put a small "Author & owner: Name" line in the UI and on the lock screen, not only in Git logs.

## Where to host it

| Host | Who can reach it | Repo setup | Use when |
|---|---|---|---|
| Internal GitHub Enterprise Server Pages | Company network only | One **private** repo: `main` holds the source, `gh-pages` the encrypted file | Default for internal audiences |
| github.com, free plan | Anyone with the link | Pages from a private repo needs a paid plan, so use **two repos**: private source plus a public "site" repo that holds only the encrypted file | Readers without internal Git access |
| Sign-in host (Cloudflare Access, Azure Static Web Apps + Entra ID) | Named people who sign in | Any | You need per-person access, revocation or an access log |

Note: an *internal* repo on Enterprise Server is visible to every employee. Use **private** for the source.

## Rules
- Never write the password to a file, commit, script or CI variable. `publish.sh` reads it from a hidden prompt or from `STATICRYPT_PASSWORD` for that run only.
- Use at least 12 characters. If the password ever appears in a chat or ticket, change it.
- Keep `.staticrypt.json` (the salt) committed on `main`. "Remember me" logins then survive new releases, but not a password change.
- Safety check: the script aborts if a phrase from the readable page appears in the output (`PLAIN_MARKER`).
- To change the password, re-run `publish.sh` with a new one and push. The old password and saved logins stop working immediately.
- Behind a corporate TLS proxy, the script lets Node trust the macOS system certificates (`NODE_EXTRA_CA_CERTS`) for that run only.

## Test before sharing
1. In a private window, a wrong password is rejected and the page stays a lock screen.
2. The right password opens every view; run the layout fit check again.
3. In a private window (signed out), the repo URL and raw file URLs show a 404 or a login, never the source.
4. `view-source` of the live page shows no readable content.

## Limits
- A password can be forwarded. You cannot tell who opened the page or how often.
- Security depends on the password's strength: anyone with the HTML file can try passwords offline.
- If you need named access, revocation per person or analytics, move to a sign-in host.

## Files
- [publish.sh](publish.sh): template. Set `TITLE`, `OWNER` and `PLAIN_MARKER` at the top, then run it from the repo root (it needs `npx`).
