#!/usr/bin/env bash
# Builds one .skill package per language into dist/ and writes the release notes.
set -euo pipefail

skill=gd-context-mason
languages="de en"

version=$(sed -n '/^## Version/,$p' "$skill/SKILL.md" | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | head -1)
[ -n "$version" ] || { echo "No version found in SKILL.md"; exit 1; }

if grep -rlE '^private: true' "$skill"/profiles-*; then
  echo "Private files found, nothing is built."
  exit 1
fi

rm -rf dist build
mkdir -p dist build

awk -v v="## [$version]" 'index($0, "## ") == 1 { on = (index($0, v) == 1); next } on' \
  "$skill/CHANGELOG.md" > dist/notes.md
grep -q '[^[:space:]]' dist/notes.md || { echo "No entry for $version in CHANGELOG.md"; exit 1; }

for language in $languages; do
  mkdir "build/$language"
  cp -r "$skill" "build/$language/"
  cp LICENSE NOTICE "build/$language/$skill/"
  for other in $languages; do
    [ "$other" = "$language" ] || find "build/$language/$skill"/profiles-* -name "*-$other.md" -delete
  done
  (cd "build/$language" && zip -qr "../../dist/$skill-$language.skill" "$skill")
done

echo "$version" > dist/version.txt
echo "Built version $version"
