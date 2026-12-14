# Design

## Goal

Teach the `bitwise-operations` concept: the intrinsic functions that combine, shift, test and count the bits of integers.

## Learning objectives

- Read integers written in binary, as BOZ literals converted by `int`.
- Shift bits right with `shiftr`, which fills with `0` bits even for negative values.
- Use a mask with `ior` to set bits, and with `ieor` to flip them.
- Combine `iand` and `not` to clear the bits of a mask.
- Test a single bit with `btest`, counting positions from `0`.
- Count the `1` bits with `popcnt`.

## Out of scope

- `shiftl`, `ibset` and `ibclr`, which the introduction teaches but no task needs.
- `shifta`, `ishft`, `ishftc`, `ibits`, `mvbits`, `merge_bits`, `maskl`, `maskr`, `poppar`, `leadz` and `trailz`, and printing in binary, which are in `about.md` only.

## Concepts

- `bitwise-operations`: `iand`, `ior`, `ieor`, `not`, `shiftl`, `shiftr`, `ibset`, `ibclr`, `btest` and `popcnt`.

## Prerequisites

- `numbers`: integers; and through it `booleans`, for the `logical` result of task 5.

## Notes for maintainers

- Adapted from `julia/secrets`, whose four tasks are tasks 1 to 4.
  Tasks 5 (`btest`) and 6 (`popcnt`) are new, so that the exercise practises more of the concept.
- Julia writes values as `0b1001`; Fortran 2008 allows a BOZ literal such as `b'1001'` only inside `int` and a few other places, so the tests and instructions write `int(b'1001')`.
- Task 1 has a test with a negative value, `shift_back(-1, 28)`, which only a logical shift passes: `shifta`, or a division by a power of 2, fails it.
- Two tests pass on the stub: those of task 5 that expect `.false.`.
