# A5 — STM32MP153 Dual-core Capstone (Linux A7 + M4 RPMsg)

> Status: ⬚ todo

**Goal:** OpenSTLinux on Cortex-A7 + Cortex-M4 firmware (Zephyr or
bare-metal) talking via RPMsg/OpenAMP. Linux user-space app commands the
M4 to blink an LED and the M4 responds.

## Deliverables

- `code/linux-app/`  — small user-space program over `/dev/rpmsg*`.
- `code/m4-fw/`      — M4 firmware: receives command, blinks, sends reply.
- Bring-up notes: SD-card layout, A7 distro install, M4 firmware load,
  RPMsg endpoint setup.

## Reproducibility check

```
$ ssh root@<mp153-ip> uname -a       # OpenSTLinux on A7
$ make -C code/m4-fw clean all flash # M4 firmware
$ ssh root@<mp153-ip> /usr/local/bin/blink-cli on
```

## Notes

- ...

## Gotchas

- ...
