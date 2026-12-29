#!/usr/bin/env bash
# Template: encrypts index.html with StatiCrypt and commits it to the local gh-pages branch.
# It never pushes: you review and run the printed push command yourself.
# Only the encrypted page leaves this machine via gh-pages; the readable source stays on main (private repo).
#
# Usage:  ./publish.sh            # asks for the password (hidden)
set -euo pipefail
cd "$(dirname "$0")"

REMEMBER_DAYS=30
# --- Set these per project ---
TITLE="My dashboard"          # lock-screen title
OWNER="Your Name"             # shown on the lock screen
PLAIN_MARKER="Some phrase that only appears in the readable page"  # safety check: must NOT appear in the output
# ------------------------------

if [[ -z "${STATICRYPT_PASSWORD:-}" ]]; then
  read -rsp "Password for the published page: " STATICRYPT_PASSWORD; echo
  read -rsp "Repeat password: " again; echo
  [[ "$STATICRYPT_PASSWORD" == "$again" ]] || { echo "Passwords do not match." >&2; exit 1; }
fi
[[ ${#STATICRYPT_PASSWORD} -ge 12 ]] || { echo "Use at least 12 characters." >&2; exit 1; }
export STATICRYPT_PASSWORD

# Corporate TLS inspection: let Node trust the macOS system certificates (this run only).
CA=$(mktemp); trap 'rm -rf "$CA" _site' EXIT
security find-certificate -a -p /Library/Keychains/System.keychain \
  /System/Library/Keychains/SystemRootCertificates.keychain > "$CA" 2>/dev/null || true
export NODE_EXTRA_CA_CERTS="$CA"

rm -rf _site
npx --yes staticrypt@3.5.4 index.html -d _site --short \
  --config .staticrypt.json \
  --remember "$REMEMBER_DAYS" \
  --template-title "$TITLE" \
  --template-instructions "Internal preview for invited colleagues. Please do not forward the link or password. Owner: $OWNER." \
  --template-button "Open dashboard" \
  --template-placeholder "Password" \
  --template-remember "Remember me on this device for $REMEMBER_DAYS days" \
  --template-error "Wrong password" \
  --template-color-primary "#2B2D33" \
  --template-color-secondary "#FEE600"
touch _site/.nojekyll

grep -q "$PLAIN_MARKER" _site/index.html && { echo "Plain text found in output - aborting." >&2; exit 1; }

SRC=$(git rev-parse --short HEAD)
WT=$(mktemp -d)
if git show-ref --quiet refs/heads/gh-pages; then
  git worktree add -q "$WT" gh-pages
else
  git worktree add -q --detach "$WT" && git -C "$WT" checkout -q --orphan gh-pages && git -C "$WT" rm -rqf . || true
fi
cp _site/index.html _site/.nojekyll "$WT"/
git -C "$WT" add index.html .nojekyll
if git -C "$WT" diff --cached --quiet; then
  echo "No change to publish."
else
  git -C "$WT" commit -qm "Publish encrypted build of $SRC"
  echo "Committed encrypted build of $SRC to gh-pages."
fi
git worktree remove --force "$WT"

echo "Not pushed. To publish, run:  git push origin gh-pages"
