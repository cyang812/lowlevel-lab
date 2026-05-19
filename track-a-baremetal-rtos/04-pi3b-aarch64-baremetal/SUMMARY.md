# A4 — Pi 3B AArch64 Bare-metal

> Status: 🏗 **wip** — environment ready, all upstream lessons build, lesson 03 (UART "Hello World") verified in QEMU.

**Goal:** learn AArch64 bare-metal on a Raspberry Pi 3B by working through
[`bztsrc/raspi3-tutorial`](https://github.com/bztsrc/raspi3-tutorial)
(MIT-licensed, 14 official + a few extra lessons) in QEMU first, then on
real hardware. For each lesson: build, run, read the source, write a short
`notes/NN-*.md` with what was new and any gotchas.

## Layout

```
04-pi3b-aarch64-baremetal/
├── SUMMARY.md         # this file
├── tutorial/          # submodule: bztsrc/raspi3-tutorial @ pinned commit
├── tools/             # helper scripts (build-lesson.sh, run-qemu.sh, ld wrapper)
└── notes/             # per-lesson annotation notes
```

## Environment

| Component        | Version / location                                    |
|------------------|-------------------------------------------------------|
| Build host       | WSL2, Ubuntu 24.04 LTS, on a Windows 11 box           |
| Cross compiler   | `gcc-aarch64-linux-gnu` 13.3.0 (Ubuntu)               |
| Linker / binutils| binutils 2.42                                         |
| Emulator         | `qemu-system-aarch64` 8.2.2                           |
| Shim             | `~/.local/bin/aarch64-elf-{gcc,ld,objcopy,…}` → linux-gnu equivalents |

Two upstream-Makefile compatibility quirks needed shimming once:

1. The tutorial Makefiles call `aarch64-elf-*`, but Debian ships
   `aarch64-linux-gnu-*`. Symlinks under `~/.local/bin/` paper over this.
2. Modern GNU ld (binutils ≥ 2.40) rejects `-nostartfiles` / `-nostdlib`
   as ambiguous — those are GCC frontend flags. A wrapper script
   (`tools/aarch64-elf-ld`) strips them before calling the real ld.

Reproducing the setup on a fresh WSL Ubuntu:

```bash
sudo apt-get install -y gcc-aarch64-linux-gnu qemu-system-arm make git xxd dosfstools
mkdir -p ~/.local/bin
for t in gcc ld objcopy as objdump nm readelf strip; do
  ln -sf /usr/bin/aarch64-linux-gnu-$t ~/.local/bin/aarch64-elf-$t
done
# Replace the ld symlink with the wrapper that strips GCC-only flags:
cp tools/aarch64-elf-ld ~/.local/bin/aarch64-elf-ld
chmod +x ~/.local/bin/aarch64-elf-ld
```

> Windows note: `git clone` on Windows stores upstream symlinks as 12-byte
> text files (the link target). `tools/build-lesson.sh` recreates real
> symlinks at build time, so no manual fix needed.

## Build matrix

`tools/build-lesson.sh --all` after one-time setup:

| # | Lesson             | kernel8.img | Notes                                |
|---|--------------------|-------------|--------------------------------------|
| 01 | bareminimum       | 8 B         | ✅ **studied + annotated** ([notes](notes/01-bareminimum.md)) |
| 02 | multicorec        | 84 B        | C entry; park cores 1–3              |
| 03 | uart1             | 502 B       | mini-UART hello ✅ verified in QEMU  |
| 04 | mailboxes         | 912 B       | GPU mailbox property interface       |
| 05 | uart0             | 976 B       | PL011, set clock via mailbox         |
| 06 | random            | 992 B       | HW RNG via mailbox                   |
| 07 | delays            | 1.3 KB      | sys timer, ARM generic timer         |
| 08 | power             | 1.5 KB      | power off / reset                    |
| 09 | framebuffer       | 26 KB       | framebuffer via mailbox              |
| 0A | pcscreenfont      | 13 KB       | text on framebuffer                  |
| 0B | readsector        | 5.6 KB      | EMMC SD reads                        |
| 0C | directory         | 6.9 KB      | FAT32 walk                           |
| 0D | readfile          | 7.2 KB      | FAT32 file read                      |
| 0E | initrd            | —           | ❌ needs an external `ramdisk` file  |
| 0F | executionlevel    | 960 B       | inspect CurrentEL                    |
| 10 | virtualmemory     | 4.2 KB      | MMU + page tables                    |
| 11 | exceptions        | 8.2 KB      | exception vectors, sync/irq handlers |
| 12 | printf            | 4.7 KB      | tiny printf over UART                |
| 13 | debugger          | 81 KB       | self-hosted UART mini-debugger       |
| 14 | raspbootin64      | 888 B       | serial bootloader                    |
| 15 | writesector       | 6.4 KB      | EMMC SD writes                       |

## QEMU smoke test — lesson 03

```
$ tools/run-qemu.sh 03_uart1 --aux
[qemu] qemu-system-aarch64 -M raspi3b -kernel .../03_uart1/kernel8.img \
       -display none -no-reboot -serial null -serial stdio
Hello World!
```

(QEMU's `raspi3b` exposes UART0/PL011 as the first `-serial` and
UART1/mini-UART as the second. Lesson 03 uses the mini-UART, so we route
the second serial to stdio with `-serial null -serial stdio`.)

## Roadmap

- [x] Pick a tutorial, drop a submodule pin, get the toolchain up.
- [x] Build all upstream lessons; verify lesson 03 "Hello World" in QEMU.
- [x] **Lesson 01** — bareminimum: boot path, armstub split, AArch64
      vs AArch32 bit-mode contract, linker-script anchoring, PC-relative
      branches. ([notes](notes/01-bareminimum.md))
- [ ] **Lesson 02** — multicorec: `MPIDR_EL1`, stack setup before `bl main`.
- [ ] **Lesson 03** — UART1 "Hello World" in QEMU + on real hardware.
- [ ] **Hardware bring-up** — flash lesson 03 to SD, USB-TTL on GPIO 14/15.
- [ ] **Lesson 04** — mailbox; light the ACT LED via GPU firmware.
- [ ] **Lesson 0F** — drop EL2 → EL1, dump `CurrentEL`.
- [ ] **Lesson 10** — MMU identity map.
- [ ] Stretch: lesson 11 (exceptions) + a tiny AArch64 asm scheduler.

## Gotchas / lessons learned

- **Windows git + symlinks.** Both `Makefile` → `Makefile.gcc` symlinks and
  any upstream symlink show up as 12-byte text files inside WSL.
  `tools/build-lesson.sh` fixes this each build.
- **`ld -nostartfiles` is rejected** by modern binutils. Wrapper strips
  it; the option was only ever meaningful to the GCC driver.
- **PowerShell + bash quoting** is hostile. Helper scripts under
  `tools/` mean we never have to re-derive the right escaping.
- **WSL Windows-PATH bleed.** The merged `$PATH` contains entries like
  `C:\Program Files (x86)\…`. Bash login shells choke when re-evaluating
  `PATH=$PATH:…` because `(x86)` looks like a subshell. Workarounds:
  use heredoc-on-stdin (`@'…'@ | wsl bash -l`) or avoid `bash -l` for
  one-off commands.

