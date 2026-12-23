# How to run Acorn's Modula-2 compiler

This compiles, links and runs a program with Acorn's 1985 Modula-2 compiler, `m2c`, under Panos 1.40.

Every command here was run in the [Beebium](https://github.com/rob-smallshire/beebium) 0.28.1 emulator, with a Model B+, a 32016 second processor, ADFS 1.40 and a hard disc. None has been tried on real hardware.

## What you need

- Panos 1.40, working from a hard disc.
- The compiler and its library, from [Acorn's Modula-2 discs on Graham Toal's site](https://gtoal.com/acorn/panos/Modula2/). Toal used to work at Acorn. The disc images there are identical to the ones used here.

The commands below expect this layout on the hard disc:

| Directory | Holds |
|---|---|
| `$.PanosLib` | Panos's own programs, including `link` |
| `$.M2.New` | The compiler `m2c` and the linker's front end `m2l` |
| `$.M2.New.Library` | The Modula-2 library |
| `$.M2.New.PanosLib` | The Modula-2 definitions of Panos's own procedures |
| `$.HowTo` | Your programs |

On those discs, `m2c` is on Disc 9, `m2l` on Disc 5 and both libraries on Disc 7. Disc 11 has an older `m2c` and `m2l`, which were not tested. Discs 9 and 11 hold all of one side and then all of the other, so if their files look scrambled, set your disc tool to read the sides in sequence (`acorndw --sides=sequential`).

If your layout is different, change the paths in step 1.

## 1. Set up

Do this each time you start Panos. `->` is Panos's prompt, so don't type it.

```
-> set date 17-Feb-86 11:00
-> set var m2$Path "|adfs::0.$.M2.New.Library|adfs::0.$.M2.New.PanosLib"
-> .set CLI$Path "adfs:$.PanosLib, adfs:$.M2.New, @"
-> .newcommand
-> set dir adfs::0.$.HowTo
```

- **Set the date first.** Without one the compiler crashes. Panos 1.40 accepts no year after 1999.
- `m2$Path` is where the compiler looks for library modules. Directories are separated by `|`, and the empty one at the start is the current directory.
- `CLI$Path` is where Panos looks for programs, so that `m2c` works from anywhere. Here the separator is a comma, and `@` is the current directory.
- `.newcommand` makes Panos use the new `CLI$Path`.

To save typing, put the middle three in a file called `m2setup-cmd`, with `$ ` in front of each:

```
$ set var m2$Path "|adfs::0.$.M2.New.Library|adfs::0.$.M2.New.PanosLib"
$ .set CLI$Path "adfs:$.PanosLib, adfs:$.M2.New, @"
$ .newcommand
```

Then, after setting the date and directory, type `m2setup`.

## 2. Write a program

Save this as `Hello-mod`. Panos keeps it on the ADFS disc as `Hello`, in a directory called `_mod`.

```modula-2
MODULE Hello;
FROM WriteF IMPORT WriteF0;
FROM SysStreams IMPORT sysOut;
BEGIN
  WriteF0(sysOut, "Hello from Modula-2 under Panos\n");
END Hello.
```

## 3. Compile, link and run it

```
-> m2c Hello
-> m2l Hello
-> Hello
Hello from Modula-2 under Panos
```

- Give the module's name without `-mod`.
- `m2c` prints nothing if all is well.
- **`m2l` ends with "Undefined instruction trap" and a list of registers.** In these tests it had already written the program, `Hello-rif`, which ran correctly. The cause isn't known.

A mistake in the program looks like this:

```
"Broken-mod", line 5:  identifier 'm' not declared
```

## Programs with more than one module

A module that others import has two files. This is `Squares-def`:

```modula-2
DEFINITION MODULE Squares;
EXPORT QUALIFIED Square;

PROCEDURE Square(n: CARDINAL): CARDINAL;

END Squares.
```

This is `Squares-mod`:

```modula-2
IMPLEMENTATION MODULE Squares;

PROCEDURE Square(n: CARDINAL): CARDINAL;
BEGIN
  RETURN n * n;
END Square;

END Squares.
```

And this is `Table-mod`, which uses it:

```modula-2
MODULE Table;
FROM WriteF IMPORT WriteF2;
FROM SysStreams IMPORT sysOut;
FROM Squares IMPORT Square;
VAR i: CARDINAL;
BEGIN
  FOR i := 1 TO 5 DO
    WriteF2(sysOut, "%U squared is %U\n", i, Square(i));
  END;
END Table.
```

Compile the definition first, with `-def`. Link only the main module: `m2l` finds the rest.

```
-> m2c Squares -def
-> m2c Squares
-> m2c Table
-> m2l Table
-> Table
1 squared is 1
2 squared is 4
3 squared is 9
4 squared is 16
5 squared is 25
```

## Linking without m2l

`m2l` also writes a list of the files to link, `Table-lnk`. While the list of modules stays the same, you can skip `m2l` and its crash, and give that file to the linker:

```
-> link -via Table -image Table
```

## Useful options

`m2c -help` and `m2l -help` list them all.

| Command | Does |
|---|---|
| `m2c Hello -verbose` | Shows which library files the compiler found |
| `m2c Hello -switches "$P-,$T-"` | Turns off two of the compiler's defaults: `$T` is the range checks on arrays and `CASE`, `$P` passes constant arrays by reference |
| `m2l Hello -verbose` | Shows what the linker's front end is doing |

## If it goes wrong

| Message | Likely cause |
|---|---|
| `Please set system date correctly`, then a trap | The date isn't set |
| `m2c not found` | `CLI$Path` is wrong, or `.newcommand` was missed |
| `module Hello not found` | You are in the wrong directory, or the file isn't called `Hello-mod` |
| `unable to open key file for Hello` | `Hello` hasn't been compiled |

For a larger example, see [Building Panos 0.12](panos-build.md).
