#!/usr/bin/env bash
# Clears the jsDelivr cache for the widget, its version and the sites list, on the refs
# the sites use (@main, written in the embed snippet, and @latest).
set -euo pipefail

repo="${GITHUB_REPOSITORY:-Romiltec/accessibility-widget-cdn}"
files=(widget.min.js version.json)
for list in *.txt; do
  [ -e "$list" ] && files+=("$list")
done

for ref in main latest; do
  for f in "${files[@]}"; do
    status=$(curl -fsS "https://purge.jsdelivr.net/gh/${repo}@${ref}/${f}" | grep -oE '"status": *"[^"]*"' | head -1 || true)
    echo "@${ref}/${f} ${status:-no answer}"
  done
done
