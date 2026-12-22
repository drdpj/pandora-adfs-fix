"""EXPERIMENT: add fast two-byte transfers (Tube types 2 and 3) to the finished ADFS-fix ROM.

usage: build.py PANDORA_ADFSFIX.rom OUTPUT.rom [NOPS [SLED [PAD]]]      (needs panasm)

The input ROM is not changed. The new code goes after the existing patch, and the one jump that sent types 2 to 5 to
the original code now comes here first. As for types 0 and 1, there is no RETT between NMIs and the address is in R1.
What limits the pace is the time from the NMI to the second Tube access, so also:
- the pair is held in R2 and R3: fetched in advance for type 2, stored afterwards for type 3;
- a sled of NOPs (3 clocks each) follows, because an NMI waits for the instruction in progress and polling the Tube is slow.
  Only after the sled does the code look for the end of the transfer. That polling is unrolled, as a taken branch
  (17 clocks) is the slowest instruction in it.
NOPS adds that many NOPs before the Tube accesses, to see how much timing margin there is. SLED is the sled's length.
PAD (0 or 1) moves the handlers by a byte, as the 32016 fetches code in words.
"""
import pathlib, re, subprocess, sys
H = pathlib.Path(__file__).parent; rom = pathlib.Path(sys.argv[1]).read_bytes(); out = pathlib.Path(sys.argv[2])
nops = int(sys.argv[3]) if len(sys.argv) > 3 else 0; sled = int(sys.argv[4]) if len(sys.argv) > 4 else 24; pad = int(sys.argv[5]) if len(sys.argv) > 5 else 0
END = 0x1B9A; JUMP = bytes.fromhex('7FAAC0F0056D')  # JUMP @H'F0056D
FETCH = """        MOVB 0(R1), R2
        MOVB 1(R1), R3
"""
OUT = """        MOVB R2, @-6
        MOVB R3, @-6
        ADJSPB -8
        ADDQD 2, R1
""" + FETCH
IN = """        MOVB @-6, R2
        MOVB @-6, R3
        ADJSPB -8
        MOVB R2, 0(R1)
        MOVB R3, 1(R1)
        ADDQD 2, R1
"""
def path(n, first, body, old):  # old: the original handler, put back for any later pair
    return f"""
l{n}go:   MOVD R2, TOS
        MOVD R3, TOS
        MOVD @H'30, R1
{first}        ADDR l{n}nmi, @H'38
        SPRD SP, R0
l{n}sync: CMPQB 0, @-4
        BLE l{n}sync
        CMPQB 0, @-2
        BR l{n}wait
""" + "        NOP\n"*pad + f"l{n}nmi:\n" + "        NOP\n"*nops + body + "        NOP\n"*sled + f"l{n}wait:\n" + f"""        CMPQB 0, @-4
        BGT l{n}end
        CMPQB 0, @-16
        BGT l{n}end
"""*8 + f"""        BR l{n}wait
l{n}end:  ADDR @H'{old}, @H'38
        BR lend
"""
src = f"""        .org H'{0xF00000+END:X}
pairs:  CMPQB 2, R0
        BEQ l2go
        CMPQB 3, R0
        BEQ l3go
        JUMP @H'F0056D
""" + path(2, FETCH, OUT, 'F00596') + path(3, '', IN, 'F005A4') + """
lend:   MOVD R1, @H'30
        LPRW MOD, H'20
        LPRD SB, @H'20
        LPRD SP, R0
        MOVD TOS, R3
        MOVD TOS, R2
        JUMP @H'F00575
"""
s = out.with_suffix('.s'); s.write_text(src, newline='\n'); b = out.with_suffix('.bin')
subprocess.run(['panasm', 'asm', str(s), '-o', str(b), '--no-inf'], check=True); code = b.read_bytes(); b.unlink()
assert rom[0x596:0x59a].hex() == '54d5007a' and rom[0x5a4:0x5a8].hex() == '94ae7a00', 'not Pandora 2.00'
at = [m.start() for m in re.finditer(re.escape(JUMP), rom[0x1B1E:END])]; assert len(at) == 1, at
assert any(rom[END-4:END]) and not any(rom[END:END+len(code)]), 'not the ADFS-fix ROM'
x = bytearray(rom); j = 0x1B1E + at[0]; x[j+2:j+6] = (0xC0F00000 | END).to_bytes(4, 'big'); x[END:END+len(code)] = code
out.write_bytes(x); print(f'{len(code)} bytes at {0xF00000+END:X}; jump at {0xF00000+j:X} redirected')
