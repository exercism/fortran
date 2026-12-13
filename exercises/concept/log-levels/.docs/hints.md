# Hints

## General

- The GNU Fortran manual describes every [intrinsic procedure][ref-gfortran-intrinsics], such as [`index`][ref-gfortran-index], [`trim`][ref-gfortran-trim] and [`adjustl`][ref-gfortran-adjustl].
- Each function can call the functions you have already written, as in the [Basics concept][concept-basics].

## 1. Get the message from a log line

- `index` can find where the log level ends, and so where the message starts.
- A substring with no end position runs to the end of the string.
- `adjustl` moves the blanks at the start to the end, and `trim` removes the blanks at the end.

## 2. Get the log level from a log line

- The log level always starts at the second character.
- `index` can find where it ends.

## 3. Reformat a log line

- Use the functions from tasks 1 and 2.
- The `//` operator joins strings.
  Both results are already exactly as long as they need to be.

[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[ref-gfortran-adjustl]: https://gcc.gnu.org/onlinedocs/gfortran/ADJUSTL.html
[ref-gfortran-index]: https://gcc.gnu.org/onlinedocs/gfortran/INDEX-intrinsic.html
[ref-gfortran-intrinsics]: https://gcc.gnu.org/onlinedocs/gfortran/Intrinsic-Procedures.html
[ref-gfortran-trim]: https://gcc.gnu.org/onlinedocs/gfortran/TRIM.html
