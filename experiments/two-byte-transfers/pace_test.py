"""How fast can the host send or fetch bytes by NMI, Tube transfer types 0 to 3, before Pandora misses some?

usage: pace_test.py TYPE PANDORA_ROM|stock [SLOWEST_US FASTEST_US]

TYPE: 0 bytes to the host, 1 bytes to the 32016, 2 pairs to the host, 3 pairs to the 32016.
A 6502 routine, run with *CODE, moves four blocks of 256 bytes at a fixed pace and never checks that the 32016 is ready,
as ADFS does. The pace goes from SLOWEST to FASTEST in steps of 0.5 us, a byte (0, 1) or a pair (2, 3). Interrupts are off
during a block, and the first byte moves about 50 us after the transfer is set up. No filing system is involved.
Each pace is tried REPEAT times (an environment variable, normally 4) with other data and a slightly different start.
Follows PROBE5 of ns32k-probe, which measured a real board.
"""
import os, pathlib, random, sys, threading
ROOT = pathlib.Path(os.environ['BEEBIUM_SRC'])  # a clone of the beebium repository; see README
sys.path.insert(0, str(ROOT/'clients/beebium-python-client/tests/ns32016')); sys.path.insert(0, str(ROOT/'clients/beebium-python-client/tests'))
import ns32016_host as host
host.configure(pathlib.Path(os.environ['BEEBIUM_SERVER']), ROOT/'roms')
from beebium.client.exceptions import DebuggerError
from beebium.client.screen import read_mode7_screen
from beebium.client.tube_system import TubeSystem
if len(sys.argv) not in (3, 5) or sys.argv[1] not in '0123': sys.exit(__doc__)
typ, pan = int(sys.argv[1]), sys.argv[2]; pair, inward = typ > 1, typ % 2 == 0
slow, fast = map(float, sys.argv[3:5]) if len(sys.argv) == 5 else (42, 18) if pair else (34, 14)
LIMIT = 26 if pair else 24  # Acorn Application Note 004
CODE, BUFFER, COPRO, SIZE = 0x3000, 0x3200, 0x40000, 1024
ADDRESS = CODE + 0xF0  # the transfer's address in the 32016, four bytes
word = lambda n: bytes([n & 255, n >> 8])

def routine(cycles, delay=20):
    """The 6502 code, with a loop of exactly this many cycles a byte or pair."""
    one = b'\xAD\xE5\xFE\x99' + word(BUFFER) if inward else b'\xB9' + word(BUFFER) + b'\x8D\xE5\xFE'  # LDA &FEE5:STA buf,Y / LDA buf,Y:STA &FEE5
    body = one + b'\xC8' + (one + b'\xC8' if pair else b'')  # INY after each
    spare = cycles - ((11 if inward else 10)*(2 if pair else 1) + 3); assert spare >= 0 and spare != 1, 'pace too fast for the loop'
    body += b'\x85\x71'*(spare % 2) + b'\xEA'*((spare - 3*(spare % 2))//2)  # STA &71 is 3 cycles and leaves the flags for BNE; NOP is 2
    body += b'\xD0' + bytes([256 - len(body) - 2])  # BNE
    c = bytearray(b'\xA9\xFF\x20\x06\x04\x90\xF9'); at = {}  # claim the Tube: LDA #&FF:JSR &406:BCC
    c += b'\xA9\x04\x85\x70'; block = len(c)  # four blocks
    c += b'\x78\xA2' + bytes([ADDRESS & 255]) + b'\xA0' + bytes([ADDRESS >> 8]) + b'\xA9' + bytes([typ]) + b'\x20\x06\x04'  # SEI, start the transfer
    c += b'\xA2' + bytes([delay]) + b'\xCA\xD0\xFD' + b'\xEA'*(delay % 4) + b'\xA0\x00'; loop = len(c); c += body  # wait about 50 us; LDY #0
    c += b'\x58\xA2\x64\xCA\xD0\xFD'  # CLI; 250 us for the last NMI
    for i in range(2 if pair else 1): at[i] = loop + 7*i + (4 if inward else 1) + 1  # high byte of the buffer address
    for a in at.values(): c += b'\xEE' + word(CODE + a)  # INC: next page
    c += b'\xEE' + word(ADDRESS + 1) + b'\xC6\x70\xD0'; c += bytes([(block - len(c) - 1) & 255])  # next page in the 32016; DEC &70:BNE block
    c += b'\xA9\xBF\x4C\x06\x04'  # release
    assert len(c) <= 0xF0; assert (CODE + loop) >> 8 == (CODE + loop + len(body)) >> 8
    return bytes(c)

tag = f'type {typ} pandora={pathlib.Path(pan).name}'; targs = host.tube_args() if pan == 'stock' else host.tube_args('rom='+pan)
args = os.environ.get('BEEBIUM_ARGS', '').split() + host.host_args() + targs
print(tag, f'Acorn allows {LIMIT} us a', 'pair' if pair else 'byte', flush=True); failed = []; good = None
with host.launch(args, variant='model-b-plus') as b:
    assert b.run_until_or_timeout(lambda: any('Pandora' in l for l in read_mode7_screen(b)), emulated_seconds=30)
    b.run_until_or_timeout(lambda: False, emulated_seconds=1)
    t = TubeSystem.from_host(b); t.stop(); ram = t.coprocessor.memory.region('ram'); mem = b.memory.address
    mem.bus.write(0x200, word(CODE))  # USERV, which *CODE calls
    repeat = int(os.environ.get('REPEAT', 4)); bads = []
    for cycles, turn in ((c, r) for c in range(round(slow*2), round(fast*2)-1, -1) for r in range(repeat)):
        data = random.Random(cycles*100+turn).randbytes(SIZE); blank = bytes(x ^ 0xFF for x in data)
        ram.bus.write(COPRO, data if inward else blank); mem.bus.write(BUFFER, blank if inward else data)
        mem.bus.write(CODE, routine(cycles, 20+turn)); mem.bus.write(ADDRESS, COPRO.to_bytes(4, 'little'))
        t.run(); b.keyboard.type('CODE'); t.run_for(0.1); t.run()
        th = threading.Thread(target=lambda: b.keyboard.type('\n')); th.start()
        try:
            b.debugger.run_to(CODE, timeout=20); b.debugger.run_to(0xFFF1, condition='A == 0', timeout=20)
        except DebuggerError as e: print(tag, f'{cycles/2} us HUNG: {e}', flush=True); failed.append(cycles/2); os._exit(1)
        t.run(); th.join(); t.run_for(0.05)
        got = mem.peek.read(BUFFER, SIZE) if inward else ram.peek.read(COPRO, SIZE); bad = sum(p != q for p, q in zip(got, data))
        bads.append(bad)
        if turn < repeat-1: continue
        if any(bads): failed.append(cycles/2); print(tag, f'{cycles/2} us: wrong {bads} of {SIZE} each', flush=True)
        elif not failed: good = cycles/2
        else: print(tag, f'{cycles/2} us: 0 wrong', flush=True)
        bads = []
        if len(failed) == 4: break
print(tag, f'fastest pace with nothing wrong at it or slower: {good} us;', f'first failure at {failed[0]} us' if failed else f'no failure down to {fast} us')
