# Design

## Goal

Teach the `pointers` concept: pointers and targets, `=>` versus `=`, `associated`, `null()`, and allocating a new target.

## Learning objectives

- Return a pointer from a function, with a new target made by `allocate`, and set the target's value with `=`.
- Test a pointer with `associated` before reading it, and treat a disassociated pointer as a valid input.
- Change a target's value through an `intent(in)` pointer argument.
- Allocate a pointer to a derived type, and reach its components with `%` through the pointer.
- Read a derived type through a pointer argument, here to build a message with `write`.
- Change what two `intent(inout)` pointer arguments refer to with `=>`, without changing their targets.

## Out of scope

- `deallocate`, memory leaks and dangling pointers, which are in `about.md` only: the tests do not free the counters they create.
- `nullify`, pointers to arrays, pointer components and linked lists, and polymorphic pointers, which are in `about.md` only.
- Go's task 6, which changes a `map`: Fortran has no maps.

## Concepts

- `pointers`: `pointer` and `target`, `=>` versus `=`, `associated`, `null()`, and allocating a pointer.

## Prerequisites

- `derived-types`: the `election_result` type, `%` and structure constructors; and through it `string-formatting`, for `write` into a string with `i0` in task 5, `subroutines`, `strings` and `conditionals`.

## Notes for maintainers

- Adapted from `go/election-day`.
  - Go's `*int` counters are `integer` pointers; Go's `&votes` is a variable with the `target` attribute and `=>`.
  - Go's task 6 decrements a vote in a `map[string]int`; Fortran has no maps, so it is replaced by `swap_counters`, which practises `=>` on `intent(inout)` pointer arguments.
- The stub's `new_vote_counter` and `new_election_result` return disassociated pointers.
  So the tests never read a result directly: helper functions in the test program, named `test_value_of`, `test_name_of` and `test_votes_of`, return `-1` or `"(no result)"` for a disassociated pointer, so that the stub fails cleanly instead of crashing.
- Three tests pass on the stub: two counters from the stub are not associated with each other, and the stub's `swap_counters` leaves both targets unchanged.
- The swap with an empty counter runs only if the first swap moved the pointers: a solution that swaps the values would crash there, and lose the useful failures before it.
- `vote_count`, `increment_vote_count` and `display_result` take pointer arguments, as in Go; since Fortran 2008, an `intent(in)` pointer argument can also receive a variable with the `target` attribute, which the tests do not use.
