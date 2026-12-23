#!/usr/bin/env bash
# Unpack a .penpot archive into a directory that can be tracked with git.
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: scripts/unzip-penpot.sh [penpot-file] [output-dir]

Unpack a Penpot .penpot archive into a directory suitable for version control.

Arguments:
  penpot-file   Path to the .penpot archive (default: 1.0.penpot)
  output-dir    Directory to extract into (default: penpot/<archive-basename>)

Examples:
  scripts/unzip-penpot.sh 1.0.penpot
  scripts/unzip-penpot.sh ~/Downloads/1.1.penpot penpot/1.1
EOF
}

if [[ ${1:-} == "-h" || ${1:-} == "--help" ]]; then
  usage
  exit 0
fi

if ! command -v unzip >/dev/null 2>&1; then
  echo "Error: unzip is required but was not found in PATH." >&2
  exit 1
fi

penpot_file=${1:-1.0.penpot}
if [[ ! -f "$penpot_file" ]]; then
  echo "Error: Penpot archive not found: $penpot_file" >&2
  exit 1
fi

archive_name=$(basename "$penpot_file" .penpot)
output_dir=${2:-penpot/$archive_name}

if [[ -e "$output_dir" ]]; then
  echo "Error: output directory already exists: $output_dir" >&2
  echo "Remove it first if you want to extract the archive again." >&2
  exit 1
fi

mkdir -p "$(dirname "$output_dir")"
unzip -q "$penpot_file" -d "$output_dir"

if [[ ! -f "$output_dir/manifest.json" ]]; then
  echo "Warning: $output_dir/manifest.json is missing; this may not be a valid Penpot archive." >&2
fi

echo "Extracted $penpot_file to $output_dir"
