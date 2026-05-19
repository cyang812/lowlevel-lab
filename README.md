# lowlevel-lab

**CS-from-scratch tinkering: bare-metal, RTOS, early OSes, and firmware — on real hardware and QEMU.**

A long-running weekend project to (re)learn computer science from the bottom up by
actually booting and poking the systems that defined the field: early BASIC,
MS-DOS, early Linux kernels (0.01 / 1.0), bare-metal MCUs, FreeRTOS, Zephyr,
and UEFI.

Hardware-first whenever feasible; QEMU as fallback and for initial bring-up.

## Tracks

The project is organized as **two parallel tracks** that can be picked up
independently — switch between them by mood, not by order.

### 🛠️ Track A — Bare-metal & RTOS (`track-a-baremetal-rtos/`)

Microcontroller-flavored. Hardware-first on STM32F4 / STM32MP153 / Pi 3B.

| #  | Phase                                       | HW                  | Status |
|----|---------------------------------------------|---------------------|--------|
| A0 | Toolchain & Cortex-M assembly warm-up       | STM32F4 + ST-Link   | ⬚ todo |
| A1 | STM32F4 bare-metal, no HAL                  | STM32F4             | ⬚ todo |
| A2 | FreeRTOS on STM32F4                         | STM32F4             | ⬚ todo |
| A3 | Zephyr on STM32F4                           | STM32F4             | ⬚ todo |
| A4 | Pi 3B AArch64 bare-metal                    | Raspberry Pi 3B     | ⬚ todo |
| A5 | STM32MP153 dual-core (Linux A7 + M4 RPMsg)  | STM32MP153          | ⬚ todo |

### 💾 Track B — Early OS & firmware (`track-b-early-os-uefi/`)

PC-flavored. QEMU first, then real metal (ThinkPad T480 for UEFI, separate Dell
thin client for x86 OS boots).

| #  | Phase                                       | Target              | Status |
|----|---------------------------------------------|---------------------|--------|
| B0 | x86 assembly warm-up                        | QEMU x86            | ⬚ todo |
| B1 | 512-byte boot sector (real → pmode)         | QEMU + Dell TC      | ⬚ todo |
| B2 | BASIC time machine (Altair + Tiny BASIC)    | SIMH + macOS        | ⬚ todo |
| B3 | MS-DOS / FreeDOS                            | QEMU                | ⬚ todo |
| B4 | Linux kernel 0.01 / 0.11                    | QEMU                | ⬚ todo |
| B5 | Linux kernel 1.0 + custom syscall           | QEMU                | ⬚ todo |
| B6 | UEFI applications                           | QEMU+OVMF, T480     | ⬚ todo |

### 🏔️ Capstones (stretch)

| #  | Phase                                                    | Status |
|----|----------------------------------------------------------|--------|
| C1 | UEFI app loads a tiny bare-metal kernel                  | ⬚ todo |
| C2 | MacBook Pro 2014 EFI tinkering                           | ⬚ todo |
| C3 | "Hello across every platform" — size + boot-time table   | ⬚ todo |

## Hardware Map

See [`docs/hardware-inventory.md`](docs/hardware-inventory.md) for full detail.

| Device            | Arch                          | Role in this project                              |
|-------------------|-------------------------------|---------------------------------------------------|
| STM32F4 MCU       | Cortex-M4 (ARMv7-M)           | Track A primary — bare-metal, FreeRTOS, Zephyr    |
| STM32MP153 MPU    | Cortex-A7 + Cortex-M4         | Track A capstone — Linux on A7 + RPMsg to M4      |
| Raspberry Pi 3B   | Cortex-A53 (ARMv8-A 64-bit)   | Track A — AArch64 bare-metal                      |
| Dell thin client  | x86_64 (separate from WSE5070)| Track B — boot MS-DOS / early Linux on real metal |
| ThinkPad T480     | x86_64, modern UEFI           | Track B — UEFI app on real hardware               |
| MacBook Pro 2014  | x86_64, Apple EFI             | Stretch — EFI experimentation                     |
| Mac mini 4 (M4)   | Apple Silicon ARM64           | Build host / daily driver (not a target)          |
| QEMU              | x86 / ARM / AArch64           | Fallback + initial bring-up for every Track B     |

> ⚠️ The thin client used here must be a **separate unit** from the WSE5070
> running the home server — don't disturb the running 7×24 service.

## Per-topic Layout

Every leaf phase folder follows the same shape:

```
<phase>/
├── code/         # Makefile + sources, runnable from clean checkout
├── SUMMARY.md    # what I did, what broke, key takeaways, screenshots
└── refs.md       # source / datasheets / blog posts used
```

A phase is **done** when:

1. `code/` builds and runs from a clean checkout.
2. `SUMMARY.md` is filled in with takeaways + at least one photo / asciinema.
3. The status table above is updated (`⬚ todo` → `🏗 wip` → `✅ done`).

## Conventions

- Source style: C99 / C11, 4-space indent, `snake_case`, comments only where
  they actually clarify something (mirrors the repo-wide style).
- Commit hygiene: no build artifacts in git (see `.gitignore`).
- Screenshots and boot photos live under `docs/img/<phase-id>/`.

## Reading & Reference List

Tracked in [`docs/reading-list.md`](docs/reading-list.md).
