#!/usr/bin/env bash
set -euo pipefail

BUILD_DIR="${PWD}/build"
APP="${BUILD_DIR}/myapp"

if ! command -v valgrind &> /dev/null; then
  echo "valgrind not found. Install valgrind or run from Linux where supported."
  exit 2
fi

if [ ! -x "${APP}" ]; then
  echo "Executable ${APP} not found; building first..."
  cmake --build build --config Debug
fi

valgrind --leak-check=full --show-leak-kinds=all "${APP}"
