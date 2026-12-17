# Instructions

As a magician-to-be, Elyse needs to practice some basics.
She has a stack of cards that she wants to manipulate.

To make things a bit easier, she uses only the cards 1 to 10, so her stack of cards can be represented by an array of integers.
The position of a card is its index in the array: position 1 is the *bottom* of the stack, and the last position is the *top*.

This time, Elyse makes cards appear and disappear, so the size of her stack changes.
In the four subroutines, the stack is an allocatable array, declared as `integer, allocatable, intent(inout) :: stack(:)`, so that they can change its size.

The file `magician_in_training.f90` already declares four subroutines and one function, with all their arguments.
Each placeholder sets the stack, or the result, to `[-1]`; replace it with your own code.

## 1. Insert a card at the top of the stack

Make a card appear by putting it on top of the stack.

Complete the `insert_at_top` subroutine.
It takes the `stack`, an allocatable `integer` array, and a `card`, an `integer`.
It adds the card to the top of the stack, in place.

Elyse sometimes starts with no stack at all: if `stack` is not allocated, the card becomes the only card of a new stack.
Check for this yourself: the tests cannot always detect a missing check, but without it the program may crash.

```fortran
integer, allocatable :: stack(:)

stack = [5, 9, 7, 1]
call insert_at_top(stack, 8)
! stack => [5, 9, 7, 1, 8]
```

## 2. Remove a card from the stack

Make a card disappear by removing it from the stack.

Complete the `remove_card` subroutine.
It takes the `stack` and a `position`, an `integer`, and removes the card at that position, in place.
The cards above it move down one position.

If there is no card at that position, the stack stays as it was.
In this task and the next, the stack is always allocated, though it may be empty.

```fortran
stack = [3, 2, 6, 4, 8]
call remove_card(stack, 3)
! stack => [3, 2, 4, 8]
```

## 3. Insert a card in the stack

Make a card appear in the middle of the stack.

Complete the `insert_card` subroutine.
It takes the `stack`, a `position` and a `card`, both `integer`, and inserts the card at that position, in place.
The cards from that position up move up one position.

The position can be any position in the stack, or one more than the number of cards, which puts the card on top.
For any other position, the stack stays as it was.

```fortran
stack = [5, 9, 7, 1]
call insert_card(stack, 3, 8)
! stack => [5, 9, 8, 7, 1]
```

## 4. Pick out the high cards

For her next trick, Elyse needs every card above a certain value.

Complete the `high_cards` function.
It takes the `stack`, an `integer` array, and a `threshold`, an `integer`.
It returns an allocatable array of the cards that are greater than the threshold, in the order they are in the stack.
If no card is greater than the threshold, it returns an empty array.

```fortran
high_cards([5, 9, 7, 1, 8], 6)
! => [9, 7, 8]
```

## 5. Clear the stack

At the end of the show, Elyse puts all her cards away.

Complete the `clear_stack` subroutine.
It takes the `stack`, and deallocates it, so that afterwards it is not allocated.
If the stack is not allocated to begin with, it does nothing.

```fortran
stack = [5, 9, 7]
call clear_stack(stack)
! allocated(stack) => .false.
```
