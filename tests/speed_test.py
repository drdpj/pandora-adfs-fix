"""How long do transfers take? Counts emulated time, so the speed of your computer does not matter.

usage: speed_test.py ADFS_VERSION PANDORA_ROM|stock file SIZE_HEX
       speed_test.py ADFS_VERSION PANDORA_ROM|stock gbpb PIECE_HEX COUNT
       speed_test.py ADFS_VERSION PANDORA_ROM|stock panos

ADFS_VERSION is 1.30 or 1.40, on a Model B+. The emulated disc has no seek or rotation delay, so these are transfer times only.
file and gbpb: from the host's OSCLI to the next time it reads a command line. gbpb includes loading the small test program.
panos: from OSCLI (starting) or the end of the command line (copying) to the '>' of the next '->' prompt.
"""
import os, pathlib, random, shutil, subprocess, sys, tempfile, threading
ROOT = pathlib.Path(os.environ['BEEBIUM_SRC'])  # a clone of the beebium repository; see README
sys.path.insert(0, str(ROOT/'clients/beebium-python-client/tests/ns32016')); sys.path.insert(0, str(ROOT/'clients/beebium-python-client/tests'))
import ns32016_host as host
host.configure(pathlib.Path(os.environ['BEEBIUM_SERVER']), ROOT/'roms')
from oaknut.adfs import ADFS
from beebium.client.screen import read_mode7_screen
from beebium.client.tube_system import TubeSystem
OSCLI, OSWORD, OSWRCH = 0xFFF7, 0xFFF1, 0xFFEE
if len(sys.argv) < 4 or sys.argv[1] not in ('1.30', '1.40') or sys.argv[3] not in ('file', 'gbpb', 'panos'): sys.exit(__doc__)
ver, pan, what = sys.argv[1:4]; tag = f'ADFS {ver} pandora={pathlib.Path(pan).name} {" ".join(sys.argv[3:])}'
tmp = pathlib.Path(tempfile.mkdtemp()); img = tmp/'s.dat'; failed = False
if what == 'panos':
    for x in ('dat', 'dsc'): shutil.copy(ROOT/f'discs/library/panos-1_40-winchester-30mb.{x}', tmp/f's.{x}')
else:
    size = int(sys.argv[4], 16)
    if what == 'gbpb':
        piece, count = size, int(sys.argv[5]); size = piece*count
        subprocess.run(['panasm', 'asm', pathlib.Path(__file__).parent/'gbpb.s', '-o', tmp/'g', '--no-inf', '-D', f'PIECE={piece}', '-D', f'COUNT={count}'], check=True, capture_output=True)
    data = random.Random(1).randbytes(size)
    with ADFS.create_file(img, capacity='10MB', title='T') as a:
        if what == 'gbpb': a.path('$.GTEST').write_bytes((tmp/'g').read_bytes(), load_address=0x1000, exec_address=0x1000)
        else: a.path('$.PRE').write_bytes(data)
targs = host.tube_args() if pan == 'stock' else host.tube_args('rom='+pan)
args = os.environ.get('BEEBIUM_ARGS', '').split() + ['--sideways', f'slot=11:type=rom:image={ROOT}/roms/acorn-adfs_{ver.replace(".", "_")}.rom'] + host.host_args() + ['--acorn-scsi', '--scsi-hdd', f'0:{img}'] + targs
def report(name, seconds, wrong=0):
    global failed; failed |= bool(wrong); print(f'{tag} {name} {seconds:.4f} s' + (f' WRONG BYTES {wrong}' if wrong else ''), flush=True)
def differ(x, y): return sum(p != q for p, q in zip(x, y)) + abs(len(x) - len(y))
with host.launch(args, variant='model-b-plus') as b:
    assert b.run_until_or_timeout(lambda: any('Pandora' in l for l in read_mode7_screen(b)), emulated_seconds=30)
    b.run_until_or_timeout(lambda: False, emulated_seconds=1)
    t = TubeSystem.from_host(b); ram = t.coprocessor.memory.region('ram'); hz = b.system.clock_speed_hz or 2_000_000
    def timed(line, start=OSCLI, start_if='', end=OSWORD, end_if='A == 0'):
        """Type the line, then time from one breakpoint to the other. RETURN is typed from a thread, as the breakpoint must be waiting first."""
        t.run(); b.keyboard.type(line); t.run_for(0.5); t.run()
        th = threading.Thread(target=lambda: b.keyboard.type('\n')); th.start()
        n = b.debugger.run_to(start, condition=start_if, timeout=30).cycle_count
        e = b.debugger.run_to(end, condition=end_if, skip_current=True, timeout=60).cycle_count
        t.run(); th.join(); t.run_for(0.5); return (e - n)/hz
    timed('ADFS'); timed('MOUNT 0')
    if what == 'file':
        s = timed('LOAD PRE 40000'); report('LOAD', s, differ(ram.peek.read(0x40000, size), data))
        ram.bus.write(0x20000, data); report('SAVE', timed(f'SAVE BIG 20000 +{size:X}'))
    elif what == 'gbpb':
        ram.bus.write(0x20000, data); s = timed('GTEST'); report('WRITE AND READ', s, differ(ram.peek.read(0x40000, size), data))
    else:
        timed('LIB $.Library'); prompt = dict(end=OSWRCH, end_if='A == 62')
        report('START', timed('Panos', **prompt))
        for name, line in (('', 'set date 17-Feb-86 11:00'), ('COPY', 'copy adfs::0.$.PanosLib.Lisp-rif -to adfs::0.$.LispCopy')):
            s = timed(line, start=OSWRCH, start_if='A == 13 || A == 10', **prompt)
            if name: report(name, s)
with ADFS.from_file(img, read_only=True) as a:
    if what == 'panos': data = a.path('$.PanosLib._rif.Lisp').read_bytes()
    wrong = differ(a.path({'file': '$.BIG', 'gbpb': '$.GOUT', 'panos': '$.LispCopy'}[what]).read_bytes(), data)
print(tag, 'file on disc', f'WRONG BYTES {wrong}' if wrong else 'correct'); sys.exit(failed or bool(wrong))
