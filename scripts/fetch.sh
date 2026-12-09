#!/usr/bin/env bash
# Run from another Textor repo. Fetches the shared spec and landscape into
# .textor/ (git-ignored) so that repo's architecture/ can import from `textor`.
#
#   curl -fsSL https://raw.githubusercontent.com/TextorHQ/architecture/main/scripts/fetch.sh | bash
set -euo pipefail

ref=${TEXTOR_ARCHITECTURE_REF:-main}
tmp=$(mktemp -d)
git clone --quiet --depth 1 --branch "$ref" --filter=blob:none --sparse \
  https://github.com/TextorHQ/architecture.git "$tmp"
git -C "$tmp" sparse-checkout set spec landscape
version=$(sed -n 's/.*"likec4": "\([^"]*\)".*/\1/p' "$tmp/package.json")
rm -rf .textor
mkdir -p .textor
cp -R "$tmp/spec" "$tmp/landscape" .textor/
rm -rf "$tmp"
echo "$version" > .textor/likec4-version
echo "fetched TextorHQ/architecture@$ref into .textor/ (likec4 $version)"
