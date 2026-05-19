# Per-lesson notes

One Markdown file per upstream lesson, named after the lesson directory in
`../tutorial/`. Drop annotations, gotchas, and "aha" moments here.

## Template

When starting a new lesson:

```bash
cp NN-template.md NN-<lesson>.md
```

Then fill in: what new concept the lesson introduces, what registers /
memory regions it touches, what surprised me, and a one-liner reproduction
command (`tools/build-lesson.sh ...` + `tools/run-qemu.sh ...`).

## Index

| File             | Lesson           | Status |
|------------------|------------------|--------|
| NN-template.md   | (template)       | —      |
| 01-bareminimum.md| 01_bareminimum   | ✅ done (QEMU only; HW pending) |
