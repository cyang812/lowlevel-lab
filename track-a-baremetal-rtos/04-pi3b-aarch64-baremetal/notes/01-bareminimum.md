# Lesson 01 — bareminimum

> Upstream: `../tutorial/01_bareminimum/`
> Done: 2026-05-19

The smallest possible AArch64 kernel for the Pi 3B. Two instructions,
8 bytes total. Boots, parks the core in `wfe`, never returns. The point
isn't what runs — it's everything *around* the two instructions.

## The 8 bytes

```asm
.section ".text.boot"
.global _start
_start:
1:  wfe
    b   1b
```

After `objcopy -O binary`:

```
$ xxd kernel8.img
00000000: 5f20 03d5 ffff ff17                      _.......
```

That's literally the whole kernel. No ELF header, no magic number, no
checksum. The GPU memcpy's these 8 bytes to physical `0x80000` and jumps.

## What I learned

### 1. Pi 3B boot path (GPU-first, not CPU-first)

Power-on → **GPU runs first** (the VideoCore IV is the boss):

1. GPU ROM loads `bootcode.bin` from SD → brings up SDRAM
2. Loads `start.elf` → parses `config.txt`, sets clocks
3. Picks the kernel filename by suffix (`kernel8.img` = AArch64) and
   memcopies it to `0x80000`
4. Writes a small **armstub** at `0x0`
5. Releases ARM cores from reset; **they execute the armstub first, not
   our kernel directly**

### 2. The armstub split (cores aren't equal)

QEMU's `-d in_asm` trace proved this. Two different code paths:

- **Core 0** enters armstub at `0x0` → zero a few registers → `br x4` to
  `0x80000` (our kernel). So core 0 reaches `_start`.
- **Cores 1, 2, 3** enter a different armstub at `0x300` →
  `mrs x6, MPIDR_EL1` → wfe → check release-address table at
  `[0xd8 + core*8]` → if zero, loop.

So **only core 0 runs my code**. Cores 1/2/3 are parked by the firmware
in a spin-loop waiting for a release address. To wake them, my kernel
would write the target address into their release slot and `sev`.

Earlier I thought all 4 cores entered `_start`. That's how the *raw
silicon* would behave, but the firmware (and QEMU's emulation of it)
gates them. Lesson 02's `MPIDR_EL1` check is belt-and-suspenders, not
strictly required given this stub. But on a different SoC or with
different firmware, you'd want the check.

### 3. `kernel8.img` is just raw bytes — no header

8 bytes in, 8 bytes loaded to RAM, 8 bytes executed. What I see in `xxd`
is exactly what runs. That's bare-metal in one image: zero ceremony
between file and CPU.

### 4. AArch64 instructions are 32 bits, on a 64-bit CPU

Three layers:

- Every instruction encodes to **exactly 32 bits** (fixed length). Same
  for `wfe`, `mov`, `ldr` — always 4 bytes.
- The CPU runs in **64-bit mode** (AArch64): registers are 64 bits, the
  address space is 64 bits, pointers are 64 bits.
- Per-operation: `xN` = 64-bit view of register N, `wN` = 32-bit view of
  the low half of the same register (writing wN zeroes the upper half).

So "AArch64" = 32-bit instruction encoding of a 64-bit-data ISA.

### 5. Bit-mode is chosen by toolchain + filename — *not in source*

| Decision | Made by | For lesson 01 |
|---|---|---|
| Encoding of `wfe` bytes | `aarch64-elf-as` assembler | `5f 20 03 d5` |
| What mode the CPU boots in | GPU firmware via SD-card filename | `kernel8.img` → AArch64 |

Both must agree, or the CPU executes the wrong-mode bytes and silently
crashes. Sloppy contract. `arm_64bit=1` in `config.txt` is a saner
alternative (used on Pi 4+ and recommended belt-and-suspenders here).

Real systems (UEFI, Linux ARM64 Image header, U-Boot FIT) have a
self-describing header that bootloaders validate. The Pi's
filename-suffix scheme is a historical hack for SD-card simplicity.

### 6. `.text.boot` + linker script anchor `_start` at load address

The Pi firmware jumps to `0x80000` **blindly** — no ELF entry-point
symbol lookup. So `_start` *must* be the very first byte at `0x80000`.

If everything went into plain `.text`, the linker could reorder object
files and put some other function first. The custom `.text.boot` section
plus this line in `link.ld`:

```ld
.text : { *(.text.boot) }
```

guarantees `.text.boot` (which only contains `_start`) sits at the
beginning of `.text`, which itself is at `0x80000` (set by `. = 0x80000`).

### 7. AArch64 branches are PC-relative

`b 1b` encoded as `0x17ffffff`:

- 26-bit signed immediate (= `-1`)
- Scaled by 4 (instructions are 4-byte aligned)
- Target = PC + immediate*4 = PC - 4 → back to itself

Meaning: this 8-byte image is **position-independent**. Drop the same
bytes at any 4-byte-aligned address and the loop still works locally.

## How I ran it

Built in WSL Ubuntu with `aarch64-linux-gnu-gcc`:

```bash
cd /mnt/d/github/Tinkering/lowlevel-lab/track-a-baremetal-rtos/04-pi3b-aarch64-baremetal
tools/build-lesson.sh 01_bareminimum
# verified _start at 0x80000:
aarch64-elf-objdump -d tutorial/01_bareminimum/kernel8.elf
```

Ran in QEMU with instruction tracing (nothing visible, used `-d in_asm`
to see the boot path):

```bash
timeout 2 qemu-system-aarch64 \
    -M raspi3b \
    -kernel tutorial/01_bareminimum/kernel8.img \
    -display none -no-reboot -serial stdio \
    -d in_asm
```

## Followups to chase later

- [ ] Run on real Pi 3B (no output expected; just confirms the boot
      path works on real silicon — useful as a sanity check before
      lesson 03 needs the UART).
- [ ] Read `armstub8.S` from `raspberrypi/tools` and confirm what I
      decoded from QEMU's trace matches the source.
- [ ] Compare with the Linux ARM64 `Image` header to see what a
      self-describing kernel looks like.

## Status

- [x] Build clean
- [x] Verified boot in QEMU (via `-d in_asm` trace)
- [ ] Verified on real Pi 3B
