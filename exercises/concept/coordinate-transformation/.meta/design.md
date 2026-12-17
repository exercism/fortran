# Design

## Goal

Teach the `elemental-procedures` concept: writing `elemental` functions for scalars that also work on whole arrays, and `pure` functions that work on arrays.

## Learning objectives

- Write the body of an elemental function in terms of scalars.
- Write a whole elemental function, prefix included, whose `if` construct works only on scalars, and apply it to an array without a loop.
- Call an elemental function on scalars, on arrays, and on a mixture of arrays and scalars.
- Call elemental functions from another elemental function.
- Write a pure function that reduces arrays to a single value, and know why it cannot be elemental.

## Out of scope

- Writing the `pure` and `elemental` prefixes in tasks 1 to 4: the stub declares them, since a function called with arrays that is not elemental would be a compile error that fails every test.
- What a pure function may not do: breaking a rule is a compile error, which tests cannot check; `about.md` lists the rules.
- `impure elemental`, elemental subroutines and recursion, which are in `about.md` only.
- Matrices: every point is an array of one dimension.

## Concepts

- `elemental-procedures`: `pure` and `elemental` functions, calling elemental functions on scalars and arrays.

## Prerequisites

- `allocatable-arrays`, and through it `array-operations`, for whole-array arithmetic, scalars used with every element, and `sum`, `arrays`, `numbers`, for `double precision` and `sqrt`, and the rest of the chain.
  No task needs an allocatable array; `allocatable-arrays` is a prerequisite only because of the order of the syllabus.

## Notes for maintainers

- Adapted from `r/coordinate-transformation`, with the same tasks 1 and 2 and their tests.
  R's tasks 3 and 4 return closures, which Fortran does not have: task 3 is now an elemental function that translates and then scales, which works on 2D and 3D points alike, and uses the test cases of both R tasks.
  The new task 4, `distance`, is pure but not elemental.
- Task 5 is new too (see **Untested syntax in stubs** in the roadmap): the student writes `wrap_longitude` from scratch, and the tests call only `wrap_longitudes`, which the stub declares, so that the stub compiles.
  A loop in `wrap_longitudes` would also pass, so the instructions ask for an elemental function and no loop.
  It needs a choice for each element, which shows why elemental functions help: tasks 1 to 3 are single expressions, which work on whole arrays anyway.
- R's optional scale factor, with a default of 1, belongs to the `optional-arguments` concept, so the factor is always given.
- The function names avoid `scale`, which is a built-in function.
- Results that are arrays are compared in the test program by its own function, `test_close`, which checks the size and then every element within `1d-9`, and passes a logical to `assert_equal`.
  Its name begins with `test_`, so it is unlikely to clash with a name in the student's module.
  Each task also has a test on scalars, which `assert_equal` compares directly and reports with the values.
- The stub returns `-1d0`, or `-999d0` in task 5, where `-1` is a valid longitude; no test expects either, so every test fails on the stub.
