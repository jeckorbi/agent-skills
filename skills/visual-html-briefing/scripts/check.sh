#!/usr/bin/env bash
# Fit + error check and screenshots for a single-file HTML with `.view` sections and #hash routing.
# Usage: bash check.sh path/to/index.html [outdir] [WIDTHxHEIGHT]
set -euo pipefail
FILE="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
OUT="${2:-$(dirname "$FILE")/.shots}"; SIZE="${3:-1440x900}"; W="${SIZE%x*}"; H="${SIZE#*x}"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
[ -x "$CHROME" ] || CHROME="$(command -v google-chrome || command -v chromium || true)"
[ -n "$CHROME" ] || { echo "Chrome not found; set CHROME=/path/to/chrome"; exit 2; }
mkdir -p "$OUT"; TMP="$(mktemp -t vhb).html"

python3 - "$FILE" "$TMP" <<'PY'
import sys
s = open(sys.argv[1], encoding="utf-8").read()
pre = "<script>window.__e=[];addEventListener('error',e=>__e.push(e.message));</script>"
post = """<script>setTimeout(()=>{const r=[];const nav=[...new Set([...document.querySelectorAll('nav a[href^="#"]')].map(a=>a.getAttribute('href').slice(1)).filter(Boolean))];
const vs=nav.length?nav:[...document.querySelectorAll('.view')].map(v=>v.id).filter(Boolean);
for(const v of vs){location.hash=v;dispatchEvent(new HashChangeEvent('hashchange'));
const m=document.querySelector('.main')||document.scrollingElement;
const cur=[...document.querySelectorAll('.view')].find(x=>x.getClientRects().length)||document;
const clip=[...cur.querySelectorAll('.panel .body')].filter(b=>b.scrollHeight-b.clientHeight>2||b.scrollWidth-b.clientWidth>2)
.map(b=>(b.closest('.panel').querySelector('h2')||{}).textContent||'?');
r.push(v+' scroll='+(m.scrollHeight-m.clientHeight)+(clip.length?' clip='+JSON.stringify(clip):''))}
document.title='VHB|'+vs.join(',')+'|'+r.join(' ; ')+'|errors='+JSON.stringify(__e)},600)</script>"""
i = s.find("<head>")
s = (s[:i+6] + pre + s[i+6:]) if i >= 0 else pre + s
open(sys.argv[2], "w", encoding="utf-8").write(s + post)
PY

RES="$("$CHROME" --headless=new --disable-gpu --window-size="$W,$H" --virtual-time-budget=4000 --dump-dom "file://$TMP" 2>/dev/null | grep -o '<title>VHB|[^<]*' | sed 's/<title>VHB|//;s/&quot;/"/g;s/&amp;/\&/g')"
rm -f "$TMP"
[ -n "$RES" ] || { echo "Could not measure (page failed to load?)"; exit 1; }
VIEWS="${RES%%|*}"; REST="${RES#*|}"
echo "$REST" | tr ';|' '\n\n' | sed 's/^ *//'

URL="file://$(python3 -c 'import sys,urllib.parse;print(urllib.parse.quote(sys.argv[1]))' "$FILE")"
IFS=',' read -ra VS <<< "$VIEWS"
for v in "${VS[@]:-}"; do
  [ -n "$v" ] || continue
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --window-size="$W,$H" --virtual-time-budget=2500 \
    --screenshot="$OUT/shot_$v.png" "$URL#$v" >/dev/null 2>&1
done
[ ${#VS[@]} -gt 0 ] && [ -n "${VS[0]}" ] || "$CHROME" --headless=new --disable-gpu --hide-scrollbars \
  --window-size="$W,$H" --screenshot="$OUT/shot_page.png" "$URL" >/dev/null 2>&1
echo "screenshots: $OUT"
