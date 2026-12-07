#!/usr/bin/env bash
set -euo pipefail

version="${1:?Package version is required}"
tag="${GITHUB_REF_NAME:?GITHUB_REF_NAME is required}"

if gh release view "$tag" >/dev/null 2>&1; then
  gh release edit "$tag" --title "PyCodeUpdate $version"
else
  gh release create "$tag" \
    --verify-tag \
    --title "PyCodeUpdate $version" \
    --notes ""
fi
