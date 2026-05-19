# B6 — UEFI Applications

> Status: ⬚ todo

**Goal:** UEFI "Hello" in QEMU + OVMF, then on ThinkPad T480 via FAT32
USB UEFI shell. Second app walks and prints the EFI memory map.
Stretch: tiny boot picker that chains another `.efi`.

## Deliverables

- `code/01-hello-efi/`     — canonical UEFI Hello.
- `code/02-memmap/`        — walks and prints the EFI memory map.
- `code/03-boot-picker/`   — stretch: chains to another `.efi`.
- `docs/img/b6/`           — photo of T480 screen showing the apps.

## Reproducibility check

```
# inside Linux build VM with EDK2 set up:
$ . edksetup.sh
$ build -p MdeModulePkg/MdeModulePkg.dsc -m <our-app>
# test in QEMU+OVMF:
$ qemu-system-x86_64 -bios OVMF.fd -hda fat:rw:esp/
# then dd / copy esp/ contents to a FAT32 USB and boot the T480.
```

## Notes

- ...

## Gotchas

- ...
