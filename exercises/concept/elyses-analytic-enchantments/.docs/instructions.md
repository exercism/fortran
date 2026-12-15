# Instructions

Elyse, magician-to-be, continues her training.
She will be given several stacks of cards that she needs to perform her tricks.
To make things a bit easier, she uses only the cards 1 to 10.

Each stack is an `integer` array argument, `stack(:)`, from the bottom card to the top card.
Every stack has at least one card.

The file `elyses_analytic_enchantments.f90` already declares all five functions, but each one returns `-1`, or an array filled with `-1`.
Replace each placeholder with your own code.

Try to solve each task without a loop, using the functions from the introduction.

## 1. Find the position of a card

Elyse wants to know the position of a card in the stack.
Complete the `get_card_position` function, which takes a `stack` and a `card`, an `integer`.
It returns the position of the card, or `0` if the card is not in the stack.
If the card appears more than once, it returns the lowest position.

```fortran
get_card_position([9, 7, 3, 2], 2)
! => 4
```

## 2. Find the position of the first even card

Complete the `first_even_card_position` function, which takes a `stack`.
It returns the position of the first even card, or `0` if there is no even card.

```fortran
first_even_card_position([5, 2, 3, 1])
! => 2
```

## 3. Pick out the odd cards

Complete the `odd_cards` function, which takes a `stack`.
It returns a new array of the odd cards in the stack, in the order they appear in the stack.
If there is no odd card, the result is an empty array.
The size of the result depends on the cards, so the result is an allocatable array.

```fortran
odd_cards([4, 2, 8, 7, 9])
! => [7, 9]
```

## 4. Add up the even cards

Complete the `even_card_total` function, which takes a `stack`.
It returns the sum of the even cards in the stack, or `0` if there is no even card.

```fortran
even_card_total([3, 2, 6, 4, 9])
! => 12
```

## 5. Make every card even

For her final trick, Elyse turns every odd card into the next card up, which is even.
Complete the `make_all_even` function, which takes a `stack`.
It returns a new stack, in which each odd card is replaced by the card one higher, and each even card stays as it is.

```fortran
make_all_even([4, 2, 8, 7, 9])
! => [4, 2, 8, 8, 10]
```
