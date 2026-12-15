# Design

## Goal

Teach the `subroutines` concept: writing the body of subroutines that pass results back through `intent(out)` arguments and change an `intent(inout)` array in place, and choosing a function when there is one result.

## Learning objectives

- Know the difference between a function, which returns one result, and a subroutine, which is run with `call` and passes results back through its arguments.
- Read each argument's intent, and use it: read `intent(in)` arguments, set `intent(out)` arguments, and change `intent(inout)` arguments.
- Set every `intent(out)` argument, starting from no value.
- Pass back several results of different types from one subroutine.
- Change one element of the caller's array through an `intent(inout)` argument.
- Fill an `intent(out)` array whose size the caller has chosen.
- Use an array of strings, and compare its elements with `==`.

## Out of scope

- Writing the `subroutine` statement, the `call` statement and the intents: the stub declares every procedure with its arguments and intents, so that the tests compile, and the tests make the calls.
  The instructions show `call` in their examples.
- Arguments without an intent, passing the same variable twice, and `return`, which are in `about.md` only.
- Keyword arguments and default values, which belong to the `optional-arguments` concept: Go's task 1 uses `0` to mean "use the default of 2 minutes", which is left out here.
- Allocatable arguments, from the `allocatable-arrays` concept: in task 4 the caller declares `scaled` with the right size.
- Whole-array arithmetic, from the `array-operations` concept, which is not a prerequisite.
  It would make task 4 shorter, and a solution that uses it passes the tests.

## Concepts

- `subroutines`: subroutines and `call`, `intent(in)`, `intent(out)` and `intent(inout)`, several results, and changing an array in place.

## Prerequisites

- `arrays`: indexing, `size`, assumed-shape arguments and loops over an array.
- `select-case`, and through it `strings`, for `character(len=*)` arguments and comparing strings with `==`.
  No task needs `select case`; `select-case` is a prerequisite only because of the order of the syllabus.

## Notes for maintainers

- Adapted from `go/lasagna-master`.
  Go's tasks 2 and 3 already return two results and change a slice in place, which match `intent(out)` and `intent(inout)`.
- Task 1 is a function, to contrast with the three subroutines; Go's default of 2 minutes for an argument of `0` is dropped, since default values belong to `optional-arguments`.
- Go's task 4 returns a new slice.
  Here `scale_recipe` fills an `intent(out)` array that the caller declares, since a function would need its result's size declared in the stub, and the task would not practise a subroutine.
- The tests for task 4 include an odd number of portions, `3` and `1`, which catch a solution that computes `portions / 2` in integer arithmetic.
- The tests declare the variables the subroutines set, with names that start with `test_`, so that they cannot clash with names in the student's module.
- The stub sets the `intent(out)` results to `-1` and `-1d0`, which no test expects.
  The stub of `add_secret_ingredient` does nothing, so the `"?"` stays and every task 3 test fails.
  No test of task 4 has an empty `amounts`, which would pass on the stub.
