# B4 — Linux Kernel 0.01 / 0.11

> Status: ⬚ todo

**Goal:** patch tarball for modern GCC, boot in QEMU with a minix root
image, annotate `boot/`, `init/main.c`, `kernel/sched.c`, `fs/inode.c`.

## Deliverables

- `code/build/` — patched source tree + Dockerfile (or `Makefile`) that
  produces `bzImage` from a clean checkout on Mac mini 4.
- `SUMMARY.md` traces the boot path: BIOS → `0x7C00` → setup → head →
  `main()` → `init_task` → `/bin/sh`.
- Annotated reading notes (line-level pointers into the source).

## Reproducibility check

```
$ make -C code/build clean all    # produces bzImage
$ qemu-system-i386 -kernel bzImage -hda root.img -append "root=/dev/hda"
```

## Notes

- ...

## Gotchas

- ...
