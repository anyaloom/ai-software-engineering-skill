#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PATTERN='(/Users/|/home/|Mobile Documents|iCloud|llm-wiki|CodexWorkspace|creator-workbench|aicg88|100\.98\.|aurora|zxt|ZXT|ep-edi|小场记|framefield|香港)'

echo "Running privacy audit in $REPO_ROOT ..."
if grep -rnE "$PATTERN" \
  "$REPO_ROOT/skills" \
  "$REPO_ROOT/README.md" \
  --exclude="audit-privacy.sh"; then
  echo "Privacy audit FAILED: sensitive or machine-specific references found." >&2
  exit 1
fi

echo "Privacy audit PASSED (0 matches)."
