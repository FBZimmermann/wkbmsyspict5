#!/bin/bash
# Copy the rendered WKBMSYSPICT5 data-meeting decks and the documents they link to from
# the tusk and ling project folders into tusk/ and ling/ of this repository.
#
#   scripts/sync_from_projects.sh [projects-root]
#
# projects-root holds Tusk/tusk-ers-index and Ling/ling-ers-index; set it as an argument
# or in WKB_PROJECTS. Nothing is rendered here: render the documents and decks in their
# projects first. The folder layout mirrors the projects, so the decks' relative links
# (../5_cpue_sdm_indices.html, ../docs/...) resolve unchanged on GitHub Pages.
set -euo pipefail
root="${1:-${WKB_PROJECTS:-}}"
[ -n "$root" ] || { echo "usage: $0 <projects-root>  (or set WKB_PROJECTS)" >&2; exit 1; }
repo="$(cd "$(dirname "$0")/.." && pwd)"
docs="0_summary 1_landings_data 2_logbook_data 3_targeting_behaviour 4_cpue_indices 5_cpue_sdm_indices 6_tinyVAST_index 7_gillnet_index 8_reference_fleet_index"

copy() { # copy <src> <dest>, creating folders; fail loudly on a missing source
  [ -f "$1" ] || { echo "missing: $1" >&2; exit 1; }
  mkdir -p "$(dirname "$2")"; cp "$1" "$2"; echo "  $2"
}

for sp in tusk ling; do
  Sp="$(tr '[:lower:]' '[:upper:]' <<< "${sp:0:1}")${sp:1}"
  src="$root/$Sp/$sp-ers-index"; dst="$repo/$sp"
  echo "$sp <- $src"
  for d in $docs; do copy "$src/$d.html" "$dst/$d.html"; done
  deck="$(ls "$src/presentation/$sp"-cpue-wkbmsyspict5-data-meeting-*.html | sort | tail -n 1)"
  copy "$deck" "$dst/presentation/$(basename "$deck")"
done

# The PC assessment report lives in the tusk project and covers both species
copy "$root/Tusk/tusk-ers-index/docs/pc_assessment_2026-12/pc_assessment_2026-12.html" \
     "$repo/tusk/docs/pc_assessment_2026-12/pc_assessment_2026-12.html"
# The ling deck reaches it across the project folders; point it at the tusk copy here
ling_deck="$(ls "$repo"/ling/presentation/*.html)"
sed -i 's#\.\./\.\./\.\./Tusk/tusk-ers-index/docs/pc_assessment_2026-12/#../../tusk/docs/pc_assessment_2026-12/#g' "$ling_deck"

du -sh "$repo/tusk" "$repo/ling"
