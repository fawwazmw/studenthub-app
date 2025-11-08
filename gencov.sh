#!/usr/bin/env bash
set -euo pipefail

flutter test --coverage
if command -v genhtml >/dev/null 2>&1; then
  genhtml coverage/lcov.info --output=coverage/html
  echo "Coverage HTML di coverage/html/index.html"
else
  echo "genhtml tidak ditemukan. Install lcov untuk HTML report."
fi

