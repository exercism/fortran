# Instructions

As a magician-to-be, Elyse needs to practice some basics.
She has a stack of cards that she wants to manipulate.

To make things a bit easier, she uses only the cards 1 to 10, so her stack of cards can be represented by an array of integers.
The position of a card is its index in the array: position 1 is the *bottom* of the stack, and the last position is the *top*.

The file `elyses_enchantments.f90` already declares all eight functions, but each one returns `-1`, or an array filled with `-1`.
Replace each placeholder with your own code.

Every stack is an `integer` array argument, `stack(:)`, which the functions cannot change.
Every position in this exercise is within the stack.

## 1. Retrieve a card from a stack

To pick a card, complete the `get_card` function, which takes a `stack` and a `position`, an `integer`.
It returns the card at that position:

```fortran
get_card([1, 2, 4, 1], 3)
! => 4
```

## 2. Exchange a card in the stack

Perform some sleight of hand: complete the `set_card` function, which takes a `stack`, a `position` and a replacement `card`, both `integer`.
It returns a new stack, the same as `stack`, except that the replacement card is at that position:

```fortran
set_card([1, 2, 4, 1], 3, 6)
! => [1, 2, 6, 1]
```

## 3. Conjure a stack of cards

Make cards appear out of thin air: complete the `make_stack` function, which takes a `card` and a `number`, both `integer`.
It returns a new stack holding that many copies of the card.
The number is at least 1.

```fortran
make_stack(7, 3)
! => [7, 7, 7]
```

## 4. Enchant the stack

Elyse's favorite spell doubles the value of every card.
Complete the `enchant` function, which takes a `stack`.
It returns a new stack, with each card doubled:

```fortran
enchant([1, 2, 4, 1])
! => [2, 4, 8, 2]
```

## 5. Swap the top and bottom cards

Complete the `swap_top_and_bottom` function, which takes a `stack` with at least one card.
It returns a new stack, with the top and bottom cards swapped, and the others where they were:

```fortran
swap_top_and_bottom([5, 9, 7, 1])
! => [1, 9, 7, 5]
```

## 6. Take the top cards

Complete the `top_cards` function, which takes a `stack` and a `number`, an `integer`.
It returns the top `number` cards of the stack, in the same order, from the lowest to the top card.
The number is at least 1, and at most the number of cards in the stack.

```fortran
top_cards([5, 9, 7, 1], 2)
! => [7, 1]
```

## 7. Find a card

Complete the `find_card` function, which takes a `stack` and a `card`, an `integer`.
It returns the position of the card, or `0` if the card is not in the stack.
If the card appears more than once, it returns the lowest position.

```fortran
find_card([5, 9, 7, 1], 7)
! => 3

find_card([5, 9, 7, 1], 10)
! => 0
```

## 8. Add up the stack

Complete the `stack_total` function, which takes a `stack`.
It returns the sum of all the cards in the stack, or `0` for an empty stack.

```fortran
stack_total([1, 2, 4, 1])
! => 8
```
