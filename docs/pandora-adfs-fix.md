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

### How a transfer works

1. ADFS tells Pandora, through Tube register 4, the type of transfer and the address. Pandora's interrupt routine at F00490 reads them.
2. ADFS then passes the data through register 3, one byte at a time. It never checks that the 32016 is ready: it counts on a fixed time a byte.
3. For whole sectors (types 6 and 7), Pandora stays in a loop and polls the status of register 3.
4. For single bytes (types 0 and 1), the Tube interrupts the 32016 with an NMI for each byte.

If Pandora is late, ADFS reads a byte that isn't there yet, or writes over one that has not been taken. From then on the two sides disagree about how many bytes have passed. That gives the two symptoms: wrong data, or a hang while one side waits for a byte that never comes.

At 6 MHz one clock is a sixth of a microsecond, so ADFS allows 60 clocks a byte for type 6 and 156 for type 1.

### What is changed

Only two instructions in the original code are changed. Both are branches to new code, which fills 2,970 bytes of empty ROM from F01000.

| Address | Was | Now |
|---|---|---|
| F00500 | the start of the type 6 loop | `BR` to `save6` |
| F004EE | `BR` to the common ending | `BR` to `load1`, which handles types 0 and 1 and sends the other types to the common ending as before |

The start-up banner says `V2.00f1` instead of `V2.00`, so that you can see which ROM is fitted. The two characters, at F00243, replace spaces that follow the version.

The full source is [patch.s](../patch/patch.s), written by [build.py](../patch/build.py).

### Type 6: saving whole sectors

The original loop does this for each pair of bytes:

- Wait until register 3 has room, fetch a byte from memory, send it. Do the same for the second byte.
- Add 2 to the address, compare it with the end, and branch back.

Two things make it slow. The byte is fetched *after* the Tube is ready, while ADFS is already counting. And every second byte also pays for the addition, comparison and branch. It needs 11.5 µs a byte, and ADFS allows 10.

The new code changes both:

- **The next byte is fetched early.** It is already in R2 when the Tube becomes ready, so sending it is one short instruction. The slow memory access happens while waiting for the Tube.
- **There is no loop.** The code for one byte is repeated 256 times, so there is no counting or branching back. That is why the patch is so long.

```
s1:     CMPQB 0, @-8         ; register 3 status
        BLT s1               ; wait for room
        MOVB R2, @-6         ; send the byte that is ready
        MOVB -62(R1), R2     ; fetch the next one
```

R1 and R0 point to the middle of each half of the block, so that every offset fits in one byte and all the copies are equally short. At the end the code restores R2 and R3 and rejoins the original at F00520, which sends the final padding byte.

### Types 0 and 1: single bytes

These carry the last part-sector of a file, and OSGBPB transfers that are not whole sectors.

In the original, Pandora goes back to the user's program, and each byte causes an NMI. The handler moves the byte, adds 1 to an address kept in memory, and returns with `RETT`. The interrupt and `RETT` cost far more than moving the byte: `RETT` alone takes about 61 clocks, or 10 µs. A byte needs 29 µs for type 1, and ADFS allows 26.

The new code never returns between bytes:

```
l1nmi:  MOVB @-6, 0(R1)      ; take the byte
        ADDQD 1, R1          ; next address
        ADJSPB -8            ; throw away the interrupt's stack frame
l1wait: CMPQB 0, @-4         ; does register 4 want attention?
        BGT l1end
        CMPQB 0, @-16        ; does register 1?
        BLE l1wait           ; no: wait for the next NMI
```

- **Pandora waits instead of going back to the user's program.** When an NMI arrives, the 32016 enters the handler at `l1nmi`.
- **`ADJSPB` replaces `RETT`.** The interrupt put 8 bytes on the stack to return with. The code does not need to return, so it drops them, in 10 clocks instead of about 61. The 32016 accepts another NMI without a `RETT` first.
- **The address is in R1,** not in memory, which saves two memory accesses a byte.
- **It leaves when the host signals through register 4 or register 1,** which is how it learns that the transfer is over. Other Tube traffic is therefore not held up.

At the end it saves the address, puts back the original handler, restores the module and stack registers that the NMIs changed, and rejoins the original at F00575. Any later byte is handled as in the original.

Type 0 is the same with the `MOVB` reversed.

### A mistake worth knowing about

An NMI has to wait for the instruction in progress, so nothing slow may run between bytes. A first version reset the stack with `LPRD SP`, which takes 42 clocks. It passed the ordinary tests, but lost bytes when the code was delayed slightly: it had worked only by lucky timing. That is why [margin.py](../tests/margin.py) exists. It adds small delays to the patch, and the final version passes with them.

### What stays the same

- Type 7, loading whole sectors, was already fast enough.
- Types 2 and 3, which move two bytes at a time, are untouched. They have not been tested.
- The commands, the system calls and the memory layout are untouched.

There is one difference in behaviour: for types 0 and 1, the user's program is now held up until the transfer ends, where before it ran between bytes.

## Results

[All the results](../tests/RESULTS.md), including the versions that failed.

## Will it work on a real board?

- The byte handler needs a second NMI to be accepted before `RETT`. [PROBEA](https://github.com/rob-smallshire/ns32k-probe/blob/main/results/2026-12-20-cruxinc/20261220-cruxinc-probe8-probe9-probea-findings.md) showed that a real board does this: three NMIs nested three deep.
- Beebium's timing is close to that board's, but not exact. Only a run on a board settles it.
- If an NMI arrives before `ADJSPB`, 8 bytes of stack stay in use until the transfer ends.
- Transfer types 2 and 3 are unchanged. Other filing systems have not been tested.
