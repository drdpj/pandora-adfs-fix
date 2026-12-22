# Building Panos 0.12 in Beebium

Beebium 0.28.1 runs Panos 1.40 from a hard disc image, and Acorn's own tools run under it.

| Step | Tool | Result |
|---|---|---|
| Definition modules | `m2c` (1985) | all compile |
| 28 implementation modules | `m2c` (1985) | all compile, no errors |
| Assembler modules | `Asm32` (1986) | all assemble |
| Link | `Link` (1986) | `RelPanos-rif`, 78,308 bytes |

**The linked image has not been started.** Neither Acorn's source nor the disc image is in this repository.

## Changes needed

- Files are laid out as `_mod`, `_def`, `_asm`, as the 1985 compiler expects.
- Two `GET` lines name their files the Panos way (`NIL-src`, `linkdata-src`).
- `SYSTEM` has an added `M2HANDLER`. The 1985 compiler refers to it and the 1984 source lacks it. It is a stub that only satisfies the linker: a real one is needed before exceptions can work.
- `SysDefer` is linked in normally. The 1984 linker used it to defer the image's base and end addresses, so `LinkTable` will read both as 0 until that is done properly.

The 1984 compiler, assembler and linker are in `$.M2.Old` and have not been tried. They may avoid the last two changes.

## Commands

Run in Panos, in the directory that holds the source:

```
set var m2$Path "|"
m2c Store -def
m2c Store
Asm32 SYSTEM
link -via relpanos -image RelPanos -shortmap RelPanos
```

`m2c -def` compiles a definition module. The linker's file list is [relpanos-lnk](../panos-build/relpanos-lnk).

Set a date in the 1980s first: without a date the compiler crashes. `delete` with several patterns, and `m2l` after linking, end in an "Undefined instruction trap" with the original Pandora and ADFS 1.40 too.
