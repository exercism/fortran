# Design

## Goal

Teach the `characters` concept: working with the single characters of a string.

## Learning objectives

- Loop over the characters of a string with `s(i:i)`, and build a new string from them with `//`.
- Classify a character with range checks such as `c >= "A" .and. c <= "Z"`.
- Change the case of a letter by arithmetic on its code, with `iachar` and `achar`.
- Make a character that cannot be typed, a tab, with `achar`.
- Check every character of a string against a set with `verify`.

## Out of scope

- `scan`, `ichar`, `char` and `new_line`: the introduction or `about.md` explains them, but no task needs them.
- Characters outside ASCII: the Julia exercise's tasks with Greek letters and emojis are dropped, since the default `character` kind holds one byte, and Unicode kinds are not covered.
- Newlines, carriage returns and other white space besides blanks and tabs.

## Concepts

- `characters`: looping over characters, character codes with `iachar` and `achar`, comparing characters, changing case by arithmetic, and `verify`.

## Prerequisites

- `loops`: counted `do` loops; and through it `strings`, for substrings, `//` and deferred-length results, `conditionals`, `numbers`, `booleans` and `basics`.

## Notes for maintainers

- Adapted from `julia/squeaky-clean`.
  Its task 5, which replaces Greek letters with `?`, is replaced by a new task 6, `is_clean`, which practises `verify`; the Julia task 6, `clean`, becomes task 5.
- `transform` and `clean` return `"#"` in the stub, not `""`, since several tests expect an empty string, and would pass on an empty placeholder.
  `is_clean` returns `.false.`, so its tests that expect `.false.` pass on the stub: 4 of the 31.
- `assert_equal` compares strings ignoring trailing blanks, so a result of `" "` would equal `""`.
  The tests for removed characters therefore check that the result has length 0.
- The tests write a tab as `achar(9)`, since it cannot be typed into a Fortran string literal.
  They do not declare a constant for it: a name such as `tab` would clash with a constant of the same name in the student's module, and the tests would not compile.
