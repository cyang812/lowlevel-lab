#!/bin/bash
# run-qemu.sh -- run a built lesson's kernel8.img in qemu-system-aarch64.
#
# Usage:
#   tools/run-qemu.sh 03_uart1                # UART1 to stdio (Ctrl-A X to quit)
#   tools/run-qemu.sh 05_uart0                # UART0 (PL011) to stdio
#   tools/run-qemu.sh 03_uart1 --aux          # route UART1 (mini-UART) to stdio
#   tools/run-qemu.sh 03_uart1 --gdb          # pause + listen for gdb on :1234
#
# Notes:
# - QEMU's raspi3b emulates UART0 (PL011) on the GPIO header by default, so
#   lessons that use UART1 (mini-UART, AUX) need `--aux` to route the second
#   serial line to stdio. Lessons 03 and 04 use UART1.

set -euo pipefail

SELF_DIR="$(cd "$(dirname "$0")" && pwd)"
TUT="$SELF_DIR/../tutorial"

lesson="${1:-}"
[ -n "$lesson" ] || { echo "usage: $0 <lesson> [--aux] [--gdb]" >&2; exit 1; }
shift

aux=0
gdb=0
for a in "$@"; do
  case "$a" in
    --aux) aux=1 ;;
    --gdb) gdb=1 ;;
    *) echo "unknown flag: $a" >&2; exit 1 ;;
  esac
done

kernel="$TUT/$lesson/kernel8.img"
[ -f "$kernel" ] || { echo "missing $kernel; build first" >&2; exit 1; }

qemu_args=(-M raspi3b -kernel "$kernel" -display none -no-reboot)

if [ "$aux" = 1 ]; then
  # null on UART0, stdio on UART1
  qemu_args+=(-serial null -serial stdio)
else
  qemu_args+=(-serial stdio)
fi

if [ "$gdb" = 1 ]; then
  qemu_args+=(-s -S)
  echo "[paused — connect: aarch64-elf-gdb $TUT/$lesson/kernel8.elf -ex 'target remote :1234']"
fi

echo "[qemu] qemu-system-aarch64 ${qemu_args[*]}"
exec qemu-system-aarch64 "${qemu_args[@]}"
