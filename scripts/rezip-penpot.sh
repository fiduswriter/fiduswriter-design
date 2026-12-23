#!/usr/bin/env bash
# Package an unpacked Penpot directory into a .penpot archive for importing into Penpot.
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: scripts/rezip-penpot.sh [source-dir] [output-file]

Package an unpacked Penpot directory (as created by unzip-penpot.sh) into a
.penpot archive that can be imported into Penpot.

Arguments:
  source-dir    Directory containing manifest.json, files/ and objects/
                (default: penpot/1.0)
  output-file   Path for the resulting .penpot archive (default: <version>.penpot,
                e.g. 1.0.penpot for penpot/1.0)

Examples:
  scripts/rezip-penpot.sh
  scripts/rezip-penpot.sh penpot/1.1 1.1.penpot
EOF
}

if [[ ${1:-} == "-h" || ${1:-} == "--help" ]]; then
  usage
  exit 0
fi

if ! command -v zip >/dev/null 2>&1; then
  echo "Error: zip is required but was not found in PATH." >&2
  exit 1
fi

source_dir=${1:-penpot/1.0}
if [[ ! -f "$source_dir/manifest.json" ]]; then
  echo "Error: $source_dir/manifest.json not found." >&2
  echo "Expected an unpacked Penpot directory as produced by scripts/unzip-penpot.sh." >&2
  exit 1
fi

source_name=$(basename "$source_dir")
output_file=${2:-$source_name.penpot}
output_parent=$(dirname "$output_file")
mkdir -p "$output_parent"
output_file=$(cd "$output_parent" && pwd)/$(basename "$output_file")

tmp_dir=$(mktemp -d "${TMPDIR:-/tmp}/penpot-archive-XXXXXX")
trap 'rm -rf "$tmp_dir"' EXIT
tmp_file="$tmp_dir/archive.zip"

# Zip from inside the directory so manifest.json sits at the archive root.
# -X omits extra file attributes and -D omits directory entries, matching
# the layout Penpot exports.
(
  cd "$source_dir"
  zip -q -r -X -D "$tmp_file" . -x '.*' -x '*/.*'
)

mv "$tmp_file" "$output_file"
trap - EXIT

echo "Created $output_file"
