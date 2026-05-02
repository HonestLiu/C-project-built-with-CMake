#!/usr/bin/env bash
set -euo pipefail

BUILD_DIR="${PWD}/build"
APP="${BUILD_DIR}/myapp"

if [[ "$(uname)" != "Darwin" ]]; then
  echo "leaks is macOS-only."
  exit 2
fi

if ! command -v leaks &> /dev/null; then
  echo "leaks tool not found. Install Xcode command line tools or use Instruments."
  exit 2
fi

if [ ! -x "${APP}" ]; then
  echo "Executable ${APP} not found; building first..."
  cmake --build build --config Debug
fi

leaks --atExit -- "${APP}"
