# Hints

## General

- Positions start at 1, and `size` gives the number of cards, which is also the position of the top card.
- Every function that returns a stack declares the size of its result: look at the declarations in `elyses_enchantments.f90`.
- The Fortran-lang tutorial has a page on [arrays][web-fortran-lang-arrays].

## 1. Retrieve a card from a stack

- An index goes in parentheses after the array's name.

## 2. Exchange a card in the stack

- `stack` has `intent(in)`, so it cannot be changed.
- Assigning one array to another copies every element, and the copy can then be changed.

## 3. Conjure a stack of cards

- Assigning a single value to an array sets every element to it.

## 4. Enchant the stack

- A counted `do` loop, from the [Loops concept][concept-loops], can visit each card in turn.
- Make the loop run up to `size(stack)`, so that it works for a stack of any size.

## 5. Swap the top and bottom cards

- Start from a copy of the stack, as in task 2.
- Then read the two cards from `stack`, which has not changed, and put each one in the other's place in the copy.

## 6. Take the top cards

- A section such as `a(4:)` runs from a position to the end of the array.
- Work out the position of the lowest card to take from `size(stack)` and `number`.

## 7. Find a card

- Loop from the bottom of the stack, and stop at the first card that matches.
- `exit`, from the [Loops concept][concept-loops], leaves a loop at once.
- A position of `0` cannot be a real position, so it means that the card was not found.

## 8. Add up the stack

- Start a total at `0`, and add each card to it in a loop.
- For an empty stack, a loop up to `size(stack)` runs zero times.

[concept-loops]: https://exercism.org/tracks/fortran/concepts/loops
[web-fortran-lang-arrays]: https://fortran-lang.org/learn/quickstart/arrays_strings/#array-declaration
