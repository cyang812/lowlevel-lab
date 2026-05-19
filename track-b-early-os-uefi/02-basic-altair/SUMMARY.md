# B2 — BASIC Time Machine (Altair + Tiny BASIC)

> Status: ⬚ todo

**Goal:** run Altair BASIC under SIMH; write a small BASIC program
(Hammurabi / Lunar Lander). Then port Tiny BASIC (Dr. Dobb's 1976) to
modern GCC on macOS; add one new keyword to prove understanding of the
dispatch loop.

## Deliverables

- SIMH session recording (`docs/img/b2/altair-session.cast` or video).
- `code/tiny-basic/` — modernised Tiny BASIC source that builds with
  `clang`/`gcc` on macOS, with one custom keyword added.
- `SUMMARY.md`: dispatch-loop walkthrough.

## Reproducibility check

```
$ simh --version            # via brew install simh
$ make -C code/tiny-basic clean all check
```

## Notes

- ...

## Gotchas

- ...
