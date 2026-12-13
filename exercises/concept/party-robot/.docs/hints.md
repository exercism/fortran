# Hints

## General

- Intel's Fortran documentation describes every [edit descriptor][web-intel-data-edit-descriptors] that a format string can use.
- Write into a fixed-length `character` variable with plenty of room for the whole message, then `trim` the result, as in the [Strings concept][concept-strings].

## 1. Welcome a new guest to the party

- This message has no numbers, so `//` from the [Strings concept][concept-strings] is enough.

## 2. Welcome a new guest whose birthday is today

- A `write` statement can turn the age into text.
- `i0` writes an integer without any blanks around it.
- Text in double quotes inside a format string is written as it stands.

## 3. Give directions

- You can call `welcome` from task 1.
- `iw.m` writes an integer with at least `m` digits, adding zeros at the start.
- `f0.d` writes a number rounded to `d` digits after the decimal point, without any blanks around it.
- The direction and the neighbor's name are strings: they can go in the format with `a`, or be joined with `//`.

## 4. Read the table number from an invitation

- `read` turns text into a number, the opposite of `write`.
- With `*` in place of a format, `read` skips blanks around the number.

[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
[web-intel-data-edit-descriptors]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/forms-for-data-edit-descriptors.html
