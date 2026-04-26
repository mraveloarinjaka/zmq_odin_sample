#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

odin test "${SCRIPT_DIR}/tests" -collection:libs="${SCRIPT_DIR}/../"
