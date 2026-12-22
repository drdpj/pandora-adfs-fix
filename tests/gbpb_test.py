"""OSGBPB write then read in pieces; SIZE_HEX is the piece. Save and load a file on an ADFS hard disc through a given ADFS ROM and Pandora ROM. usage: tube_test.py ADFS_VERSION PANDORA_ROM|stock [SIZE_HEX]"""
import sys, random, pathlib, tempfile
import os
ROOT = pathlib.Path(os.environ['BEEBIUM_SRC'])  # a clone of the beebium repository; see README
sys.path.insert(0, str(ROOT/'clients/beebium-python-client/tests/ns32016')); sys.path.insert(0, str(ROOT/'clients/beebium-python-client/tests'))
import ns32016_host as host
host.configure(pathlib.Path(os.environ["BEEBIUM_SERVER"]), ROOT/"roms")
from oaknut.adfs import ADFS
from beebium.client.screen import read_mode7_screen
def text(b): return [l.strip() for l in read_mode7_screen(b) if l.strip()]
ver, pan = sys.argv[1:3]; size = int(sys.argv[3], 16) if len(sys.argv) > 3 else 0x4037
data = random.Random(int(sys.argv[4]) if len(sys.argv) > 4 else 1).randbytes(size); tag = f'ADFS {ver} pandora={pathlib.Path(pan).name} size={size:#x}'
tmp = pathlib.Path(tempfile.mkdtemp())
img = tmp/'s.dat'
import subprocess
piece = size; count = 9; size = piece*count; data = random.Random(1).randbytes(size); tag = f'ADFS {ver} {pathlib.Path(pan).name} GBPB {count} pieces of {piece}'
subprocess.run(['panasm','asm',pathlib.Path(__file__).parent/'gbpb.s','-o',tmp/'g','--no-inf','-D',f'PIECE={piece}','-D',f'COUNT={count}'],check=True,capture_output=True); PROG = (tmp/'g').read_bytes()
with ADFS.create_file(img, capacity='10MB', title='T') as a: a.path('$.GTEST').write_bytes(PROG, load_address=0x1000, exec_address=0x1000)

targs = host.tube_args() if pan == 'stock' else host.tube_args('rom='+pan)
# ADFS_VERSION picks the machine too: 1.30 and 1.40 a Model B+, 1.50 a Master with MOS 3.20, 2.03 a Master with MOS 3.50.
model = 'model-b-plus' if ver in ('1.30', '1.40') else 'master-128'
if model == 'master-128': machine = ['--preset', 'master-128-mos-3-50'] if ver == '2.03' else []
else: machine = ['--sideways', f'slot=11:type=rom:image={ROOT}/roms/acorn-adfs_{ver.replace(".","_")}.rom'] + host.host_args()
args = os.environ.get('BEEBIUM_ARGS', '').split() + machine + ['--acorn-scsi','--scsi-hdd',f'0:{img}'] + targs
def cmd(b, s, secs=20):
    b.keyboard.type(s+'\n')
    return b.run_until_or_timeout(lambda: (lambda l: len(l) > 1 and l[-1] == '*' and l[-2] == '*'+s)(text(b)), emulated_seconds=secs)
with host.launch(args, variant=model) as b:
    assert b.run_until_or_timeout(lambda: any('Pandora' in l for l in text(b)), emulated_seconds=30), text(b)
    b.run_until_or_timeout(lambda: False, emulated_seconds=1)
    c = b.connect_coprocessor(); ram = c.memory.region('ram')
    def stopped(f):
        b.debugger.ensure_stopped(); c.debugger.ensure_stopped(); r = f(); b.debugger.run(run_counterpart=True); return r
    cmd(b,'ADFS'); cmd(b,'MOUNT 0')
    stopped(lambda: ram.bus.write(0x20000, data)); b.keyboard.type('GTEST\n')
    ok = b.run_until_or_timeout(lambda: (lambda l: len(l) > 2 and l[-1] == '*' and l[-2] == '*GTEST')(text(b)), emulated_seconds=25)
    got = stopped(lambda: bytes(ram.peek.read(0x40000, size))); bad = lambda x, y: sum(p != q for p, q in zip(x, y))
    if not ok: print(text(b)[-4:])
try:
    with ADFS.from_file(img, read_only=True) as a: s = a.path('$.GOUT').read_bytes()
except Exception as e: s = b''; print(repr(e))
print(tag, 'finished' if ok else 'HUNG', '; written wrong', bad(s, data), 'length', len(s), 'of', size, '; read back differs from disc', bad(got, s), flush=True)
