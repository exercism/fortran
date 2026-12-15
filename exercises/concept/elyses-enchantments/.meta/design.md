# Design

## Goal

Teach the `arrays` concept: reading, copying and building one-dimensional arrays of fixed size, in functions that take and return arrays.

## Learning objectives

- Read an element by its index, counting positions from 1.
- Use `size` to find the last position, and to loop over an array of any size.
- Copy an `intent(in)` array argument into the result, then change the copy.
- Set every element of an array with a single assignment.
- Take a section of an array, such as `stack(3:)`.
- Loop over an array to build a new array, to find an element, and to add up the elements.
- Fill in an array result whose size the stub declares from the arguments, such as `new_stack(size(stack))` or `stack(number)`.

## Out of scope

- Whole-array arithmetic such as `2 * stack`, and `sum` and `findloc`, which belong to the `array-operations` and `array-masks` concepts.
  They would make tasks 4, 7 and 8 shorter, and a solution that uses them passes the tests.
- Changing the stack in place, which needs `intent(inout)` from the `subroutines` concept: tasks 2 and 5 return a new stack instead.
- Adding or removing cards, which needs the `allocatable-arrays` concept.
- Implied `do` loops, the `dimension` attribute, strides, other lower bounds and empty constructors, which are in `about.md` only.

## Concepts

- `arrays`: array constructors, indexing, `size`, sections, loops over arrays, assumed-shape arguments and array results.

## Prerequisites

- `loops`: counted `do` loops and `exit`; and through it `strings`, `conditionals`, `numbers`, `booleans` and `basics`.

## Notes for maintainers

- Adapted from `julia/elyses-enchantments`, following the Scheme track's adaptation, `scheme/elyses-enchantments`, which keeps Julia's tasks 1 and 2 and replaces those that insert and remove cards.
  Julia's "top of the stack" is the end of the array, and so it is here.
- Scheme's `set-card!` and `swap-top-and-bottom!` change the stack in place.
  Here `set_card` and `swap_top_and_bottom` return a new stack, since the `subroutines` concept, with `intent(inout)`, comes later.
- Task 6, `top_cards`, is new, so that the exercise practises an array section.
- Scheme's `find-card` returns `#f` for a missing card; here `find_card` returns `0`, which can never be a position.
- The stub declares the size of each array result, since the declaration is needed for the tests to compile, and the instructions do not ask the student to write it.
- The stub's placeholders are `-1`, or arrays filled with `-1`, which no test expects.
  No test asks for an empty result: an empty array of `-1` is just an empty array, so it would pass on the stub.
  Task 8 has an empty stack as input, written `[integer ::]`.
