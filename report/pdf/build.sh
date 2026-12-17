#!/usr/bin/env bash
# Build report/report.pdf from report/report.md: pandoc writes a standalone
# HTML page (figures embedded), and Chromium (Playwright) prints it.
# Needs pandoc >= 3 and Node with Playwright. Run from anywhere:
#   bash report/pdf/build.sh
# REF sets the GitHub ref that the report's relative links point to
# (default: the version in CITATION.cff, as a tag, e.g. v0.1.0).
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../.." && pwd)
version=$(sed -n 's/^version: *"\{0,1\}\([^"]*\)"\{0,1\}$/\1/p' "$root/CITATION.cff")
repo=$(sed -n 's|^repository-code: *"\{0,1\}https://github.com/\([^"]*\)"\{0,1\}$|\1|p' "$root/CITATION.cff")
ref=${REF:-v$version}
# first author of the release, "given family"
author=$(awk '/^authors:/{f=1;next} f&&/family-names:/{gsub(/.*family-names: *"?|"/,"");fam=$0;next} f&&/given-names:/{gsub(/.*given-names: *"?|"/,"");print $0" "fam;exit}' "$root/CITATION.cff")
title=$(sed -n '1s/^# //p' "$root/report/report.md")
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT

cd "$root/report"
REPO_BLOB="https://github.com/$repo/blob/$ref/" pandoc report.md \
  -f gfm+implicit_figures+tex_math_dollars -t html5 --mathml --standalone --embed-resources --section-divs \
  --lua-filter "$here/filter.lua" --css "$here/style.css" \
  -M lang=en -M pagetitle="$title" -o "$tmp/report.html"
# texmath marks every bracket and accent stretchy; Chromium then spaces them as large fences
perl -pi -e 's/<mo stretchy="true" form="(prefix|postfix)">/<mo stretchy="false" form="$1" lspace="0" rspace="0">/g; s/<mo accent="true">/<mo accent="true" stretchy="false">/g' "$tmp/report.html"
node "$here/print.js" "$tmp/report.html" "$root/report/report.pdf" \
  "Wang · version $version" "$author"
echo "Wrote report/report.pdf (links to $repo at $ref)"
