# A2 — FreeRTOS on STM32F4

> Status: ⬚ todo

**Goal:** port FreeRTOS to the same STM32F4 board; demonstrate queues,
binary semaphores, and a priority-inheritance mutex; annotate the
Cortex-M4 context-switch path.

## Deliverables

- `code/` with FreeRTOS submoduled / vendored; two-task blink + UART logger.
- Working demo of: queue, binary semaphore, mutex w/ priority inheritance.
- `SUMMARY.md` annotates the Cortex-M4 context switch in `port.c` /
  `xPortPendSVHandler`.

## Reproducibility check

```
$ make -C code clean all flash
$ tio /dev/tty.usbserial-XXXX   # two tasks logging at different rates
```

## Notes

- ...

## Gotchas

- ...
