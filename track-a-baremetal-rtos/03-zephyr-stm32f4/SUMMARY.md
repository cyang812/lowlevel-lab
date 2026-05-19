# A3 — Zephyr on STM32F4

> Status: ⬚ todo

**Goal:** run the same blinky + UART logger under Zephyr; bring up one
device-tree driver; write a comparison table vs FreeRTOS.

## Deliverables

- `code/` Zephyr app: blinky + UART logger via Zephyr APIs.
- One device-tree driver brought up (I2C sensor or onboard LED via DT).
- Comparison table (binary size, boot time, ergonomics) vs A2.

## Reproducibility check

```
$ west --version
$ west build -p auto -b <board> code
$ west flash
```

## Notes

- ...

## Gotchas

- ...
