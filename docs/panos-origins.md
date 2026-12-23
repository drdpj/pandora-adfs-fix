# Where and how was Panos developed?

## Short answer

**Which system did Acorn's VAX run?** Berkeley Unix 4.2, not VMS. *Confidence: high.* An Acorn brochure, papers from the machine itself and a former user all say so. VMS-style file names do appear in the C and Pascal libraries sold with Panos 1.4, but those came from an outside supplier, Lattice Logic.

**Was Panos written or cross-compiled on that VAX?**

- **Late 1984: no, it was built on Acorn's own hardware.** The Panos 0.12 build scripts run the compiler, assembler and linker from a BBC Micro filing system. *Confidence: high for October to December 1984.*
- **Before October 1984: not settled.** Nothing found says where the first modules, from May 1984, were edited or compiled.
- **The compiler came from the VAX.** Panos was written in Mick Jordan's Modula-2, which reached the 32016 by way of a VAX version. That version ran under Unix. *Confidence: high.*

**Was the design modelled on VMS?** Not settled. No document or recollection found names any model. The VMS resemblance is real but partial. The command-argument syntax looks like that of BCPL and TRIPOS, and the source calls global strings "environment variables". A mixture of influences fits best, but that is an interpretation. *Confidence: low.*

## How to read the references

- **Disc4** to **Disc12** are the `.ADF` images in the `Modula-2` folder of a private archive of Panos software. It is not in this repository. Paths are those on the disc, and numbers after a colon are line numbers.
- Disc4 holds the Panos 0.12 source.
- **Toal archive** means <https://gtoal.com/acorn/panos/gtoal/>, files put online by Graham Toal, who worked at Acorn.

## 1. What the source and period documents show

### Panos 0.12 was built on a BBC Micro with a 32016

