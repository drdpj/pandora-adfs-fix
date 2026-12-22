# Test results

**All from the Beebium 0.28.1 emulator, on 22 December 2026. None are from a real board.** "Patched" is `rom/pandora-2.00-adfsfix.rom`. Numbers are wrong bytes. The 32016 runs at 6 MHz, as on Acorn's board, except where another speed is given.

The ADFS version shows the machine:

| ADFS | Machine |
|---|---|
| 1.30, 1.40 | Model B+ |
| 1.50 | Master 128, MOS 3.20 |
| 2.03 | Master 128, MOS 3.50 |

## Summary

| ADFS | Original, 6 MHz | Patched, 6 MHz | Original, 10 MHz | Patched, 10 MHz |
|---|---|---|---|---|
| 1.30 | fails | works | works | works |
| 1.40 | works | works | not run | not run |
| 1.50 | fails | works | works | works |
| 2.03 | fails | works | works | works |

"Works" means that files, OSGBPB and Panos all passed.

## Files, with `tube_test.py`

| ADFS | ROM | Size in bytes (hex) | Load | Save | Saved file |
|---|---|---|---|---|---|
| 1.30 | original | 16,439 (4037) | 43 to 50, in several runs | hung | unreadable |
| 1.30 | original | 123,603 (1E2D3) | 203 | hung | unreadable |
| 1.40 | original | 16,439 (4037) | 0 | done | 0 |
| 1.30 | patched | 511 (1FF) | 0 | done | 0 |
| 1.30 | patched | 16,439 (4037) | 0 | done | 0 |
| 1.30 | patched | 49,407 (C0FF) | 0 | done | 0 |
| 1.30 | patched | 123,603 (1E2D3) | 0 | done | 0 |
| 1.40 | patched | 16,439 (4037) | 0 | done | 0 |
| 1.50 | original | 16,439 (4037) | 48 to 52, in three runs | **done twice**, hung once | **16,238 and 16,248**; unreadable |
| 1.50 | patched | 16,439 (4037) | 0 | done | 0 |
| 1.50 | patched | 123,603 (1E2D3) | 0 | done | 0 |
| 2.03 | original | 16,439 (4037) | 50 and 52, in two runs | hung | unreadable |
| 2.03 | patched | 16,439 (4037) | 0 | done | 0 |
| 2.03 | patched | 123,603 (1E2D3) | 0 | done | 0 |

With the original ROM, every byte loaded wrongly was in the last part-sector. The exact number varies from run to run.

**On MOS 3.20 the original can fail silently:** two of three saves finished without an error and left a corrupt file.

## OSGBPB, with `gbpb_test.py`

Nine pieces written, then read back.

| ADFS | ROM | Piece in bytes (hex) | Result |
|---|---|---|---|
| 1.30 | original | 77 (4D) | hung, no file |
| 1.40 | original | 77 (4D) | 0 |
| 1.30 | patched | 1 | 0 |
| 1.30 | patched | 77 (4D) | 0 |
| 1.30 | patched | 255 (FF) | 0 |
| 1.30 | patched | 511 (1FF) | 0 |
| 1.30 | patched | 4,865 (1301) | 0 |
| 1.40 | patched | 77 (4D) | 0 |
| 1.50 | original | 77 (4D) | hung, no file |
| 1.50 | patched | 77 (4D) | 0 |
| 2.03 | original | 77 (4D) | hung, no file |
| 2.03 | patched | 77 (4D) | 0 |

## Panos 1.40, with `panos_test.py`

| ADFS | ROM | Starts | Copy of 161,868 bytes |
|---|---|---|---|
| 1.30 | original | no | not reached |
| 1.40 | original | yes | identical |
| 1.30 | patched | yes | identical |
| 1.40 | patched | yes | identical |
| 1.50 | original | no | not reached |
| 1.50 | patched | yes | identical |
| 2.03 | original | no | not reached |
| 2.03 | patched | yes | identical |

## Speed, with `speed_test.py`

