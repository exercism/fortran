# Design

## Goal

Teach the `complex-numbers` concept: the `complex` type with a kind, `cmplx`, the parts and modulus of a complex number, polar form, and complex arithmetic for geometry in the plane.

## Learning objectives

- Declare complex results with the kind of `double precision`, `complex(kind(1d0))`.
- Build a complex number with `cmplx`, giving the kind, so that it keeps double precision.
- Build a complex number from polar form, with `exp` of an imaginary number, or with `cos` and `sin`.
- Rotate a point by multiplying by a complex number of modulus 1.
- Scale a point's distance from the origin with `abs` and multiplication by a real number.
- Build a function from the functions of earlier tasks.

## Out of scope

- `conjg`, `atan2`, part designators (`%re`, `%im`), comparisons, and formatted output of complex numbers, which are in the introduction or `about.md` but not needed by any task.
- The `result` clause, first taught in the `strings` concept, which is not a prerequisite: the functions use a type prefix, `complex(kind(1d0)) function`.

## Concepts

- `complex-numbers`: the `complex` type, `cmplx` and its kind, `real` and `aimag`, `abs`, `conjg`, `atan2`, polar form, and arithmetic.

## Prerequisites

- `numbers`: `double precision` and intrinsic functions; and through it `booleans` and `basics`.

## Notes for maintainers

- Adapted from `julia/tracking-turntable`.
  - Julia's functions take `x` and `y` and return a pair; here every function after task 1 takes and returns a complex number, as the roadmap notes.
  - Julia's tests compare with a tolerance of 1e-2; the harness compares `double precision` with an absolute tolerance of 1e-8, so the expected values are computed to full precision.
- The harness cannot compare complex values, so each case is two tests, on `real` and `aimag` of the result.
- Task 1 has a test with large parts, `(123456.789, -9876.54321)`, which fails if `cmplx` is called without a kind: smaller values lose less than the tolerance in single precision.
- The stub returns `(-99d0, -99d0)`, which no test expects; `(-1d0, -1d0)` would have passed a rotation test.