| Evidence | Where |
|---|---|
| The build scripts mix BBC commands (`*dir $.Panos.Lib`, `*spool makelog`) with `m2c`, `asm` and `link` | Disc4 `$.Panos.Make.all`:15-29, `asmall`, `relpanos`:1-9 |
| Dated versions of these scripts run from 3 October to 6 December 1984 | `Make.compact`:16, `Make.all`:16 |
| The backup script copies the source between BBC discs, not from a host | `Make.backup`, `Make.copy` |
| 32016 versions of `m2c`, `m2l`, `asm` and `Link` were kept with the source | Disc11 |
| The 32016 compiler needed "a minimum of 640Kb in which to run", so it already ran on the 32016 by August 1984 | Lee Smith memo, 16 August 1984, [Toal archive, `text-lee`](https://gtoal.com/acorn/panos/gtoal/docs/style/text-lee):73 |

The source has no Unix paths, VMS file names, revision-control headers, or mention of a VAX, VMS, Unix or TRIPOS.

### The Modula-2 compiler and library came from Unix

This is about the tools and library, **not Panos itself**.

| Evidence | Where |
|---|---|
| "MJ's VAX/Unix Modula2 compiler", contrasted with a separate VMS one from Darmstadt | `text-lee`:159 |
| "The present VAX and 3206 [sic] compilers developed by Mick Jordan" | `text-lee`:68 |
| Unix revision-control paths such as `/util/m2/ns16k/lib/RCS/M2Files.mod,v`, dated June to August 1985. `ns16k` is the 32016 family | Disc7 `$.Library._mod.M2Files`:12, and 22 other files on Disc7 and Disc8 |
| "Unix version", in a module dated 23 September 1984 | Disc10 `$.m2.Library._mod.UtilError`:7 |
| Maths routines "transcribed from the VAX C versions" | Disc10 `$.m2.Library._mod.MathLib`:10 |
| "c.f. Tripos 68k version", so the library also had a TRIPOS version | Disc10 `$.m2.Library._mod.OSStorage`:9 |

A few of these library modules are inside Panos. `String`, `Fields`, `TrapHandler` and `SYSTEMTYPES` are headed "Cambridge University Computer Laboratory" (Disc4 `$.Panos.Lib`). The `SYSTEM` stub is headed "Acorn Computer", with the date in Unix style: `Wed Mar 21 11:53:33 1984`.

Tabs show the same split. In the Panos 0.12 tree, only `Fields` and `SYSTEM` contain tabs, and both come from Jordan's library.

### Acorn's VAX ran 4.2BSD

| Evidence | Where |
|---|---|
| "DEC VAX 11/750 (without FPA) under UNIX 4.2 bsd", used for in-house speed tests | [Acorn Cambridge Workstation brochure](https://chrisacorns.computinghistory.org.uk/docs/Acorn/Misc/Acorn_ACW.pdf), about 1985 |
| A user's login settings, including `SHELL=/bin/csh` and `M2UNIX=BSD4.2` | [Toal archive, `environ.txt`](https://gtoal.com/acorn/panos/gtoal/environ.txt):2, 11 |
| A list of terminal lines: mostly BBC Micros, plus some 32016 machines | [Toal archive, `ttywhere`](https://gtoal.com/acorn/panos/gtoal/docs/ttywhere) |
| A 32016 compiler directory on the VAX, `/m2/OLD/ns16k/util/m2c/XCC`. `XCC` may mean "cross-compiler", but that is a guess | [Toal archive, `ZZZlog`](https://gtoal.com/acorn/panos/gtoal/docs/ZZZlog) |
| A plan for the later ARM project: write first on "VAX/UNIX", then move to the 32016 "on account of exhaustion of VAX cpu cycles" | [Toal archive, `text-jeff`](https://gtoal.com/acorn/panos/gtoal/docs/style/text-jeff):88-90 |

The last row shows how Acorn worked, but concerns a different project.

### VMS-style names in the C and Pascal libraries

This is about products supplied for Panos, **not Panos itself**. It is the only sign of VMS on the discs.

| Evidence | Where |
|---|---|
| 38 names such as `D1:[IMPRTL.PANOS.SOURCE.IO]COMPLIN.IMP;1`, marked "Lattice Logic IMP" | Panos 1.4 Disc 4, Pascal library |
| 71 module headers with names such as `D2:[C.RTL.PANOS]ASSERT.C;2`, marked "Lattice Logic C" or "Lattice Logic IMP" | Panos 1.4 Disc 5, C library |
| Similar names starting `SIA1:[IMPRTL.PANOS...` inside three demonstration programs | Panos 1.4 Disc 7 |
| "produced for Acorn by Lattice Logic Ltd." | Panos 1.4 Disc 4, Pascal compiler |

The device, bracketed directory and version number are the VMS form. So these libraries were probably compiled on a VMS machine, most likely Lattice Logic's own. Whose machine it was is not stated. An Edinburgh archive separately holds a [1986 "Lattice Imp" compiler for VAX/VMS](https://history.dcs.ed.ac.uk/archive/languages/imp77-tmp/vax-vms/imp-vax-vms-10-2/). The `PANOS` directory held the versions of the library for Panos, not the Panos source.

### Who wrote what, and when

Dates are the earliest entry in each module's history, in Disc4 `$.Panos.mod`.

| Person | Modules | First date |
|---|---|---|
| David (D. R.) Lamkin | `IO`, `IOSupport` | 16 and 23 May 1984 |
| | `GlobalString`, `Utils` | 20 and 24 June 1984 |
| | `Random`, `TimeAndDate`, `Convert` | 3 to 11 July 1984 |
| | `File` | 8 August 1984 |
| Keith Rautenbach (KDR) | `DecodeArg` | 20 July 1984 |
| | `Command`, `Panos`, `Error`, `Program`, `Versions`, `BBC`, `LinkTable` | August 1984 |
| J. C. (John) Moore (JCM) | `Store`, `Handler` | August 1984 |
| Mark Taunton (MT) | `Loader`, from a first version by Rautenbach | August 1984 |
| Mick Jordan | Modula-2 library modules, and the compiler | from March 1984 |

A specification existed alongside the code. `Store`:10 mentions changes to match "the specification(Panos PRM)" in August 1984. Acorn's language calling standard has a first draft dated 26 April 1984 ([Technical Reference Manual](https://chrisacorns.computinghistory.org.uk/docs/Acorn/Sci/AcornScientific_PanosTRM.pdf), first part, page i).

### What Acorn said about the design

The [Guide to Operations](https://chrisacorns.computinghistory.org.uk/docs/Acorn/Sci/AcornScientific_GuideToOperations.pdf), section 1.2, lists the objectives. The first is "to provide minicomputer user facilities". It does not name a minicomputer or an operating system.

## 2. What people have said

- **Bruce Cockburn**, an Acorn employee, 1991: Jordan ported the compiler from the original ETH one "via a VAX implementation", and "It was this compiler that Panos was written in". He does not say where Panos was compiled. [Usenet repost, 1993](https://www.chiark.greenend.org.uk/~theom/riscos/docs/Modula2ARX.txt)
- **Graham Toal**, formerly of Acorn's VLSI group, 2023: the VAX ran "4.2 BSD from BSDI", and most programming on it was in Modula-2. He remembers only one VAX in Cambridge. He describes chip-design work on it and does not mention Panos being developed there. [StarDot thread](https://stardot.org.uk/forums/viewtopic.php?t=26743)
  - "BSDI" must be a slip, because that company was [founded in 1991](https://en.wikipedia.org/wiki/Berkeley_Software_Design). The 4.2BSD part matches the documents above.
- **Jim Mitchell**, of Acorn Research Centre: "We had one VAX 11/750". This is quoted second-hand on [page 2 of the same thread](https://stardot.org.uk/forums/viewtopic.php?t=26743&start=30). The original interview was not found.
- **Lawrence Mazlack's survey**, 1986: lists a Cambridge University Modula-2 compiler for "VAX/UNIX4.2BSD", also cross-compiled for the 68000. It does not mention Acorn or Jordan. [net.cse post](https://groups.google.com/g/net.cse/c/k__zqgMJxBs)
- **The name**: one Usenet poster said Panos was named after a restaurant owner, and another doubted it. Neither story bears on the design. [1994 thread](https://groups.google.com/g/comp.sys.acorn/c/MjluDgJBTtI)

## 3. What is only resemblance

None of this shows what the authors had in mind.

| Panos feature | Resembles | Differs |
|---|---|---|
| Error codes with facility numbers | VMS condition values, which also carry a facility number | Panos records two facilities, the one that detected the error and the one called |
| Condition handlers, `Signal` and `Unwind` | VMS, which uses the same terms | A Panos handler belongs to a module. A VMS handler belongs to a [procedure's stack frame](https://docs.vmssoftware.com/vsi-openvms-calling-standard/) |
| Names such as `SYS$Time` and `CLI$Path` | VMS naming | The source titles the module "Environment Variable Management" (`GlobalStri`:4), which is the Unix term |
| Command files whose lines start with `$` | VMS command files | Built-in commands start with a dot, as in `.set` |
| Argument patterns such as `FILE/E/4 As/1 Force/S` and `TO=OUTput/K` | The BCPL `rdargs` function, with the same `/A`, `/K`, `/S` and `=` ([BCPL manual](https://www.cl.cam.ac.uk/~mr10/bcplman.pdf), section 3.3) | Panos adds more options, and `/P` means something else |
| One procedure library for all languages | VMS | The idea is not unique to VMS |

Two cautions:

- The BCPL manual is a modern edition by Martin Richards, who also led TRIPOS. That TRIPOS used the same syntax in 1984 is likely, but was not checked in a manual of the time.
- The VMS details come from search extracts of current manuals, not a 1984 edition.

Cambridge links make a TRIPOS influence plausible: some Panos library code came from the Computer Laboratory, where TRIPOS was written. That is circumstantial.

## 4. Searched without result

- **Panos 1.4 program file**: no VAX, VMS, Unix or TRIPOS, no host paths, and no authors' names.
- **All disc images**, including the seven 1.4 discs, compilers, linkers and the Pandora ROMs: nothing says Panos was built on a VAX or modelled on another system. The only VMS file names are the Lattice Logic ones in section 1, and no VMS build scripts were found. Other VAX and Unix mentions are in unrelated ported programs, such as Kermit, Spice, Reduce, DVI2PS and Adventure.
- **Chance matches rejected**: `DEC` as the Modula-2 decrement procedure, "Dec" in dates, `dec` directories, and "logical" for "Logica".
- **[acorn-32016-notes](https://github.com/rob-smallshire/acorn-32016-notes) and [ns32000-guide](https://github.com/rob-smallshire/ns32000-guide)**: nothing about the VAX, TRIPOS or the authors.
- **Manuals**: text searches of the Programmer's Reference Manual, Guide to Operations and Technical Reference Manual found no mention of VAX, VMS, Unix or TRIPOS. These are scans with imperfect text, so a mention could have been missed.
- **Web**: no interview or article by Rautenbach, Lamkin, Moore or Taunton, and no account of how Panos was designed.

## 5. What would settle it

1. **The authors.** Rautenbach, Lamkin, Moore or Taunton could answer both questions directly.
2. **The 1984 Panos specification**, or an earlier draft of the reference manual, which may name its influences.
3. **Panos source from before October 1984**, which might show the first build method.
4. **The rest of the Toal archive.** Only its notes, letters, diary and Modula-2 folders were searched, not all of it.