Emulated time in seconds, at 6 MHz. Every file was correct.

| Task | Original, ADFS 1.40 | Patched, ADFS 1.30 | Speed-up | Patched, ADFS 1.40 |
|---|---|---|---|---|
| `*LOAD`, 123,603 bytes | 3.005 | 1.448 | **2.07** | 3.005 |
| `*SAVE`, 123,603 bytes | 3.046 | 1.494 | **2.04** | 3.053 |
| `*LOAD`, 255 bytes | 0.024 | 0.017 | 1.44 | 0.024 |
| `*SAVE`, 255 bytes | 0.065 | 0.061 | 1.05 | 0.065 |
| OSGBPB, 16 pieces of 4,096, written and read | 3.673 | 2.025 | 1.81 | 3.677 |
| OSGBPB, 100 pieces of 77 | 3.701 | 3.318 | 1.12 | 3.724 |
| OSGBPB, 100 pieces of 1 | 2.491 | 2.501 | 1.00 | 2.508 |
| Panos, copy 161,868 bytes | 9.596 | 5.532 | **1.73** | 9.606 |
| Panos, start | 13.702 | 11.264 | **1.22** | 13.702 |

- The gain comes from ADFS 1.30 having no added delays. The patch alone does not make transfers faster: it makes ADFS 1.30 safe to use.
- **Expect less from a real drive.** The emulated disc has no seek or rotation delay, and a real drive's sector interleave could change the result either way.

## Other clock speeds

Made with `set_clock.py`, which changes only the 32016's clock. A counting loop on the 32016 confirmed each speed: 287,324 passes a second at 6 MHz, 383,099 at 8 and 478,873 at 10.

| MHz | ADFS | ROM | File of 16,439 | OSGBPB, pieces of 77 | Panos |
|---|---|---|---|---|---|
| 6 | 1.30 | original | fails, as with the unmodified plugin | not run | not run |
| 8 | 1.30 | original | 0 | 0 | not run |
| 8 | 1.30 | patched | 0 | 0 | not run |
| 10 | 1.30, 1.50, 2.03 | original | 0 | 0 | starts, copy identical |
| 10 | 1.30, 1.50, 2.03 | patched | 0 | 0 | starts, copy identical |

At 10 MHz on ADFS 1.30, both ROMs also loaded and saved 123,603 bytes with none wrong.

## Timing margin, with `margin.py`

On ADFS 1.30, with a 511-byte file and OSGBPB pieces of 77. The script's opening comment explains the names.

| Variant | Load, of 255 in the tail | Save | OSGBPB |
|---|---|---|---|
| `final-nop0`, `2`, `4`, `8` | 0 | 0 | 0 |
| `final-align1`, `2`, `3` | 0 | 0 | 0 |
| `save-nop2`, `4` | 0 | 0 | 0 |
| `lprdsb-nop0`, **rejected** | 0 | 0 | 0 |
| `lprdsb-nop2`, **rejected** | 247 | 0 | hung |
| `lprdsb-nop4`, **rejected** | 249 | 0 | hung |
| `lprdr1-nop0`, **rejected** | 239 | 0 | hung |

On ADFS 1.50 and 2.03, `final-nop8`, `final-align1` and `save-nop4` were run, and gave 0 everywhere.

`lprdsb-nop0` passed only because of its exact timing: two extra `NOP`s break it. No limit was found for the final handler or the save loop.

## Rejected save loops

Earlier attempts at the 256-byte save loop. These were one-off runs and have no script here.

| Loop | Result on ADFS 1.30 |
|---|---|
| Two copies of a 128-byte unrolled loop | hung |
| 256 copies, `MOVB d(R1)` straight to the Tube | hung |
| The same, with the Tube addressed through a register | hung |
| 256 copies, `MOVB TOS` straight to the Tube | hung at the end |
| `MOVB TOS`, with the Tube addressed through a register | passed; not chosen |
| 256 copies, next byte fetched into R2 in advance | **passed; used** |
