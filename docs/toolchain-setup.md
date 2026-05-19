# Toolchain Setup

How to recreate the build environment for `lowlevel-lab` from scratch on
**Mac mini 4 (Apple Silicon)** as the primary build host.

Linux-only steps run inside a VM / container — see "Linux build VM" below.

> Status: ⬚ to be filled in as each toolchain is installed during Phase 0.
> The intent here is "future-me reproducibility", not a polished how-to.

## ARM Cortex-M (Track A: STM32F4, STM32MP153 M4 core)

- **Compiler:** `arm-none-eabi-gcc` (Arm GNU Toolchain)
  - macOS: `brew install --cask gcc-arm-embedded` _(verify availability)_,
    or download tarball from
    <https://developer.arm.com/downloads/-/arm-gnu-toolchain-downloads>
  - Verify: `arm-none-eabi-gcc --version`
- **Debugger client:** `arm-none-eabi-gdb` (bundled with toolchain above)
- **Programmer / on-chip debugger:** `openocd`
  - macOS: `brew install open-ocd`
  - Verify: `openocd --version`
- **ST-Link tools (optional, often easier than OpenOCD):**
  `brew install stlink`
- **Serial console:** `minicom`, `screen`, or `tio`
  (`brew install tio` recommended).

## ARM Cortex-A AArch64 (Track A: Pi 3B bare-metal)

- **Compiler:** `aarch64-elf-gcc` or `aarch64-none-elf-gcc`
  - macOS: build from source, or use the Arm tarball.
- **Serial console:** USB-TTL adapter (CP2102 / FT232) → Pi 3B GPIO 14/15.

## x86 (Track B: bootloaders, MS-DOS, kernels, UEFI)

- **Assembler:** `nasm`
  - macOS: `brew install nasm`
- **Cross compiler (for kernel builds):**
  - Easiest on macOS: `brew install x86_64-elf-gcc x86_64-elf-binutils`
  - For Linux kernel builds, prefer running the native `gcc` inside the
    Linux build VM.
- **Emulators:**
  - QEMU: `brew install qemu`
  - SIMH (Altair BASIC time machine): `brew install simh`
- **UEFI:** EDK2 — clone <https://github.com/tianocore/edk2>; build inside
  Linux build VM (macOS support is best-effort).
- **OVMF firmware** for QEMU: ships with QEMU on Homebrew under
  `$(brew --prefix qemu)/share/qemu/edk2-x86_64-code.fd` _(verify path)_.

## Linux build VM

Some tasks (EDK2, Linux 1.0 build, MS-DOS 2.0 build with era tooling)
are easier on a real Linux box. Plan:

- Container/VM runtime on Mac mini 4: **TBD — pick one** of
  - UTM (full QEMU VM, simplest UI)
  - Lima / OrbStack (lightweight Linux VM for dev)
  - Docker Desktop / Colima (containers only — fine for EDK2 / kernel build)
- Guest OS: Debian 12 stable (matches `wse5070-homeserver` for muscle memory).
- Mount `lowlevel-lab/` from the host into the guest so edits stay in git.

## Verification matrix

Each phase's `SUMMARY.md` opens with a "Reproducibility check" block:

```
$ <toolchain-version-command>
... expected output ...
$ make -C code clean all
... succeeds in N seconds ...
```

That block plus this file is what "reproducible" means for this project.
