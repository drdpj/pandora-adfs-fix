"""Start Panos 1.40 from the hard disc image in the Beebium repository, copy a 161,868-byte file and compare the copy.

usage: panos_test.py ADFS_VERSION PANDORA_ROM|stock       (works on a temporary copy of the disc image)
"""
import os, pathlib, shutil, subprocess, sys, tempfile
ROOT = pathlib.Path(os.environ['BEEBIUM_SRC']); ver, pan = sys.argv[1:3]
from oaknut.adfs import ADFS
tmp = pathlib.Path(tempfile.mkdtemp()); name = 'panostest' + str(os.getpid()); env = dict(os.environ, BEEBIUM_CONSOLE_DIRPATH=str(tmp))
for x in ('dat', 'dsc'): shutil.copy(ROOT/f'discs/library/panos-1_40-winchester-30mb.{x}', tmp/f'p.{x}')
def con(*a, t=60):
    try: r = subprocess.run(['beebium-console', '--name', name, *a], env=env, capture_output=True, text=True, timeout=t); return r.returncode, r.stdout + r.stderr
    except subprocess.TimeoutExpired: return 124, 'timed out'
tag = f'ADFS {ver} pandora={pathlib.Path(pan).name} Panos'
con('launch', '--model', 'model-b-plus', '--', '--speed', '20', '--acorn-scsi', '--scsi-hdd', f'0:{tmp}/p.dat', '--sideways', f'slot=11:type=rom:image={ROOT}/roms/acorn-adfs_{ver.replace(".", "_")}.rom',
    '--sideways', f'slot=9:type=rom:image={ROOT}/roms/acorn-dfs_2_26.rom', '--tube-32016', *([] if pan == 'stock' else ['rom=' + pan]))
try:
    rc, out = con('run', '*Panos', '--prompt', '->', '--timeout', '300', t=40)
    print(tag, 'started' if rc == 0 and 'Panos 1.4' in out else 'DID NOT START', flush=True)
    if rc: sys.exit(1)
    con('run', 'set date 17-Feb-86 11:00'); rc, out = con('run', 'copy adfs::0.$.PanosLib.Lisp-rif -to adfs::0.$.LispCopy', '--timeout', '600')
finally: con('stop', t=20)
with ADFS.from_file(tmp/'p.dat', read_only=True) as a: x, y = (a.path(p).read_bytes() for p in ('$.PanosLib._rif.Lisp', '$.LispCopy'))
print(tag, 'copy', 'identical' if x == y else 'DIFFERENT', len(y), 'bytes'); sys.exit(x != y)
