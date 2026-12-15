# Hints

## General

- The GNU Fortran manual describes every [intrinsic procedure][ref-gfortran-intrinsics], such as [`iachar`][ref-gfortran-iachar], [`achar`][ref-gfortran-achar] and [`verify`][ref-gfortran-verify].
- An `if` construct with `else if` blocks, from the [Conditionals concept][concept-conditionals], can choose what to do with each kind of character.

## 1. Replace hyphens with underscores

- Characters are compared with `==`, like strings.
- The result has a deferred length, so assigning a character to it gives it length 1.

## 2. Remove white space

- `achar` can make a tab, which would be invisible in a string literal, and which many editors replace with blanks.
- Assigning `""` gives the result length 0.

## 3. Convert camelCase to kebab-case

- A range check, with `>=` and `<=`, tells whether a character is a capital letter.
- A lowercase letter's ASCII code is 32 more than its capital's.
- `//` joins the hyphen and the letter.

## 4. Omit digits

- The digits also have codes in a row, so a range check works for them too, as for the capital letters in task 3.

## 5. Clean an identifier

- A counted loop, from the [Loops concept][concept-loops], can go through `identifier` one character at a time.
- The character at position `i` is the substring `identifier(i:i)`, as in the [Strings concept][concept-strings].
- Start with an empty string, and join the result of `transform` for each character to it.

## 6. Check whether an identifier is clean

- `verify` checks every character of a string against a set of characters.
- A `parameter`, from the [Basics concept][concept-basics], can hold the set of allowed characters, declared with `len=*`, as in the [Strings concept][concept-strings].

[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[concept-loops]: https://exercism.org/tracks/fortran/concepts/loops
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
[ref-gfortran-achar]: https://gcc.gnu.org/onlinedocs/gfortran/ACHAR.html
[ref-gfortran-iachar]: https://gcc.gnu.org/onlinedocs/gfortran/IACHAR.html
[ref-gfortran-intrinsics]: https://gcc.gnu.org/onlinedocs/gfortran/Intrinsic-Procedures.html
[ref-gfortran-verify]: https://gcc.gnu.org/onlinedocs/gfortran/VERIFY.html
