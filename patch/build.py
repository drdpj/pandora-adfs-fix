"""Build the patched Pandora 2.00 ROM.

usage: build.py PANDORA_2_00.rom OUTPUT.rom      (needs panasm: pip install panasm)

Writes patch.s and its listing beside this script, assembles it at F01000 (empty in the original), and points
two branches at it: F00500 (type 6, 256 bytes to the host) and F004EE (types 0 to 5; only 0 and 1 are changed).
Also changes the version in the start-up banner from 2.00 to 2.00f1, in the spaces that follow it.
"""
import pathlib, re, subprocess, sys
H = pathlib.Path(__file__).parent
rom = pathlib.Path(sys.argv[1]).read_bytes()
L = ["        .org H'F01000"]
# Type 6: 256 bytes to the host, no loop overhead at all. Hooked at F00500, before the host's go byte, with
# R1 = address. Two base registers keep every displacement to one byte.
L += ["save6:  MOVD R2, TOS", "        MOVD R3, TOS", "        ADDR 64(R1), R1", "        ADDR 128(R1), R0"]; L += ["        MOVB -64(R1), R2"]; L += ["s6sync: CMPQB 0, @-4", "        BLT s6sync", "        CMPQB 0, @-2"]
for i in range(256):
    n = i+1
    L += [f"s{i}:", "        CMPQB 0, @-8", f"        BLT s{i}", "        MOVB R2, @-6"] + ([f"        MOVB {n%128-64}({'R1' if n < 128 else 'R0'}), R2"] if n < 256 else [])
L += ["        MOVD TOS, R3", "        MOVD TOS, R2", "        JUMP @H'F00520"]
# Types 0 and 1: single bytes by NMI. The handler never executes RETT (61 clocks): it discards its 8-byte frame with
# ADJSPB and waits for the next NMI, which is accepted before RETT. An NMI also has to wait for the instruction
# in progress, so nothing slow may run between bytes: LPRD SP (42 clocks) there loses bytes. Hence the address in R1,
# and ADJSPB (10 clocks). R0 holds the stack pointer, which is restored once, at the end.
L += """
load1:  CMPQB 1, R0
        BEQ l1go
        CMPQB 0, R0
        BEQ l0go
        JUMP @H'F0056D
l0go:   MOVD @H'30, R1
        ADDR l0nmi, @H'38
        SPRD SP, R0
l0sync: CMPQB 0, @-4
        BLE l0sync
        CMPQB 0, @-2
        BR l0wait
l0nmi:  MOVB 0(R1), @-6
        ADDQD 1, R1
        ADJSPB -8
l0wait: CMPQB 0, @-4
        BGT l0end
        CMPQB 0, @-16
        BLE l0wait
l0end:  ADDR @H'F0057C, @H'38
        BR lend
l1go:   MOVD @H'30, R1
        ADDR l1nmi, @H'38
        SPRD SP, R0
l1sync: CMPQB 0, @-4
        BLE l1sync
        CMPQB 0, @-2
        BR l1wait
l1nmi:  MOVB @-6, 0(R1)
        ADDQD 1, R1
        ADJSPB -8
l1wait: CMPQB 0, @-4
        BGT l1end
        CMPQB 0, @-16
        BLE l1wait
l1end:  ADDR @H'F00586, @H'38
lend:   MOVD R1, @H'30
        LPRW MOD, H'20
        LPRD SB, @H'20
        LPRD SP, R0
        JUMP @H'F00575
""".splitlines()
(H/'patch.s').write_text('\n'.join(L)+'\n', newline='\n')
subprocess.run(['panasm', 'asm', str(H/'patch.s'), '-o', str(H/'patch.bin'), '--no-inf', '-l', str(H/'patch.lst'), '--no-color'], check=True)
code = (H/'patch.bin').read_bytes()
lst = (H/'patch.lst').read_text().split('\n', 1)[1]  # without the first line, which holds a full path
(H/'patch.lst').write_text('; patch.s, assembled by build.py\n' + lst, newline='\n')
load1 = int(re.search(r"^;\s+load1\s+H'([0-9A-F]+)", (H/'patch.lst').read_text(), re.M).group(1), 16)
def br(at, to):  # BR with a two-byte displacement
    d = to-at; assert -8192 <= d < 8192; return bytes([0xEA]) + ((d & 0x3FFF) | 0x8000).to_bytes(2, 'big')
assert len(rom) == 32768 and rom[0x500:0x505].hex() == '1ca87cca7d' and rom[0x4ee:0x4f1].hex() == 'ea807f', 'not Pandora 2.00'
assert not any(rom[0x1000:0x1000+len(code)])
x = bytearray(rom); x[0x1000:0x1000+len(code)] = code
x[0x500:0x503] = br(0xF00500, 0xF01000); x[0x4ee:0x4f1] = br(0xF004EE, load1)
assert rom[0x230:0x248] == b'Pandora 32000 V2.00     '; x[0x243:0x245] = b'f1'  # the banner keeps its length
pathlib.Path(sys.argv[2]).write_bytes(x)
