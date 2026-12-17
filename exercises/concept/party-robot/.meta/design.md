# Design

## Goal

Teach the `string-formatting` concept: turning numbers into text by writing them into a string with a format, and reading a number from a string.

## Learning objectives

- Write into a `character` variable with `write`, then `trim` the result.
- Write a format string with `a`, `i0` and quoted text.
- Write an integer with leading zeros with `i3.3`.
- Write a `double precision` number rounded to one decimal place with `f0.1`.
- Read an integer from a string with `read` and the `*` format.

## Out of scope

- `iw`, `fw.d` and `aw` with a fixed width, `x`, `es` and `g0`, repeat counts and list-directed `write`, which are in `about.md` only.
- `iostat`, which belongs to the `errors` concept: every card in task 4 holds a number.
- Several lines in one string: a newline character belongs to the `characters` concept, which is not a prerequisite, so task 3 returns one line where Go returns three.
- Numbers between -1 and 1 with `f0.d`, which GFortran writes without a leading zero: every distance is at least `1.0d0`.

## Concepts

- `string-formatting`: internal `write` with format strings, the `a`, `i` and `f` edit descriptors, leading zeros and minimum widths, and reading numbers from a string.

## Prerequisites

- `allocatable-arrays`, and through it `strings`, for deferred-length results, `//` and `trim`, `numbers`, for `double precision`, and the rest of the chain.
  No task needs arrays or subroutines; `allocatable-arrays` is a prerequisite only because of the order of the syllabus.

## Notes for maintainers

- Adapted from `go/party-robot`, with these changes:
  - task 3 returns its three sentences on one line, separated by blanks, rather than on three lines, since the prerequisites do not teach a newline character;
  - task 4, `table_number`, is new: it practises `read`, which the Go exercise does not cover;
  - the names are ASCII, such as `Xuan Jing` for Go's `Xuân Jing`, and Go's `by the façade` became `by the window`, since a failure message cut to 80 bytes could split a multi-byte character and make the test runner's JSON invalid.
- The tests use Go's cases, plus the instructions' examples, a 4-digit distance (`1234.56d0`) that a fixed-width `f` descriptor such as `f4.1` cannot hold, two-digit and one-digit ages, and a card with a blank only at the end (`"12 "`).
- Task 3's expected strings are longer than the 80 characters of a failure message, so its tests compare only an excerpt of each string, made by `test_excerpt` in the test program: 22 characters around the first difference.
  Both excerpts then fit, as in `Expected < ... to table 027. Your ta > but got < ... to table 27. Your tab >`.
- Since an excerpt shows only the first difference, two more tests pass a logical from `index`, to show a learner whether the leading zeros (`table 003.`) and the rounding (`9.96d0` to `10.0`, which carries into a new digit) are right.
- Each string task has a test of `len`, since `assert_equal` compares strings with `==`, which ignores blanks at the end, and a solution that forgets `trim` would otherwise pass.
- Task 1 needs no format at all, which keeps the first task gentle; the hints say that `//` is enough.
- The stub returns empty strings and `-1`, which no test expects, so every test fails on the stub.
