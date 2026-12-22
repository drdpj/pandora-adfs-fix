# Experiment: faster two-byte Tube transfers

**In Beebium at 6 MHz this gets two-byte transfers from about 36 µs a pair to about 27 or 28, but not to the 26 that Acorn allows.** It is separate from the finished [ADFS fix](../../README.md), which is unchanged. Not run on a real board.

Tube transfer types 2 (to the host) and 3 (to the 32016) move two bytes for each NMI. The ns32k-probe analysis found no hard disc or floppy loop in ADFS that uses them, so this would matter only to other software.

## Results

The fastest pace, in µs a byte or pair, with nothing wrong at it or at any slower pace tried. From `pace_test.py`.

| Type | Acorn allows | Original, real board | Original | ADFS fix | This experiment |
|---|---|---|---|---|---|
| 0, bytes to the host | 24 | 30 | 28.5 | 21 | 22 |
| 1, bytes to the 32016 | 24 | 29 | 28 | 20 | 22 |
| 2, pairs to the host | 26 | 36 | 35.5 | 35.5 | **27** |
| 3, pairs to the 32016 | 26 | 35.5 | 35.5 | 35 | **27.5** |

- The real board figures are from ns32k-probe's PROBE5.
- The code for types 0 and 1 is the same in the last two columns. The last column was tested harder: four runs at each pace, with different start delays, instead of one. For types 2 and 3 it takes the worst run.
- At 26 µs nearly every byte is wrong. Slightly slower, whole 256-byte blocks slip.

At faster clocks, types 2 and 3, two runs at each pace:

| 32016 clock | Original | This experiment |
|---|---|---|
| 8 MHz | 26.5: just misses | 21.5 and 20.5 |
| 10 MHz | 21.5 | 18.5 and 17.5 |

With this ROM on ADFS 1.30 at 6 MHz, a 16,439-byte file, OSGBPB in pieces of 77 and the Panos copy were all correct.

## How it works

[build.py](build.py) adds 364 bytes after the ADFS fix and redirects one jump. As in that fix, Pandora stays put between NMIs and never runs `RETT`. Three more things helped:

- The pair is held in R2 and R3, so both Tube accesses come first in the handler.
- A run of `NOP`s follows, because an NMI waits for the instruction in progress.
- The polling for the end of the transfer is unrolled, to avoid a slow taken branch.

Adding delay before the Tube accesses made the limit worse at once, so what is left is mostly the NMI entry itself, which software can't shorten. `WAIT` was not tried: Beebium's timing for it is a guess, and it would need interrupts turned on again for every pair, at about 46 clocks.

Type 2 fetches the next pair early, so it reads two bytes past the end of the block.

## Repeating it

Set up as in the ADFS fix's [AGENTS.md](../../AGENTS.md). ROM paths must be absolute.

```
python build.py /full/path/rom/pandora-2.00-adfsfix.rom /full/path/pandora-2.00-pairs.rom
python pace_test.py 2 /full/path/pandora-2.00-pairs.rom 40 24
python pace_test.py 3 stock 40 30
```

A pace that is much too fast can hang the machine. The test then says `HUNG` and stops.
