# What language was Acorn's Panos written in?

**Modula-2, with a small amount of 32016 assembler.**

Panos is Acorn's operating system for the 32016 second processor and the Cambridge Workstation. The conclusion rests on Panos's own source code, supported by Acorn's documentation, a 1985 review and the released binaries.

## 1. The source code

Location: `Modula-2/Disc4.ADF`, directory `$.Panos`, one of the [Modula-2 discs on Graham Toal's site](https://gtoal.com/acorn/panos/Modula2/).

The start-up module announces itself as `PANOS 32016 Version 0.12/02  (c) Acorn 1984`. Version strings in the files run into December 1984.

| Part | Directory | Non-blank lines, including comments |
|---|---|---|
| Modula-2 implementation modules | `mod`, `Lib.mod` | about 12,200 |
| Modula-2 definition modules | `def`, `Lib.def` | about 1,800 |
| 32016 assembler | `src`, `Lib.system` | about 1,600 |

- The Modula-2 covers files, I/O, the heap, the loader, the command line, argument decoding, errors and start-up.
- The assembler covers the exception handler (`dirtyhandl`), memory management unit access (`MMU`), link tables, start-up and Modula-2 machine support. `mod.DirtyHandl` and `mod.MMU` are stubs whose comments point to the assembler versions.
- The scripts in `Make` compile each module with `m2c` and link the results into `RelPanos` or `RamPanos`.
- Authors named in the module headers: Keith Rautenbach, D. R. (David) Lamkin, J. C. Moore (also "JCM") and Mark Taunton.

## 2. The released Panos 1.4

The source is earlier than the released system, so the two were compared. The binary is `PanData` (123,608 bytes) on Disc 1 of the 1.4 upgrade kit. It is identical to the copy on `Pan141.dsd`.

- **Shared text.** Distinctive strings from the 1984 source survive, including `Loader.Run fails - environment inconsistent`, `Loader.PopEnvironment fails`, `CurrentHeapEnd` and the `CLI$...` variable names.
- **Compiled-code pattern.** The byte pattern for an EXIT instruction followed by a return occurs 963 times in `PanData` (7.98 per KB). In four of Acorn's own Modula-2 tools it occurs at 7.38 (`m2c`), 7.66 (the older `m2c`), 8.33 (`m2l`) and 9.66 (`m2dep`) per KB. It does not occur at all in the BCPL-based `Asm32`. This is a heuristic, not a disassembly.

No source for 1.4 itself was found.

## 3. Published sources

- **Acorn, Technical Reference Manual for Panos**, provisional issue, 11 June 1986, p. 46: the Panos standard procedures "are written in Modula-2". The copy read is a 2007 OCR and reformatting.
  <https://chrisacorns.computinghistory.org.uk/docs/Acorn/Sci/AcornScientific_PanosTRM.pdf>
- **Review of the 32016 Co-Processor**, October 1985, apparently *Practical Computing*: says Acorn commissioned Panos and that it was written in Modula-2.
  <https://chrisacorns.computinghistory.org.uk/docs/Mags/PC/PC_Oct85_32016.pdf>
- **Wikipedia** also says Modula-2, but gives no citation.
  <https://en.wikipedia.org/wiki/Panos_(operating_system)>

The same review mentions a system largely coded in BCPL. That passage is about Cambridge Lisp, not Panos.

## 4. Related software

| Component | Language | Basis |
|---|---|---|
| Panos editor | Modula-2 | Source on `SysEdSrc.ADF`; Modula-2 error text in the binary |
| Configure and file utilities | Modula-2 | Modula-2 error text in the binaries |
| 32016 assembler (`Asm32`) | BCPL, at least partly | BCPL library names in the binary |
| Pandora ROM 2.00 | Probably assembler | None of the compiled-code pattern in 32 KB; no source found |
| Linker | Not determined | No clear marker found |

## 5. Limits

- The source is version 0.12, not a released version.
- All 28 implementation modules of the 1984 source compile with Acorn's 1985 Modula-2 compiler, and link with the assembler modules into a 78 KB image (see `panos-build.md`). That image has not been run, or compared with a released binary.
- Modula-2 discs 9 and 11 must be read with sequential sides (`acorndw --sides=sequential`). Acorn Disk Wrangler 1.11.1 assumes interleaved for these two, which scrambles the files. The figures above use the correct order.

## How the discs were read

Acorn Disk Wrangler 1.11.1 read the sector images. It did not recognise the kit's HFEv3 files, so those were first converted to `.dsd` with a purpose-written FM decoder. All 1,600 sectors on each of the seven discs passed their CRC checks.
