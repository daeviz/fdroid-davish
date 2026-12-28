#!/usr/bin/env bash
# Downloads the APKs of Davish's newest releases into repo/. Their signature
# is checked by `fdroid update` against AllowedAPKSigningKeys, and by
# scripts/build.sh, which fails if the newest one was refused.
#
#   scripts/fetch.sh          download the newest $KEEP
#   scripts/fetch.sh latest   only print the newest APK's name
set -euo pipefail
cd "$(dirname "$0")/.."
app=2hjaito/davish
KEEP=${KEEP:-3}

# "tag name" of each published release with an APK, newest first.
apks=$(gh api "repos/$app/releases?per_page=30" --jq '
  [.[] | select(.draft or .prerelease | not)] | sort_by(.published_at) | reverse | .[]
  | .tag_name as $t | .assets[] | select(.name | endswith("-android.apk")) | "\($t) \(.name)"')
[ -n "$apks" ] || { echo "no release of $app has an APK" >&2; exit 1; }

if [ "${1:-}" = latest ]; then
  awk 'NR == 1 { print $2 }' <<<"$apks"
  exit 0
fi

mkdir -p repo
awk -v n="$KEEP" 'NR <= n' <<<"$apks" | while read -r tag name; do
  [ -f "repo/$name" ] || gh release download "$tag" -R "$app" -p "$name" -D repo
done
