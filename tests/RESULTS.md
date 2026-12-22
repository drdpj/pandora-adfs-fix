# Test results

**All from the Beebium 0.28.1 emulator, on 22 December 2026. None are from a real board.** "Patched" is `rom/pandora-2.00-adfsfix.rom`. Numbers are wrong bytes.

## Files, with `tube_test.py`

| ADFS | ROM | Size in bytes (hex) | Load | Save | Saved file |
|---|---|---|---|---|---|
| 1.30 | original | 16,439 (4037) | 43 and 48, in two runs | hung | unreadable |
| 1.30 | original | 123,603 (1E2D3) | 203 | hung | unreadable |
| 1.40 | original | 16,439 (4037) | 0 | done | 0 |
| 1.30 | patched | 511 (1FF) | 0 | done | 0 |
| 1.30 | patched | 16,439 (4037) | 0 | done | 0 |
| 1.30 | patched | 49,407 (C0FF) | 0 | done | 0 |
| 1.30 | patched | 123,603 (1E2D3) | 0 | done | 0 |
| 1.40 | patched | 16,439 (4037) | 0 | done | 0 |

With the original ROM on 1.30, every wrong byte was in the last part-sector. The exact number varies from run to run.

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

## Panos 1.40, with `panos_test.py`

| ADFS | ROM | Starts | Copy of 161,868 bytes |
|---|---|---|---|
| 1.30 | original | no | not reached |
| 1.40 | original | yes | identical |
| 1.30 | patched | yes | identical |
| 1.40 | patched | yes | identical |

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
