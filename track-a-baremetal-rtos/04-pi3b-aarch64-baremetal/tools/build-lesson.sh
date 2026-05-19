#!/bin/bash
# build-lesson.sh -- build one or more bzt raspi3-tutorial lessons.
#
# Usage:
#   tools/build-lesson.sh 01_bareminimum
#   tools/build-lesson.sh 01_bareminimum 03_uart1 04_mailboxes
#   tools/build-lesson.sh --all
#
# Run from anywhere; resolves paths relative to this script.

set -uo pipefail

export PATH="$HOME/.local/bin:$PATH"

SELF_DIR="$(cd "$(dirname "$0")" && pwd)"
TUT="$SELF_DIR/../tutorial"

if [ ! -d "$TUT" ]; then
  echo "error: tutorial submodule not found at $TUT" >&2
  echo "hint: from repo root, run: git submodule update --init --recursive" >&2
  exit 1
fi

lessons=()
if [ "${1:-}" = "--all" ]; then
  while IFS= read -r d; do
    lessons+=("$(basename "$d")")
  done < <(find "$TUT" -maxdepth 1 -mindepth 1 -type d -regex '.*/[0-9A-F][0-9A-F]_.*' | sort)
else
  lessons=("$@")
fi

[ "${#lessons[@]}" -gt 0 ] || { echo "no lessons selected" >&2; exit 1; }

for d in "${lessons[@]}"; do
  if [ ! -d "$TUT/$d" ]; then
    echo "skip: $d (not a tutorial directory)" >&2
    continue
  fi
  if [ ! -f "$TUT/$d/Makefile.gcc" ]; then
    echo "skip: $d (no Makefile.gcc — doc-only lesson)" >&2
    continue
  fi
  echo "=== building $d ==="
  cd "$TUT/$d"
  # Some lessons ship `Makefile` as a symlink to `Makefile.gcc`. Git on
  # Windows materializes those symlinks as 12-byte text files containing the
  # target path ("Makefile.gcc"), which `make` then chokes on. Force a real
  # symlink before each build.
  rm -f Makefile
  ln -sf Makefile.gcc Makefile
  make clean >/dev/null 2>&1 || true
  if make; then
    if [ -f kernel8.img ]; then
      size=$(stat -c %s kernel8.img)
      echo "  -> $d/kernel8.img ($size bytes)"
    fi
  else
    echo "  !! $d: build FAILED" >&2
  fi
  echo
done
