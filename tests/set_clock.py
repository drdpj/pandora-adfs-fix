"""Make a copy of Beebium's 32016 plugin that runs at another clock speed, and measure the speed it gives.

usage: set_clock.py MHZ OUTPUT_FOLDER      then set BEEBIUM_ARGS="--extension-dir OUTPUT_FOLDER" for the other tests

Beebium 0.28.1 fixes the board at 6 MHz: Tube32016.cpp has ClockRatio {6, 1}, in ticks per 2 MHz host cycle, with two
ticks to a clock. So the MHz figure is that numerator. This changes it in a copy of the built Windows plugin, where it
occurs twice. On another system, or another version, change the constant in the source and build Beebium instead.
Only the clock changes: memory and the Tube still take the same number of clocks as on the 6 MHz board.
"""
import os, pathlib, shutil, struct, sys
mhz, out = int(sys.argv[1]), pathlib.Path(sys.argv[2]).resolve()
src = pathlib.Path(os.environ['BEEBIUM_SERVER']).parent/'extensions/acorn-32016-coprocessor'; dst = out/src.name
shutil.copytree(src, dst, dirs_exist_ok=True)
dll = dst/'acorn-32016-coprocessor.dll'; b = (src/dll.name).read_bytes(); old, new = struct.pack('<2I', 6, 1), struct.pack('<2I', mhz, 1)
assert b.count(old) == 2 and b.count(struct.pack('<6I', 6, 1, 2, 2, 0, 1)) == 1, 'not the 0.28.1 Windows plugin'
dll.write_bytes(b.replace(old, new))
R = pathlib.Path(os.environ['BEEBIUM_SRC'])/'clients/beebium-python-client/tests/ns32016'; sys.path.insert(0, str(R)); sys.path.insert(0, str(R.parent))
import ns32016_host as host
from beebium.client.screen import read_mode7_screen
host.configure(os.environ['BEEBIUM_SERVER'], pathlib.Path(os.environ['BEEBIUM_SRC'])/'roms')
with host.launch(['--extension-dir', str(out)] + host.host_args() + host.tube_args()) as b:
    assert b.run_until_or_timeout(lambda: any('Pandora' in l for l in read_mode7_screen(b)), emulated_seconds=30)
    c = b.connect_coprocessor(); ram = c.memory.region('ram')
    def stopped(f):
        b.debugger.ensure_stopped(); c.debugger.ensure_stopped(); r = f(); b.debugger.run(run_counterpart=True); return r
    def start(): ram.bus.write(0x1000, bytes.fromhex('5f008f00ea7e')); c.cpu.update(PC=0x1000)  # MOVQD 0,R0; ADDQD 1,R0; BR to the ADDQD
    stopped(start); b.run_until_or_timeout(lambda: False, emulated_seconds=0.5)
    now = lambda: (b.debugger.cycle_count() if callable(b.debugger.cycle_count) else b.debugger.cycle_count, c.cpu.registers['R0'])
    t0, n0 = stopped(now); b.run_until_or_timeout(lambda: False, emulated_seconds=2); t1, n1 = stopped(now)
    print(f'{mhz} MHz plugin in {out}: the 32016 made {(n1-n0)/((t1-t0)/2e6):,.0f} loop passes per emulated second')
