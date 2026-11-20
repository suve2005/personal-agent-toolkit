#!/usr/bin/env bash
set -euo pipefail

# Refresh an existing destination with this toolkit's current skills.
# Usage: scripts/update-skills.sh DESTINATION
if [[ $# -ne 1 ]]; then
  echo "Usage: $0 DESTINATION" >&2
  exit 2
fi
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
destination="$1"
if [[ ! -d "$destination" ]]; then
  echo "Destination does not exist: $destination" >&2
  exit 1
fi
cp -R "$root/skills/." "$destination/"
echo "Skills updated in: $destination"
