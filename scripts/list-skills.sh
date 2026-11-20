#!/usr/bin/env bash
set -euo pipefail

# List top-level skill directories in this repository.
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
find "$root/skills" -mindepth 1 -maxdepth 1 -type d -print | sort
