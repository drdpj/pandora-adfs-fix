# Making the 32016 work with an unslowed ADFS

**A patched Pandora ROM works with ADFS 1.30, and with the ADFS in the Master's MOS 3.20 and 3.50, in the Beebium emulator. It has not been run on real hardware.** Panos itself is unchanged.

## Cause

ADFS does not wait for the 32016 between bytes, and Pandora 2.00 on a 6 MHz board is too slow for three of ADFS 1.30's loops. ADFS 1.40 adds delays instead. The figures are from [ns32k-probe](https://github.com/rob-smallshire/ns32k-probe/blob/main/results/2026-12-11-cruxinc/20261215-cruxinc-probe5-findings.md): the ADFS ones are counted from its code, the Pandora ones measured on a real board.

| Transfer | ADFS 1.30, µs a byte | Pandora 2.00 needs |
|---|---|---|
| Save, whole sectors (type 6) | 10 | 11.5 |
| Load, last part-sector (type 1) | 26 | 29 |
| OSGBPB write, part-sector (type 0) | 29.5 | 30 |
| Load, whole sectors (type 7) | 10 | 9 or less: already works |

ADFS 1.50 (MOS 3.20) and 2.03 (MOS 3.50) have the same loops as 1.30, without delays, so a Master has the same problem.

## A faster 32016 does not need this

In the emulator, the original Pandora also passed every test at 10 MHz, and the file and OSGBPB tests at 8 MHz. This agrees with the estimate in the ns32k-probe findings. The patch is for 6 MHz boards, and does no harm at the higher speeds.

This does not show that a real board can be run at 10 MHz:

- The emulation keeps the 6 MHz board's timing in clocks. Real memory or a real Tube chip may need extra wait states.
- On some revisions of the NS32016, [an address from H'FFFF80 up may reach the bus wrong at 10 MHz](https://rob-smallshire.github.io/ns32000-guide/chips/errata/). The Tube is at H'FFFFF0.

## Changes to Pandora

New code goes in empty space from F01000, reached by two patched branches at F00500 and F004EE.

- **Type 6:** 256 unrolled copies of the send, each fetching the next byte in advance.
- **Types 0 and 1:** each byte is moved by an NMI handler. The original ends with `RETT`, which takes about 61 clocks. The new one discards its stack frame with `ADJSPB` and waits for the next NMI. It leaves when R4 or R1 needs attention.

An NMI has to wait for the instruction in progress, so nothing slow may run between bytes. A first version used `LPRD SP` (42 clocks). It passed the ordinary tests, but lost bytes when the code was delayed slightly. `ADJSPB` takes 10.

## Results

[All the results](../tests/RESULTS.md), including the versions that failed.

## Will it work on a real board?

- The byte handler needs a second NMI to be accepted before `RETT`. [PROBEA](https://github.com/rob-smallshire/ns32k-probe/blob/main/results/2026-12-20-cruxinc/20261220-cruxinc-probe8-probe9-probea-findings.md) showed that a real board does this: three NMIs nested three deep.
- Beebium's timing is close to that board's, but not exact. Only a run on a board settles it.
- If an NMI arrives before `ADJSPB`, 8 bytes of stack stay in use until the transfer ends.
- Transfer types 2 and 3 are unchanged. Other filing systems have not been tested.
