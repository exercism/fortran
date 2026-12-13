# Hints

## General

- Assigning a whole array to an allocatable array gives it the new size, so you seldom need `allocate`.
- An array constructor can join whole arrays, sections and single values.
- A section such as `stack(:0)`, or one that starts after the last element, is empty, which saves you from treating the ends of the stack as special cases.
- The Fortran-lang tutorial has a section on [allocatable arrays][ref-fortran-allocatable].

## 1. Insert a card at the top of the stack

- An array constructor can hold the whole stack as well as the new card.
- `allocated` tells you whether there is a stack to start from.

## 2. Remove a card from the stack

- The new stack is made of the cards below the position and the cards above it.
- Check that the position is between 1 and `size(stack)` before you change anything.

## 3. Insert a card in the stack

- This is like task 2, but with the new card between the two parts of the stack.
- Think about which positions are valid here: one more than in task 2.

## 4. Pick out the high cards

- `count`, from the [Array Operations concept][concept-array-operations], tells you how many cards the result will hold, before you store any of them.
- After allocating the result, a loop can fill it in, keeping track of the next free position.

## 5. Clear the stack

- `deallocate` stops the program if the array is not allocated, so check with `allocated` first.

[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
[ref-fortran-allocatable]: https://fortran-lang.org/learn/quickstart/arrays_strings/#allocatable-dynamic-arrays
