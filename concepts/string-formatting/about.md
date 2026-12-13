# About

Fortran has no operator that joins a string and a number, and no function such as `str` in Python or `toString` in Java and JavaScript.
Instead, a number is turned into text by *writing* it into a string, with the same `write` statement that writes to the screen or to a file.
A *format string* says how each value should look.

## Writing to a string

A `write` statement whose first argument is a `character` variable writes into that variable.
The variable is called an *internal file*, since `write` treats it like a file that holds one line:

```fortran
character(len=20) :: buffer

write(buffer, '(i0)') 42
buffer          ! => "42                  "
trim(buffer)    ! => "42"
```

The second argument, `'(i0)'`, is the format string, and the values to write come after the closing parenthesis.

The variable keeps its length, as described in the [Strings concept][concept-strings], so the text is padded with blanks at the end.
`trim` removes them.

The variable must be long enough for the whole text.
If it is too short, the program stops with a runtime error, such as GFortran's `End of record`, not a compile error.
Choose a length with room to spare.

A deferred-length variable, `character(len=:), allocatable`, does not grow to fit what is written into it.
Before the `write`, it must already have a value of a suitable length, such as `repeat(" ", 20)` from the [Strings concept][concept-strings], or the program stops with an error.
A fixed-length variable is simpler.

### A function that formats a value

A function that returns formatted text usually writes into a fixed-length local variable, then returns it trimmed, with a deferred length:

```fortran
function to_text(n) result(text)
  integer, intent(in) :: n
  character(len=:), allocatable :: text
  character(len=20) :: buffer

  write(buffer, '(i0)') n
  text = trim(buffer)
end function to_text

! "Room " // to_text(12)   ! => "Room 12"
```

## Format strings

A format string is a list of *edit descriptors*, between parentheses and separated by commas.
Each descriptor that formats a value takes the next value from the list in the `write` statement:

```fortran
write(buffer, '(a, i0, a)') "I am ", 42, " years old"
trim(buffer)   ! => "I am 42 years old"
```

The format string is an ordinary string, so it is usually written with single quotes, which leaves double quotes free for any text inside it.
Text in quotes inside the format is written as it stands:

```fortran
write(buffer, '("Table ", i0)') 5
trim(buffer)   ! => "Table 5"
```

A format used more than once can be a named constant:

```fortran
character(len=*), parameter :: score_format = '(a, ": ", i0)'

write(buffer, score_format) "score", 17
trim(buffer)   ! => "score: 17"
```

Format descriptors are not case-sensitive: `I0` and `i0` are the same.

## Edit descriptors

In this table, `w` is the width of the field, the number of characters it takes up, and `d` and `m` are numbers of digits:

| Descriptor | Writes                                                      | Example            |
| ---------- | ----------------------------------------------------------- | ------------------ |
| `a`        | a string, at its own length                                 | `a`                |
| `aw`       | a string, in a field `w` characters wide                    | `a10`              |
| `iw`       | an integer, right-aligned in a field `w` characters wide    | `i5`               |
| `i0`       | an integer, with no extra blanks                            | `i0`               |
| `iw.m`     | an integer, with at least `m` digits, adding leading zeros  | `i3.3`             |
| `fw.d`     | a floating-point number, with `d` digits after the point    | `f8.2`             |
| `f0.d`     | the same, with no extra blanks                              | `f0.1`             |
| `nx`       | `n` blanks                                                  | `2x`               |
| `"text"`   | the text itself                                             | `", "`             |

### Strings: `a`

`a` writes a string at its own length, blanks at the end included, so trim a fixed-length variable first:

```fortran
character(len=10) :: name

name = "Ada"
write(buffer, '(a, a)') name, "!"         ! => "Ada       !"
write(buffer, '(a, a)') trim(name), "!"   ! => "Ada!"
```

With a width, as in `a5`, a shorter string is padded with blanks on the left, and a longer one is cut short, keeping its first characters:

```fortran
write(buffer, '(a5, "|")') "ab"       ! => "   ab|"
write(buffer, '(a3, "|")') "abcdef"   ! => "abc|"
```

