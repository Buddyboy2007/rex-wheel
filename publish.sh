#!/usr/bin/env bash
# Refresh the public REX Match Picker (github.com/Buddyboy2007/rex-wheel, served by GitHub Pages).
# Rebuilds data.json from the live tournament (entrants, results, matches already picked), copies any new
# portraits, and commits + pushes only when something changed. Safe to run on a timer.
set -euo pipefail
cd "$(dirname "$0")"
T=~/.local/share/rex-tournament
IMGSRC=~/.local/share/smash-bros-comp/rex/img
python3 - "$T" "$IMGSRC" <<'PY'
import json, os, shutil, sys
T, src = sys.argv[1], sys.argv[2]
P = json.load(open(T + '/entrants.json'))['players']
try: res = json.load(open(T + '/state.json')).get('results', {})
except Exception: res = {}
try: played = json.load(open(T + '/wheel.json')).get('played', [])
except Exception: played = []
try: ranks = {k: v.get('rank') for k, v in json.load(open(T + '/tiles/index.json')).items()}
except Exception: ranks = {}
keep = ('id', 'name', 'short', 'fighter', 'fshort', 'img')
players = [{k: p[k] for k in keep} for p in P]
try: tiers = {k: v.get('tier') for k, v in json.load(open(T + '/tiles/index.json')).items()}
except Exception: tiers = {}
fs = sorted({p['fighter'] for p in P})
ranks = {f: ranks[f] for f in fs if isinstance(ranks.get(f), (int, float))}
tiers = {f: tiers[f] for f in fs if tiers.get(f)}
d = {'players': players, 'results': res, 'played': played, 'ranks': ranks, 'tiers': tiers}
new = json.dumps(d, indent=1, ensure_ascii=False) + '\n'
old = open('data.json').read() if os.path.exists('data.json') else ''
if new != old: open('data.json.tmp', 'w').write(new); os.replace('data.json.tmp', 'data.json')
os.makedirs('img', exist_ok=True)
for p in P:
    if not os.path.exists('img/' + p['img']) and os.path.exists(src + '/' + p['img']): shutil.copy2(src + '/' + p['img'], 'img/' + p['img'])
PY
[ -d .git ] || exit 0
git add -A
if git diff --cached --quiet; then echo "nothing changed"; exit 0; fi
git -c user.name=Buddyboy2007 -c user.email=Buddyboy2007@users.noreply.github.com commit -q -m "Update bracket data $(date '+%Y-%m-%d %H:%M')" -m "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>"
git push -q origin main && echo "pushed"
