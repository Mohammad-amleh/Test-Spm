#!/usr/bin/env bash
set -euo pipefail

# make-release.sh (Test-Spm) — publish xcframeworks as remote SwiftPM binaryTargets
# from a PUBLIC repo, so SwiftPM can download the assets with no auth.
#
# Source of zips, in priority order:
#   1. $SRC_DIR/*.xcframework present -> zip them into dist/ with ditto
#   2. otherwise reuse existing dist/*.zip
#
# Usage:
#   ./make-release.sh <tag>            # generate dist zips + Package.swift
#   ./make-release.sh <tag> --publish  # + commit, push, create release, upload

usage() { echo "usage: $0 <tag> [--publish]" >&2; exit 1; }
TAG="${1:-}"; [ -n "$TAG" ] || usage
PUBLISH="${2:-}"

REPO="${REPO:-Mohammad-amleh/Test-Spm}"
BASE_URL="https://github.com/${REPO}/releases/download/${TAG}"
SRC_DIR="${SRC_DIR:-}"
PREFIX="${TARGET_PREFIX:-HUnifyFlutter_}"
LIB_NAME="HUnifyFlutter"
DIST_DIR="dist"
PKG="Package.swift"

# 1. produce/locate the zips
if [ -n "$SRC_DIR" ] && ls "$SRC_DIR"/*.xcframework >/dev/null 2>&1; then
  rm -rf "$DIST_DIR"; mkdir -p "$DIST_DIR"
  for x in "$SRC_DIR"/*.xcframework; do
    name="$(basename "$x" .xcframework)"
    ( cd "$SRC_DIR" && ditto -c -k --keepParent "${name}.xcframework" "$OLDPWD/${DIST_DIR}/${name}.xcframework.zip" )
  done
fi
ls "$DIST_DIR"/*.xcframework.zip >/dev/null 2>&1 || { echo "ERROR: no zips in $DIST_DIR (set SRC_DIR or download assets first)"; exit 1; }

# 2. checksum each zip + build manifest fragments
PRODUCT_LIST=""; TARGET_LIST=""
echo "==> Indexing $(ls "$DIST_DIR"/*.xcframework.zip | wc -l | tr -d ' ') zips for ${TAG}"
for zip in "$DIST_DIR"/*.xcframework.zip; do
  name="$(basename "$zip" .xcframework.zip)"
  target="${PREFIX}${name}"
  if sum="$(swift package compute-checksum "$zip" 2>/dev/null)" && [ -n "$sum" ]; then :; else
    sum="$(shasum -a 256 "$zip" | awk '{print $1}')"
  fi
  printf '    %-34s -> %s\n' "$name" "$sum"
  PRODUCT_LIST+="                \"${target}\",
"
  TARGET_LIST+="        .binaryTarget(
            name: \"${target}\",
            url: \"${BASE_URL}/${name}.xcframework.zip\",
            checksum: \"${sum}\"
        ),
"
done

cat > "$PKG" <<EOF
// swift-tools-version:5.9
// Package.swift — remote binaryTargets from a PUBLIC repo (no Git LFS, no auth). Tag: ${TAG}.
import PackageDescription

let package = Package(
    name: "${LIB_NAME}",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "${LIB_NAME}",
            targets: [
${PRODUCT_LIST}            ]
        ),
    ],
    targets: [
${TARGET_LIST}    ]
)
EOF
echo "==> Wrote ${PKG}"

if [ "$PUBLISH" = "--publish" ]; then
  command -v gh >/dev/null || { echo "ERROR: gh not found"; exit 1; }
  BRANCH="$(git branch --show-current)"
  git add "$PKG" make-release.sh
  git commit -m "Release ${TAG}: remote binary xcframeworks (public, no LFS)"
  git push -u origin "$BRANCH"
  gh release create "$TAG" "${DIST_DIR}"/*.xcframework.zip \
     --repo "$REPO" --target "$BRANCH" --title "$TAG" \
     --notes "Flutter binary xcframeworks ${TAG} (remote SwiftPM binaryTargets, public)."
  echo "==> Published: https://github.com/${REPO}/releases/tag/${TAG}"
fi