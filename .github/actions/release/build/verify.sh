#!/usr/bin/env bash
set -euo pipefail

# Keep the package source as the authority and reject tags that disagree.
version="$(PYTHONPATH=src python -c 'from pycodeupdate.__version__ import __version__; print(__version__)')"
tag="${GITHUB_REF_NAME:?GITHUB_REF_NAME is required}"

if [[ "$tag" != "v$version" ]]; then
  echo "Tag $tag does not match package version v$version." >&2
  exit 1
fi

echo "version=$version" >> "${GITHUB_OUTPUT:?GITHUB_OUTPUT is required}"
