# Introduction

Fortran reads and writes files with the same `read` and `write` statements that the [String Formatting concept][concept-string-formatting] uses with strings.
Instead of a `character` variable, their first argument is a *unit*: a number that stands for a file opened with `open`.

## Opening and closing a file

The `open` statement connects a file to a unit.
Each of its arguments is written with a keyword, as in `file="scores.txt"`, so they can come in any order.
With `newunit=`, `open` chooses an unused unit number itself, and stores it in an `integer` variable:

```fortran
integer :: unit

open(newunit=unit, file="scores.txt", status="replace", action="write")
! ... write to the file ...
close(unit)
```

The unit number is only a label: it may even be negative, as GFortran's are.

`status` says what to do with the file:

| `status`    | Meaning                                                    |
| ----------- | ---------------------------------------------------------- |
| `"old"`     | the file must already exist                                |
| `"new"`     | the file must not exist yet; `open` creates it             |
| `"replace"` | create the file, replacing any file of that name           |
| `"unknown"` | the default: up to the compiler; GFortran uses the file if it exists, and otherwise creates it |

`action` is `"read"`, `"write"` or `"readwrite"`, the default.
Giving it protects against mistakes: writing to a file opened with `action="read"` is an error.

`close` disconnects the file, and makes sure that everything written reaches it.
Close every file when you have finished with it.

## Writing

`write` sends a line to the file each time it runs, using a format string from the [String Formatting concept][concept-string-formatting]:

```fortran
write(unit, '(a)') "Alice 42"
write(unit, '(a, 1x, i0)') "Bob", 7
```

The file now holds two lines, `Alice 42` and `Bob 7`.

To add lines to the end of an existing file, rather than replacing it, open it with `position="append"`:

```fortran
open(newunit=unit, file="scores.txt", status="old", position="append", action="write")
```

## Reading

Open the file for reading first:

```fortran
open(newunit=unit, file="scores.txt", status="old", action="read")
```

`read` reads one line each time it runs, and goes on to the next line.
With the format `'(a)'`, it reads the whole line into a `character` variable, padded with blanks at the end, or cut short if the variable is too short:

```fortran
character(len=100) :: line

read(unit, '(a)') line   ! line => "Alice 42", then blanks
```

With `*` as the format, `read` splits the line at blanks and commas, and converts each part to the type of its variable.
Here, it reads the second line:

```fortran
character(len=20) :: name
integer :: score

read(unit, *) name, score   ! name => "Bob", score => 7
```

If a line has too few values, this form goes on to the next line to find the rest.

## Errors and the end of the file

When `open`, `read` or `write` fails, the program stops with an error, such as `Fortran runtime error: End of file`.
With `iostat=` and an `integer` variable, here called `io_status`, it carries on instead, and sets the variable:

- to `0` if the statement worked;
- to a positive number if there was an error, such as a missing file, or text where a number should be;
- to a negative number at the end of the file.

A loop from the [Loops concept][concept-loops] reads every line of a file, however many there are, and stops at the first non-zero `iostat`.
Here it counts the lines in an `integer` variable, `n_lines`:

```fortran
n_lines = 0
open(newunit=unit, file="scores.txt", status="old", action="read")
do
  read(unit, '(a)', iostat=io_status) line
  if (io_status /= 0) exit
  n_lines = n_lines + 1
end do
close(unit)
! n_lines => 2
```

After the loop, the intrinsic function `is_iostat_end(io_status)` tells whether it stopped at the end of the file, `.true.`, or because of an error, `.false.`.

`iomsg=`, with a `character` variable, also stores a message that describes the error:

```fortran
character(len=100) :: message

open(newunit=unit, file="missing.txt", status="old", iostat=io_status, iomsg=message)
! io_status => 2 with GFortran, and message => "Cannot open file 'missing.txt': No such file or directory"
```

## Asking about a file

The `inquire` statement asks about a file without opening it.
With `exist=` and a `logical` variable, it tells whether the file exists:

```fortran
logical :: found

inquire(file="scores.txt", exist=found)   ! found => .true.
```

[concept-loops]: https://exercism.org/tracks/fortran/concepts/loops
[concept-string-formatting]: https://exercism.org/tracks/fortran/concepts/string-formatting