### Integers: `i`

`iw` writes an integer at the right of a field `w` characters wide, with blanks on the left.
This lines up the numbers in a column, but it is rarely what is wanted inside a sentence.
`i0` writes the integer with no blanks at all:

```fortran
write(buffer, '(i5)') 42    ! => "   42"
write(buffer, '(i0)') 42    ! => "42"
write(buffer, '(i0)') -5    ! => "-5"
```

`iw.m` writes at least `m` digits, adding zeros at the left, as `%03d` does in C and Go:

```fortran
write(buffer, '(i3.3)') 7      ! => "007"
write(buffer, '(i3.3)') 42     ! => "042"
write(buffer, '(i0.3)') -7     ! => "-007"
```

If the number does not fit in its field, Fortran fills the field with asterisks instead of making it wider.
A minus sign needs a place of its own:

```fortran
write(buffer, '(i2)') 123      ! => "**"
write(buffer, '(i3.3)') 1234   ! => "***"
write(buffer, '(i3.3)') -7     ! => "***", since "-007" needs 4 places
```

`i0` and `i0.m` never overflow, since they take as many places as the number needs.

### Floating-point numbers: `f`

`fw.d` writes a number with `d` digits after the decimal point, at the right of a field `w` characters wide.
The width includes the sign and the decimal point.
`f0.d` uses as few places as possible:

```fortran
write(buffer, '(f6.2)') 3.14159d0    ! => "  3.14"
write(buffer, '(f0.1)') 23.47d0      ! => "23.5"
write(buffer, '(f0.1)') 100.0d0      ! => "100.0"
write(buffer, '(f4.1)') 123.4d0      ! => "****"
```

The number is rounded to `d` digits, not cut short.
Since most decimal fractions are stored only approximately, as the [Numbers concept][concept-numbers] explains, a number that looks exactly halfway between two results is often stored a little above or below halfway, and rounds accordingly:

```fortran
write(buffer, '(f0.2)') 1.005d0   ! => "1.00", since 1.005d0 is really 1.00499999...
```

For a number between -1 and 1, a zero before the decimal point is optional in the standard.
GFortran leaves it out with `f0.d`, but writes it when the field has room for it:

```fortran
write(buffer, '(f0.1)') 0.5d0   ! => ".5"
write(buffer, '(f3.1)') 0.5d0   ! => "0.5"
write(buffer, '(f4.1)') 0.5d0   ! => " 0.5"
```

Other compilers may differ.

For very large or very small numbers, `esw.d` writes the number in scientific notation, and `g0` lets the compiler choose a layout:

```fortran
write(buffer, '(es10.3)') 12345.678d0   ! => " 1.235E+04"
write(buffer, '(g0)') 1.5d0             ! => "1.5000000000000000"
```

### Blanks: `x`

`nx` writes `n` blanks:

```fortran
write(buffer, '(a, 2x, a)') "ab", "cd"   ! => "ab  cd"
```

## Repeating descriptors

A number before a descriptor repeats it, and a number before a group in parentheses repeats the group:

```fortran
write(buffer, '(3i3)') 1, 2, 3           ! => "  1  2  3"
write(buffer, '(3(i0, 1x))') 1, 2, 3     ! => "1 2 3 "
```

If the `write` has fewer values than the format has descriptors, writing stops at the first descriptor without a value:

```fortran
write(buffer, '(i0, 1x, i0)') 1   ! => "1"
```

If it has more values than descriptors, Fortran goes back to the start of the format and begins a new line, called a *record*.
A `character` variable holds only one record, so the program stops with a runtime error:

```fortran
write(buffer, '(i0)') 1, 2   ! error: "End of file" in GFortran
```

A `*` before a group, new in Fortran 2008, repeats it as often as there are values, on the same line:

```fortran
write(buffer, '(*(i0, 1x))') 1, 2, 3, 4   ! => "1 2 3 4 "
```

This is most useful for writing the values of an array, from the [Arrays concept][concept-arrays].

