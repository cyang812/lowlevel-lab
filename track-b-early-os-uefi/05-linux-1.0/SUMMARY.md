# B5 — Linux Kernel 1.0 + Custom Syscall

> Status: ⬚ todo

**Goal:** build Linux 1.0 (or 1.2, whichever is most tractable). Boot
in QEMU with a tiny BusyBox / initramfs. Add one trivial syscall
(`sys_hello`) and call it from user space.

## Deliverables

- `code/build/`           — patched source + build recipe.
- `code/userland-test/`   — small C program invoking the new syscall.
- `SUMMARY.md`: syscall plumbing — `unistd.h`, syscall table, glue.

## Reproducibility check

```
$ make -C code/build clean all                    # patched bzImage
$ qemu-system-i386 -kernel bzImage -initrd initramfs.gz -append "console=ttyS0" -nographic
/ # /bin/hello-test
hello from kernel: pid=1
```

## Notes

- ...

## Gotchas

- ...
