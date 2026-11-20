#!/usr/bin/env bash
set -euo pipefail

# Copy this toolkit's skills into a destination directory.
# Usage: scripts/install-skills.sh DESTINATION
if [[ $# -ne 1 ]]; then
  echo "Usage: $0 DESTINATION" >&2
  exit 2
fi
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
destination="$1"
mkdir -p "$destination"
cp -R "$root/skills/." "$destination/"
echo "Skills installed to: $destination"
