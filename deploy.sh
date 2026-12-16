#!/usr/bin/env bash
# Deploy the Trip Pick Deals page to GitHub Pages.
# Requires: the repo dltjdduq87-blip/trip-pick-deals to exist (created by the user as Public,
# empty, no README). Push access can come from the Pickle GitHub connection (gh is signed in).
set -euo pipefail

REPO="dltjdduq87-blip/trip-pick-deals"
DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR/.."

if ! gh repo view "$REPO" >/dev/null 2>&1; then
  echo "BLOCKED: $REPO does not exist yet."
  echo "Create it at https://github.com/new (name: trip-pick-deals, Public, no README), then run this script again."
  exit 2
fi

cd "$DIR"
if [ ! -d .git ]; then
  git init -q -b main
fi
git add -A
git -c user.name="dltjdduq87-blip" -c user.email="dltjdduq87@gmail.com" commit -q -m "Trip Pick Deals: Trip.com affiliate finder (EN/KO, city + style filters)" || echo "nothing new to commit"
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/${REPO}.git"
git push -u origin main

# Enable GitHub Pages from main / (root)
gh api -X POST "repos/${REPO}/pages" -f "source[branch]=main" -f "source[path]=/" >/dev/null 2>&1 \
  || gh api -X PUT "repos/${REPO}/pages" -f "source[branch]=main" -f "source[path]=/" >/dev/null 2>&1 \
  || echo "NOTE: Pages API returned an error; check Settings > Pages."

URL="https://dltjdduq87-blip.github.io/trip-pick-deals/"
echo "Waiting for $URL ..."
for i in $(seq 1 40); do
  code=$(curl -sS -o /dev/null -w '%{http_code}' -L --max-time 20 "$URL" || true)
  if [ "$code" = "200" ]; then echo "LIVE ($code): $URL"; exit 0; fi
  sleep 15
done
echo "Not live yet (last status: ${code:-none}). Pages build can take a few minutes; re-check $URL"
exit 3
