# Hardware Inventory

Devices on hand for this project, their role, and any wiring / debugger notes.

## Microcontrollers & SBCs

### STM32F4 MCU
- **Arch:** ARM Cortex-M4F (ARMv7-M), FPU
- **Role:** Track A primary target — bare-metal, FreeRTOS, Zephyr
- **Debugger:** ST-Link v2 (built-in if Discovery / Nucleo board)
- **Toolchain:** `arm-none-eabi-gcc`, OpenOCD, `arm-none-eabi-gdb`
- **Wiring notes:** _TBD — fill in pinout once exact dev-board is confirmed_

### STM32MP153 MPU
- **Arch:** Cortex-A7 (Linux-capable) + Cortex-M4 (FreeRTOS / bare-metal)
- **Role:** Track A capstone — Linux on A7 + RPMsg / OpenAMP to M4
- **Distro:** OpenSTLinux (Yocto-based)
- **Debugger:** ST-Link for M4; SSH / serial for A7
- **Wiring notes:** _TBD_

### Raspberry Pi 3B
- **Arch:** Cortex-A53 (ARMv8-A, 64-bit)
- **Role:** Track A — AArch64 bare-metal "hello UART"; stretch: tiny scheduler
- **Boot:** SD card; UART via GPIO 14/15 → USB-TTL adapter
- **Toolchain:** `aarch64-elf-gcc` or `aarch64-none-elf-gcc`

## x86 boxes

### Dell thin client (separate from WSE5070)
- **Arch:** x86_64
- **Role:** Track B — boot MS-DOS / FreeDOS / early Linux on real metal
- **⚠️ Important:** Must be a different unit than the WSE5070 home server.
  Do not disturb the running 7×24 home server.

### ThinkPad T480
- **Arch:** x86_64, modern UEFI (probably Phoenix / Lenovo)
- **Role:** Track B — boot UEFI apps from a FAT32 USB stick
- **Boot stick:** any spare USB, formatted FAT32, `\EFI\BOOT\BOOTX64.EFI`

### MacBook Pro 2014
- **Arch:** x86_64, Apple EFI (older)
- **Role:** Stretch / Capstone C2 — boot a UEFI shell via rEFInd from USB
- **Caveats:** Apple firmware has quirks; document them.

## Build / dev hosts

### Mac mini 4 (M4)
- **Arch:** Apple Silicon ARM64
- **Role:** Primary build host & daily driver. Not a target.
- **Notes:** x86 kernel builds run inside a Linux VM / Docker
  (UTM, Lima, OrbStack, or similar — TBD).

### QEMU
- **Versions targeted:** `qemu-system-i386`, `qemu-system-x86_64`,
  `qemu-system-arm`, `qemu-system-aarch64`
- **Role:** Fallback for every Track B phase; primary for B0–B5; required
  for OVMF (UEFI) experiments before touching real hardware.

## Photos & pinouts

Drop photos under `docs/img/hw/`. Update this file with one-line captions.
