#!/usr/bin/env bash
set -euo pipefail

version="${1:?Package version is required}"
bundle_path="${2:?Attestation bundle path is required}"
tag="${GITHUB_REF_NAME:?GITHUB_REF_NAME is required}"

if [[ ! -f "$bundle_path" ]]; then
  echo "Attestation bundle not found: $bundle_path" >&2
  exit 1
fi

gh release upload "$tag" "$bundle_path" --clobber

# Stamp the notes immediately before publishing the fully prepared draft.
release_date="$(date -u '+%B %-d, %Y')"
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
VERSION="$version" RELEASE_DATE="$release_date" TEMPLATE_PATH="$script_dir/notes.md" python - <<'PY'
import os
from pathlib import Path

template = Path(os.environ["TEMPLATE_PATH"]).read_text()
notes = template.replace("{{VERSION}}", os.environ["VERSION"])
notes = notes.replace("{{RELEASE_DATE}}", os.environ["RELEASE_DATE"])
Path("release-notes.md").write_text(notes)
PY

gh release edit "$tag" --notes-file release-notes.md
# Publishing is deliberately the final operation so immutable releases are complete.
gh release edit "$tag" --draft=false
