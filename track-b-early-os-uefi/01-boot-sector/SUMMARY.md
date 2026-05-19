# B1 — 512-byte Boot Sector (Real → Protected Mode)

> Status: ⬚ todo

**Goal:** custom MBR in NASM: print "Hello" in real mode, read sector 2,
switch to protected mode (GDT, A20, far jump), print a line from pmode via
VGA memory at `0xB8000`.

## Deliverables

- `code/` produces a bootable disk image; runs in QEMU and on the Dell
  thin client (bonus: `dd` to USB).
- `SUMMARY.md` walks through: GDT layout, the A20 gate dance, the far
  jump that flushes the prefetch queue.

## Reproducibility check

```
$ make -C code clean all       # produces boot.img
$ qemu-system-i386 -drive format=raw,file=code/boot.img
# bonus:
$ sudo dd if=code/boot.img of=/dev/<USB-STICK> bs=1M  # ⚠️ careful
```

## Notes

- ...

## Gotchas

- ...
