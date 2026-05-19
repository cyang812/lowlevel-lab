# A1 — STM32F4 Bare-metal (no HAL)

> Status: ⬚ todo

**Goal:** four small programs against memory-mapped GPIO / USART, no CMSIS HAL.

## Deliverables

- `code/01-blinky/`         — GPIO blinky.
- `code/02-uart-printf/`    — UART busy-wait `printf`.
- `code/03-systick-irq/`    — SysTick + IRQ handler; measure jitter.
- `code/04-dma-uart-tx/`    — DMA-driven UART TX.
- Each builds with one `make`. Memory map + vector table documented in
  `SUMMARY.md` below.

## Reproducibility check

```
$ make -C code/01-blinky clean all flash
$ make -C code/02-uart-printf clean all flash
$ make -C code/03-systick-irq clean all flash
$ make -C code/04-dma-uart-tx clean all flash
```

## Notes

- ...

## Gotchas

- ...
