# Design

## Goal

Teach the `allocatable-arrays` concept: changing the size of an allocatable array with assignment and array constructors, checking whether it is allocated, deallocating it, and returning an allocatable result whose size is known only at run time.

## Learning objectives

- Change the caller's array through an `allocatable, intent(inout)` argument.
- Grow an array by assigning an array constructor that holds the array itself and a new value.
- Remove and insert elements by joining sections, which are empty at the ends of the array.
- Check whether an array is allocated with `allocated`, before using or deallocating it.
- Deallocate an array with `deallocate`.
- Return an allocatable array from a function, allocating it with a size worked out at run time.

## Out of scope

- `move_alloc`, `source=`, `stat=`, `intent(out)` allocatable arguments, and the cost of growing an array one element at a time, which are in `about.md` only.
- `pack`, from the `array-masks` concept, which is not a prerequisite, and which would make task 4 a single line; a solution that uses it passes the tests.
- Writing the `allocatable` attribute: the stub declares every argument and result.

## Concepts

- `allocatable-arrays`: `allocatable`, `allocate`, `deallocate`, `allocated`, reallocation on assignment, allocatable arguments and results.

## Prerequisites

- `array-operations`: `count` and whole-array comparison, for task 4; and through it `subroutines`, for `intent(inout)` arguments, which change the caller's array in place, and `arrays`, with sections and constructors.

## Notes for maintainers

- Adapted from `swift/magician-in-training`, which shares its story with `elyses-enchantments` (`arrays`).
  - Swift's tasks 1 and 2, getting and setting a card, are already in `elyses-enchantments`, so they are dropped.
  - Swift's task 6, comparing the size of the stack with a number, is replaced by task 4, `high_cards`, which practises an allocatable result.
  - Task 5, `clear_stack`, is new, so that the exercise practises `allocated` and `deallocate`.
  - Positions count from 1, and the top of the stack is the end of the array, as in `elyses-enchantments`.
  - Swift returns a modified copy of the stack; here the subroutines change the caller's stack in place, through `allocatable, intent(inout)` arguments.
- The last test of task 1 passes an unallocated stack.
  GFortran treats `[stack, card]` as `[card]` when `stack` is unallocated, so a solution without `allocated` passes it, although it is not standard Fortran; the hints ask for the check.
- The last test of the file passes an unallocated stack to `clear_stack`.
  A solution that deallocates it without checking stops the program, so the test is last, and every other result is reported first.
- The stub's placeholders set the stack, or the result, to `[-1]`, so that every test fails on the stub, including those that expect an unchanged or an unallocated stack.
