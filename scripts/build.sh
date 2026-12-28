#!/usr/bin/env bash
# Builds and signs the index over repo/*.apk, then puts what Pages serves in
# site/. Needs fdroidserver, a JDK, apksigner, keystore.p12 and
# FDROID_KEYSTORE_PASSWORD.
#
#   scripts/build.sh <name of the newest APK>
set -euo pipefail
cd "$(dirname "$0")/.."
newest=${1:?the newest APK\'s name}
fdroid update --pretty
# An APK with the wrong signature is left out of the index with only a
# warning; publishing without the newest version must be an error.
grep -q "\"/$newest\"" repo/index-v2.json || { echo "$newest is not in the index" >&2; exit 1; }
rm -rf site
mkdir site
cp index.html site/
cp -R repo site/repo
