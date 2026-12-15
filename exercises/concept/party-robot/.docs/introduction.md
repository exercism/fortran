# Introduction

## String Formatting

### Writing to a string

Fortran has no operator that joins a string and a number.
Instead, a number is turned into text by *writing* it into a `character` variable, with a `write` statement:

```fortran
character(len=20) :: buffer

write(buffer, '(a, i0, a)') "I am ", 42, " years old"
trim(buffer)   ! => "I am 42 years old"
```

The first argument of `write` is the variable to write into.
The second is a *format string*, which says how each value should look.
The values to write come after the closing parenthesis.

The variable keeps its length, as described in the [Strings concept][concept-strings], so the text is padded with blanks at the end, and `trim` removes them.
The variable must be long enough for the whole text, or the program stops with a runtime error, which in GFortran is `End of record`.

### Format strings

A format string is a list of *edit descriptors*, between parentheses and separated by commas.
Each descriptor that formats a value takes the next value from the `write` statement.
In this table, `w` is the width of the field, the number of characters it takes up, `m` and `d` are numbers of digits, and `n` is a count:

| Descriptor | Writes                                                                          |
| ---------- | ------------------------------------------------------------------------------- |
| `a`        | a string, at its own length                                                     |
| `i0`       | an integer, with no extra blanks                                                |
| `iw.m`     | an integer, `w` characters wide, with at least `m` digits, adding leading zeros |
| `f0.d`     | a floating-point number, with `d` digits after the point and no extra blanks    |
| `nx`       | `n` blanks                                                                      |
| `"text"`   | the text itself                                                                 |

Each result here is shown after `trim`:

```fortran
write(buffer, '(i0)') 42                 ! => "42"
write(buffer, '(i3.3)') 7                ! => "007"
write(buffer, '(f0.2)') 3.14159d0        ! => "3.14"
write(buffer, '(a, 2x, a)') "ab", "cd"   ! => "ab  cd"
write(buffer, '("Table ", i0)') 5        ! => "Table 5"
```

A format string can easily make a line too long.
A string cannot simply continue on the next line, so split it in two, and join the parts with `//` and the `&` from the [Basics concept][concept-basics]:

```fortran
write(buffer, '("Table ", i0, ' // &
              '" is taken")') 5          ! => "Table 5 is taken"
```

`a` writes a string at its own length, including any blanks at the end of a fixed-length variable, so trim it first.
`f0.d` rounds the number to `d` digits after the decimal point.
GFortran leaves out a zero before the point, so `0.5d0` with `f0.1` is `.5`.

If a number does not fit in its field, as `1234` does not fit in `i3.3`, Fortran writes asterisks instead: `***`.

A format string is usually written with single quotes, so that text inside it can use double quotes.

### Reading numbers from a string

`read` works the other way round: it reads a value from a `character` variable.
With `*` in place of the format string, it accepts a number in any of the usual forms:

```fortran
character(len=20) :: text
integer :: n

text = "  17  "
read(text, *) n   ! n => 17
```

The string must be a variable or a dummy argument: `read("17", *) n` is a compile error.
If the text is not a number, the program stops with an error.

[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