## List-directed output

A `*` in place of the format string lets the compiler choose the layout, as `print *` does:

```fortran
write(buffer, *) 42   ! => "          42"
```

The layout, with its leading blanks, differs between compilers.
For a `double precision` number, GFortran writes all 17 significant digits, as `print *` does, so `1.5d0` becomes `"   1.5000000000000000"`.
That does not fit in the 20 characters of `buffer`, so `write(buffer, *) 1.5d0` stops with a runtime error.
List-directed output is fine for a quick look at a value, but use a format string for text that must look a certain way.

## Printing with a format

The same format strings work when printing to the screen.
`print` takes the format in place of the `*`, and `write(*, ...)` writes to the screen.
In `write`, the first `*` stands for the screen, and the format comes second:

```fortran
print '(a, i0)', "Total: ", 12         ! prints Total: 12
write(*, '(a, f0.2)') "Price: ", 9.5d0  ! prints Price: 9.50
```

This track's exercises never ask you to print anything, but printing helps when you look for a bug.
The [File I/O concept][concept-file-io] shows how to write to a file.

## Reading numbers from a string

`read` works the other way round: it reads values from a string.
With `*` as the format, it accepts a number in any of the usual forms, with blanks around it:

```fortran
character(len=20) :: text
integer :: n
double precision :: x

text = "  17  "
read(text, *) n   ! n => 17

text = "3.25"
read(text, *) x   ! x => 3.25d0
```

The string must be a variable: `read("17", *) n` is a compile error.
A dummy argument, such as one declared `character(len=*), intent(in)`, is fine.

`*` reads up to the first blank or comma, so `"12 34"` gives `12`.
A format string reads a fixed number of characters instead: `read(text, '(i2)') n` reads only the first two characters of `text`.

If the string does not hold a number, such as `"abc"`, the program stops with a runtime error.
To handle that case, add `iostat=` with an `integer` variable: it is set to `0` if the `read` worked, and to some other value if it did not.

```fortran
integer :: status

text = "abc"
read(text, *, iostat=status) n   ! status => a value other than 0
```

The [Errors concept][concept-errors] explains `iostat` and other ways of reporting errors.

## Compared with other languages

Fortran's format strings do the job of `printf` in C, `Sprintf` in Go and f-strings in Python, but the descriptors are different:

| Fortran | C and Go | Python    | Example output |
| ------- | -------- | --------- | -------------- |
| `a`     | `%s`     | `{}`      | `Ada`          |
| `i0`    | `%d`     | `{}`      | `42`           |
| `i5`    | `%5d`    | `{:5d}`   | `   42`        |
| `i3.3`  | `%03d`   | `{:03d}`  | `007`          |
| `f0.1`  | `%.1f`   | `{:.1f}`  | `23.5`         |
| `f8.2`  | `%8.2f`  | `{:8.2f}` | `    3.14`     |

Some differences catch many programmers:

- A number that does not fit its field becomes asterisks, where C, Go and Python make the field wider.
- `i` needs a width: `'(i)'` is a compile error, so write `i0`.
- With `f0.d`, GFortran writes `0.5d0` as `.5`, where C, Go and Python write `0.5`.
- Unlike Python's f-strings, a Fortran format never contains the values themselves: they follow the format, as with `printf` in C and Go.

## Further reading

The Fortran standard defines many more descriptors and options than this page shows, for example for logical values, for signs and for rounding.
Intel's Fortran documentation describes them all, in its pages on [format specifications][web-intel-format-specifications] and [data edit descriptors][web-intel-data-edit-descriptors].
Some descriptors on those pages are extensions that only Intel's compiler accepts.

[concept-arrays]: https://exercism.org/tracks/fortran/concepts/arrays
[concept-errors]: https://exercism.org/tracks/fortran/concepts/errors
[concept-file-io]: https://exercism.org/tracks/fortran/concepts/file-io
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
[web-intel-data-edit-descriptors]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/forms-for-data-edit-descriptors.html
[web-intel-format-specifications]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/format-specifications.html
