# Reading & Reference List

Books, papers, source repos, and blog posts used across this project.

> Status: ⬚ seed list — add more as we go. One-liner per entry.

## Foundations

- **"Computer Systems: A Programmer's Perspective" (Bryant & O'Hallaron)** —
  the long-form reference for everything memory / linker / cache shaped.
- **"The Elements of Computing Systems" (Nisan & Schocken, "nand2tetris")** —
  great mental model for "from gates to Tetris".

## Track A — Bare-metal & RTOS

- **Joseph Yiu, "The Definitive Guide to ARM Cortex-M3 and Cortex-M4
  Processors"** — bible for STM32F4 work.
- **ST RM0090** — STM32F4 reference manual.
- **ARM Cortex-M4 Generic User Guide** — short companion to RM0090.
- **FreeRTOS source tree** — <https://github.com/FreeRTOS/FreeRTOS-Kernel>.
- **"Mastering the FreeRTOS Real Time Kernel" (Richard Barry, free PDF)**.
- **Zephyr docs** — <https://docs.zephyrproject.org/latest/>.
- **OpenAMP / RPMsg** — <https://www.openampproject.org/>.
- **ARM ARMv8-A Architecture Reference Manual (DDI 0487)** — for Pi 3B.
- **Raspberry Pi bare-metal tutorials** —
  - <https://github.com/bztsrc/raspi3-tutorial>
  - <https://s-matyukevich.github.io/raspberry-pi-os/>

## Track B — Early OS & firmware

- **MS-DOS 2.0 source (MIT licensed)** —
  <https://github.com/microsoft/MS-DOS>.
- **FreeDOS** — <https://www.freedos.org/>.
- **Tiny BASIC source (Dr. Dobb's 1976)** — public domain;
  multiple modernised forks on GitHub.
- **Altair BASIC under SIMH** — <https://github.com/simh/simh>.
- **Linux 0.01 / 0.11 sources** — <https://www.kernel.org/pub/linux/kernel/Historic/>;
  for 0.11, the OldLinux project: <http://oldlinux.org/>.
- **"A Heavily Commented Linux Kernel Source Code (0.11)" — Zhao Jiong**.
- **Intel SDM Volume 3 (System Programming Guide)** — pmode, paging,
  interrupts. Free PDF from Intel.
- **OSDev wiki** — <https://wiki.osdev.org/>.
- **EDK2 documentation** — <https://tianocore-docs.github.io/>.
- **"Beyond BIOS" (Zimmer et al.)** — UEFI / PI architecture book.
- **gnu-efi** — lighter alternative to EDK2 for small UEFI apps.

## Tools / debuggers

- **GDB pocket reference** (any) — for QEMU remote debugging muscle memory.
- **OpenOCD User's Guide** —
  <https://openocd.org/doc/html/index.html>.

## Add-as-we-go

(Drop links here when a phase pulls in something useful, then promote
to a section above when the phase is done.)
