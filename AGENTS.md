# Replicating this work

Everything runs in an emulator; no Acorn hardware is needed. Results so far were produced on Windows 11 with Python 3.13, in Git Bash.

## Set up

```
git clone https://github.com/rob-smallshire/beebium
git -C beebium checkout 017688be          # version 0.28.1
python -m venv venv                       # then activate it
pip install panasm==0.1.0 "beebium[console]==0.28.1" beebium-server==0.28.1 pytest
```

The scripts call `panasm` and `beebium-console` by name, so the environment must be active. Set two variables, using full paths with forward slashes:

- `BEEBIUM_SRC`: the clone. The tests use its ROMs, disc image and test helpers.
- `BEEBIUM_SERVER`: `beebium/server/_bundle/bin/beebium-server` (`.exe` on Windows) in the environment's `site-packages`.

Below, `ORIG` is `$BEEBIUM_SRC/src/extensions/acorn-32016-coprocessor/roms/acorn-pandora_2_00.rom` and `ROM` is the full path of `rom/pandora-2.00-adfsfix.rom`. **ROM paths must be absolute.** `stock` in place of a ROM means the original.

## Build

```
python patch/build.py "$ORIG" out.rom
```

`out.rom` must be identical to `rom/pandora-2.00-adfsfix.rom`. `build.py` stops if the input is not Pandora 2.00. The `-lo` and `-hi` files are its even and odd bytes.

## Test

| Command | What it does | Expected |
|---|---|---|
| `python tests/tube_test.py 1.30 $ROM 4037` | `*LOAD` and `*SAVE` a random file | 0 wrong, `SAVE done` |
| `python tests/tube_test.py 1.30 stock 4037` | The same with the original | Wrong bytes in the tail, `SAVE HUNG` |
| `python tests/gbpb_test.py 1.30 $ROM 4D` | OSGBPB write, then read, in 9 pieces | `finished`, 0 and 0 |
| `python tests/gbpb_test.py 1.30 stock 4D` | The same with the original | `HUNG` |
| `python tests/panos_test.py 1.30 $ROM` | Starts Panos 1.40 and copies a file | `started`, `identical` |
| `python tests/panos_test.py 1.30 stock` | The same with the original | `DID NOT START` |
| `python tests/speed_test.py 1.30 $ROM file 1E2D3` | Times a load and a save. Also `gbpb PIECE COUNT` and `panos` | See [RESULTS.md](tests/RESULTS.md); 1.30 or 1.40 only |
| `python tests/margin.py $ORIG` | Tests variants with delays and moved code | See [RESULTS.md](tests/RESULTS.md) |

- The first argument is the ADFS version, which also picks the machine: 1.30 and 1.40 a Model B+, 1.50 a Master with MOS 3.20, 2.03 a Master with MOS 3.50. Expect the same results from 1.50 and 2.03 as from 1.30, except that the original ROM's save on 1.50 may finish and leave a corrupt file.
- `margin.py` uses ADFS 1.30. Set `ADFS_VERSION` to change it.
- The last number is hexadecimal: a file size, or a piece size.
- `tube_test.py` takes a random seed as an optional fourth argument.
- Each test takes up to about two minutes. Five at once was fine on 12 processor threads. `margin.py` takes several minutes: name variants to run fewer.
- The scripts report results as text. Only `panos_test.py` and `speed_test.py` set an exit status. Read the output.
- Tests work on temporary discs, never on the clone's disc image.

## Other clock speeds

```
python tests/set_clock.py 10 /full/path/clk10
export BEEBIUM_ARGS="--extension-dir /full/path/clk10"
```

This makes a changed copy of Beebium's 32016 plugin and prints a measured speed, which must be 10/6 of the figure for 6. The other tests then use it. The path must have no spaces. It works only with the Windows plugin of version 0.28.1. Unset `BEEBIUM_ARGS` to go back to 6 MHz.

## If you change the patch

- Passing the ordinary tests is not enough. A rejected handler passed them all by lucky timing. Run `margin.py` as well.
- An NMI waits for the instruction in progress, so put nothing slow between bytes.
- Rebuild all three ROM files and the listing, and update RESULTS.md with what you ran.
- Say plainly whether a result comes from the emulator or a real board. So far, every result here is from the emulator.

## Not reproducible from here

The Panos 0.12 build and the source study in `docs` used Acorn's Modula-2 discs, which are on [Graham Toal's site](https://gtoal.com/acorn/panos/Modula2/), and a hard disc image that is not included here.
