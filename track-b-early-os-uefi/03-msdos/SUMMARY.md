# B3 — MS-DOS / FreeDOS

> Status: ⬚ todo

**Goal:** boot FreeDOS in QEMU (EDIT, DEBUG, QBASIC). Then build MS-DOS 2.0
from Microsoft's GitHub source with an era-appropriate assembler; boot the
result in QEMU. Write a `.COM` hello in NASM. Write a tiny TSR that hooks
INT 9 to count keystrokes.

## Deliverables

- `code/01-hello-com/`   — NASM `.COM` (`org 0x100`).
- `code/02-keycount-tsr/` — TSR hooking INT 9, prints count via INT 21h.
- `code/03-msdos-build/` — build script + recipe to reproduce MS-DOS 2.0.
- `SUMMARY.md`: INT 21h cheat sheet (subset we actually use).

## Reproducibility check

```
$ qemu-system-i386 -fda freedos.img
# inside FreeDOS:
A:\> HELLO.COM
A:\> KEYCOUNT.COM
```

## Notes

- ...

## Gotchas

- ...
