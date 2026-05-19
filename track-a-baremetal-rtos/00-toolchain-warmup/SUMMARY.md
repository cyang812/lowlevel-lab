# A0 — Toolchain & ARM Cortex-M Assembly Warm-up

> Status: ⬚ todo

**Goal:** install `arm-none-eabi-*`, wire ST-Link to STM32F4, verify
OpenOCD + GDB connect, and recover muscle memory for linker scripts,
the vector table, and reset handler via a 20-line Cortex-M asm counter.

## Deliverables

- `code/asm-counter/` builds with one `make`.
- GDB session that single-steps the counter loop on real STM32F4 hardware.
- This `SUMMARY.md` filled in with: linker-script walkthrough, vector-table
  layout, what each `ldr` / `str` does, and one screenshot in `docs/img/a0/`.

## Reproducibility check

```
$ arm-none-eabi-gcc --version
$ openocd --version
$ make -C code/asm-counter clean all
```

## Notes (fill in as you go)

- ...

## Gotchas

- ...
