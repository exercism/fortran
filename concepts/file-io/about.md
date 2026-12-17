# About

Fortran reads and writes files with the same `read` and `write` statements that the [String Formatting concept][concept-string-formatting] uses with strings, which Fortran calls *internal files*.
For a file on disk, an *external file*, the first argument is a *unit* instead: an integer that stands for a file connected with `open`.

## Units

A unit is a number that names a connection to a file.
Three units are connected before the program starts:

| Name in `iso_fortran_env` | Connected to     | Usually |
| ------------------------- | ---------------- | ------- |
| `input_unit`              | standard input   | 5       |
| `output_unit`             | standard output  | 6       |
| `error_unit`              | standard error   | 0       |

`print` writes to `output_unit`, and `*` as a unit means standard input or output: `write(*, '(a)') "hello"` is the same as `print '(a)', "hello"`.
The names come from the intrinsic module `iso_fortran_env`, as in the [Kinds concept][concept-kinds]; the numbers are up to the compiler.

```fortran
use, intrinsic :: iso_fortran_env, only: error_unit

write(error_unit, '(a)') "Warning: no scores found"
```

## Opening a file

`open` connects a file to a unit.
Older code chooses a unit number itself, such as `open(unit=10, file="data.txt")`, and must take care not to use one that is already connected.
Since Fortran 2008, `newunit=` asks the compiler for a free unit, and stores it in an `integer` variable:

```fortran
integer :: unit

open(newunit=unit, file="scores.txt", status="replace", action="write")
```

The number is only a label: GFortran's are negative, such as `-10`, so that they never clash with numbers chosen by hand.

`open` takes these keyword arguments, among others:

| Keyword    | Values                                                                                               |
| ---------- | ---------------------------------------------------------------------------------------------------- |
| `file`     | the name of the file                                                                                 |
| `status`   | `"old"` (must exist), `"new"` (must not exist), `"replace"`, `"scratch"` or `"unknown"` (the default) |
| `action`   | `"read"`, `"write"` or `"readwrite"`                                                                 |
| `position` | `"asis"` (the default), `"rewind"` (at the start) or `"append"` (at the end)                         |
| `access`   | `"sequential"` (the default), `"stream"` or `"direct"`                                               |
| `form`     | `"formatted"` (text, the default for sequential access) or `"unformatted"` (binary)                  |
| `iostat`   | an `integer` variable, set to `0` on success                                                         |
| `iomsg`    | a `character` variable, set to a message on failure                                                  |

`status="replace"` creates a new, empty file, replacing any file of that name.
`status="scratch"` opens a temporary file with no name, which is deleted when it is closed: it takes no `file=`.

The default `action` depends on the compiler, and is usually `"readwrite"`.
Giving `action` documents what the program does with the file, and turns a mistake into an error, such as `Cannot write to file opened for READ`.

## Closing a file

`close(unit)` disconnects the file, and writes out anything still waiting in a buffer.
All files are closed when the program ends normally, but close each one as soon as you have finished with it: the number of open files is limited, and another program may be waiting to read it.

`close(unit, status="delete")` also deletes the file.

## Writing

Each `write` statement writes one or more *records*, which in a text file are lines:

```fortran
write(unit, '(a)') "Alice 42"
write(unit, '(a, 1x, i0)') "Bob", 7
write(unit, '(i0)') [1, 2, 3]
```

The format is reused for each value of an array, starting a new line each time it runs out, so the last statement writes three lines.
The file now holds:

```text
Alice 42
Bob 7
1
2
3
```

With `*` as the format, *list-directed* output, the compiler chooses the layout: it starts each line with a blank, and pads numbers to a wide field.
`write(unit, *) "Carol", 15` writes ` Carol          15` with GFortran.
That suits quick output for people to read, but a format string gives a file that other programs can rely on.

`advance="no"` leaves the line unfinished, so that the next `write` continues it:

```fortran
write(unit, '(a)', advance="no") "Total: "
write(unit, '(i0)') 64
! the line is "Total: 64"
```

`flush(unit)` makes sure that everything written so far has reached the file, while it stays open.

## Reading

Each `read` statement reads one or more records, starting at the next line:

```fortran
character(len=100) :: line

read(unit, '(a)') line
```

`'(a)'` reads the whole line, padded with blanks to the length of the variable.
If the line is longer than the variable, the end of it is lost without warning.

A *list-directed* `read`, with `*` as the format, splits the input at blanks, commas and line ends, and converts each part to the type of its variable:

```fortran
character(len=20) :: name
integer :: score

read(unit, *) name, score   ! "Alice 42" => name = "Alice", score = 42
```

