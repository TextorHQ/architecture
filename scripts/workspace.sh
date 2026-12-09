#!/usr/bin/env bash
# Builds the whole Textor workspace in .likec4/workspace/: the shared spec,
# the landscape, and every repo's architecture/ folder from main.
# The MCP server and `npm run explore` read from it.
#
#   scripts/workspace.sh            fetch every repo in repos.txt
#   scripts/workspace.sh loom=../loom   use a local checkout for that repo
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
out="$root/.likec4/workspace"
rm -rf "$out"
mkdir -p "$out"
cp -R "$root/spec" "$root/landscape" "$out/"

declare -A local_checkout=()
for pair in "$@"; do
  local_checkout[${pair%%=*}]=$(cd "${pair#*=}" && pwd)
done

grep -v '^#' "$root/repos.txt" | while read -r repo; do
  [ -n "$repo" ] || continue
  dest="$out/$repo"
  if [ -n "${local_checkout[$repo]:-}" ]; then
    src="${local_checkout[$repo]}/architecture"
  else
    tmp=$(mktemp -d)
    if ! git clone --quiet --depth 1 --filter=blob:none --sparse \
        "https://github.com/TextorHQ/$repo.git" "$tmp" 2>/dev/null; then
      echo "skip $repo: cannot read it" >&2
      continue
    fi
    git -C "$tmp" sparse-checkout set architecture
    src="$tmp/architecture"
  fi
  if [ ! -f "$src/likec4.config.json" ]; then
    echo "skip $repo: no architecture/ yet" >&2
    continue
  fi
  mkdir -p "$dest/.textor"
  cp -R "$src" "$dest/architecture"
  # Each repo includes ../.textor/spec. Give it the spec only, never the
  # landscape: a second `textor` project would be renamed without warning.
  cp -R "$root/spec" "$dest/.textor/spec"
  echo "added $repo"
done
