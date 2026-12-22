"""How much timing margin does the patch have? Builds variants of patch/build.py and tests each on ADFS 1.30, or the version in ADFS_VERSION.

usage: margin.py PANDORA_2_00.rom [VARIANT ...]     no names: every variant

  final-nopK   the shipped byte handler with K NOPs between moving the byte and updating the address
  final-alignK the shipped handler moved by K one-byte NOPs
  lprdr1-nop0  rejected handler: address in R1, frame dropped with LPRD SP
  lprdsb-nopK  rejected handler: address in SB's descriptor, frame dropped with LPRD SP
  save-nopK    K extra NOPs a byte in the 256-byte save loop
"""
import concurrent.futures as cf, os, pathlib, subprocess, sys, tempfile
H = pathlib.Path(__file__).resolve().parent; SRC = (H.parent/'patch/build.py').read_text(encoding='utf8')
TAIL = '        ADDQD 1, R1\n        ADJSPB -8\n'
def variant(name):
    kind, opt = name.split('-'); word, k = opt.rstrip('0123456789'), int(opt.lstrip('abcdefghijklmnopqrstuvwxyz')); nops = '        NOP\n'*k; s = SRC
    if kind == 'save':
        a = '"        MOVB R2, @-6"]'; assert a in s; return s.replace(a, a + f' + ["        NOP"]*{k}')
    if word == 'align':
        a = 'L += """\nload1:'; assert a in s; return s.replace(a, 'L += """\n' + nops + 'load1:')
    assert s.count(TAIL) == 2
    if kind == 'final': return s.replace(TAIL, nops + TAIL)
    if kind == 'lprdr1': return s.replace(TAIL, nops + '        ADDQD 1, R1\n        LPRD SP, R0\n')
    s = s.replace(TAIL, nops + "        ADDR 1(SB), @H'30\n        LPRD SP, R0\n").replace('MOVB 0(R1), @-6', 'MOVB 0(SB), @-6').replace('MOVB @-6, 0(R1)', 'MOVB @-6, 0(SB)')
    return s.replace("        MOVD @H'30, R1\n", '').replace(":   MOVD @H'30, R1\n        ADDR", ':   ADDR').replace("lend:   MOVD R1, @H'30\n        LPRW", 'lend:   LPRW')
ALL = [f'final-nop{k}' for k in (0, 2, 4, 8)] + [f'final-align{k}' for k in (1, 2, 3)] + ['lprdr1-nop0', 'lprdsb-nop0', 'lprdsb-nop2', 'lprdsb-nop4', 'save-nop2', 'save-nop4']
def test(name):
    d = pathlib.Path(tempfile.mkdtemp()); (d/'build.py').write_text(variant(name), encoding='utf8'); rom = d/f'{name}.rom'
    subprocess.run([sys.executable, str(d/'build.py'), sys.argv[1], str(rom)], check=True, capture_output=True)
    out = [subprocess.run([sys.executable, str(H/t), os.environ.get('ADFS_VERSION', '1.30'), str(rom), n], capture_output=True, text=True) for t, n in (('tube_test.py', '1FF'), ('gbpb_test.py', '4D'))]
    return name, ''.join(o.stdout or o.stderr[-400:] for o in out)
if __name__ == '__main__':
    with cf.ThreadPoolExecutor(5) as pool:
        for name, out in pool.map(test, sys.argv[2:] or ALL):
            print(f'== {name}\n{out}', flush=True)
