# B0 — x86 Assembly Warm-up

> Status: ⬚ todo

**Goal:** recover muscle memory for x86 assembly. NASM hello as a regular
Linux ELF, then a 16-bit real-mode hello booted directly by QEMU. GDB
remote debugging into QEMU single-stepping real mode.

## Deliverables

- `code/01-elf-hello/`        — NASM hello, runs as a regular Linux binary.
- `code/02-realmode-hello/`   — `hello.bin` booted by `qemu-system-i386 -fda`.
- `SUMMARY.md`: short segmentation refresher, real-mode addressing, A20.

## Reproducibility check

```
$ nasm -v
$ qemu-system-i386 --version
$ make -C code/02-realmode-hello clean all run
# gdb workflow:
#   qemu-system-i386 -fda hello.bin -s -S
#   target remote :1234 ; set arch i8086 ; si
```

## Notes

- ...

## Gotchas

- ...