A list-directed `read` of a string stops at the first blank or comma, unless the text is in quotes; and it continues onto the next lines if a line has too few values.
A `/` outside quotes ends the `read`, and leaves the remaining variables as they were, so read dates and file paths with `'(a)'` instead.
For text with a known layout, a format with field widths is more precise: `read(unit, '(a5, i3)') name, score` reads 5 characters, then 3.

`read(unit, *)`, with nothing to read, skips a line.

### Lines of unknown length

A line longer than the variable is cut short.
To read a whole line of any length, read it in pieces with `advance="no"`, which leaves the rest of the line for the next `read`, and `size=`, which stores how many characters were read:

```fortran
character(len=:), allocatable :: whole_line
character(len=80) :: piece
integer :: n_read

whole_line = ""
do
  read(unit, '(a)', advance="no", iostat=io_status, size=n_read) piece
  whole_line = whole_line // piece(:n_read)
  if (io_status /= 0) exit
end do
! is_iostat_eor(io_status) is .true. at the end of a line, and is_iostat_end(io_status) at the end of the file
```

## Errors and the end of the file

Without `iostat=`, a failed `open`, `read` or `write` stops the program with a message:

```text
At line 8 of file scores.f90
Fortran runtime error: End of file
```

With `iostat=`, the program carries on, and the variable is set:

- to `0` on success;
- to a positive, compiler-dependent number on an error, such as a missing file, or text where a number should be;
- to a negative number at the end of a file, or at the end of a line in a `read` with `advance="no"`.

The intrinsic functions `is_iostat_end` and `is_iostat_eor` test for those two negative values.
`iso_fortran_env` also names them, `iostat_end` and `iostat_eor`.
With `iomsg=`, a `character` variable gets a message for the error, such as `Cannot open file 'missing.txt': No such file or directory`.

A loop that reads to the end of a file should stop at any non-zero `iostat`, not only at the end of the file: after an error, the position in the file is undefined, and the next `read` may fail again, or read from the wrong place.

```fortran
n_lines = 0
do
  read(unit, '(a)', iostat=io_status) line
  if (io_status /= 0) exit
  n_lines = n_lines + 1
end do
if (.not. is_iostat_end(io_status)) then
  ! a read failed before the end of the file
end if
```

The [Errors concept][concept-errors] describes `iostat`, `iomsg`, and other ways of handling errors.

## Moving around a file

A sequential file is read from start to end, but two statements move back:

- `rewind(unit)` goes back to the start of the file;
- `backspace(unit)` goes back one record, so that the next `read` reads the same line again.

## Asking about a file: `inquire`

`inquire` asks about a file, by name, or about a unit:

```fortran
logical :: found, connected
integer :: bytes

inquire(file="scores.txt", exist=found)       ! found => .true. if the file exists
inquire(file="scores.txt", size=bytes)        ! bytes => the size in bytes, or -1 if unknown
inquire(unit=unit, opened=connected)          ! connected => .true. if the unit is connected
```

Checking `exist` before an `open` with `status="old"` gives a clearer message than the error, but the file may still disappear in between: for safety, use `iostat` on the `open` as well.

## Binary files

`form="unformatted"` writes values in the computer's internal form, without converting them to text.
It is faster and smaller, and exact for reals, but the file can only be read back by a program, usually on the same kind of computer, and with the same compiler.
A sequential unformatted file also stores the length of each record, in a compiler-dependent way.
`access="stream"`, from Fortran 2003, reads and writes bytes with no record structure, as C does, which suits files in formats set by other programs.

## Further reading

- [Fortran-lang: File Input/Output][ref-fortran-file-io]
- [GNU Fortran: ISO_FORTRAN_ENV][ref-gfortran-iso-fortran-env]
- [GNU Fortran: IS_IOSTAT_END][ref-gfortran-is-iostat-end]

[concept-errors]: https://exercism.org/tracks/fortran/concepts/errors
[concept-kinds]: https://exercism.org/tracks/fortran/concepts/kinds
[concept-string-formatting]: https://exercism.org/tracks/fortran/concepts/string-formatting
[ref-fortran-file-io]: https://fortran-lang.org/learn/best_practices/file_io/
[ref-gfortran-is-iostat-end]: https://gcc.gnu.org/onlinedocs/gfortran/IS_005fIOSTAT_005fEND.html
[ref-gfortran-iso-fortran-env]: https://gcc.gnu.org/onlinedocs/gfortran/ISO_005fFORTRAN_005fENV.html
