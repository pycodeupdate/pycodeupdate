#!/usr/bin/env bash
set -euo pipefail

version="${1:?Package version is required}"
tag="${GITHUB_REF_NAME:?GITHUB_REF_NAME is required}"

if gh release view "$tag" >/dev/null 2>&1; then
  is_draft="$(gh release view "$tag" --json isDraft --jq '.isDraft')"
  # Do not try to reopen or edit an immutable release during a workflow rerun.
  if [[ "$is_draft" != "true" ]]; then
    echo "Release $tag is already published; refusing to modify it." >&2
    exit 1
  fi
  gh release edit "$tag" --title "PyCodeUpdate $version"
else
  gh release create "$tag" \
    --verify-tag \
    --draft \
    --title "PyCodeUpdate $version" \
    --notes ""
fi
