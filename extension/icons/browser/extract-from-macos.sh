#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

extract_icon() {
  local app_path="$1"
  local output_name="$2"
  local source_icns="${app_path}/Contents/Resources/app.icns"
  local output_png="${SCRIPT_DIR}/${output_name}"

  if [[ ! -f "${source_icns}" ]]; then
    echo "Skip: ${source_icns} not found"
    return
  fi

  sips -s format png "${source_icns}" --out "${output_png}" >/dev/null
  sips -z 32 32 "${output_png}" --out "${output_png}" >/dev/null
  echo "Wrote: ${output_png}"
}

extract_icon "/Applications/Microsoft Edge.app" "edge.png"
extract_icon "/Applications/Comet.app" "comet.png"
extract_icon "/Applications/Helium.app" "helium.png"
