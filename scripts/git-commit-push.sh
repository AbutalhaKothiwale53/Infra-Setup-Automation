#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 \"commit message\" [branch-name]"
  exit 1
fi

commit_message="$1"
branch_name="${2:-feature/terraform-automation-$(date +%Y%m%d%H%M%S)}"

if [[ -n "$(git status --porcelain)" ]]; then
  git checkout -b "$branch_name"
  git add .
  git commit -m "$commit_message"
  git push -u origin "$branch_name"
else
  echo "No changes to commit."
  exit 1
fi

if ! command -v gh >/dev/null 2>&1; then
  echo "gh CLI is not installed. Install GitHub CLI and authenticate before creating a PR."
  exit 1
fi

gh pr create --fill --base main --head "$branch_name" --title "$commit_message"
