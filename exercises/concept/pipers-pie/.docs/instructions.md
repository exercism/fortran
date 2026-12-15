# Instructions

Piper is an avid pie baker.

No one knows whether she took up pie baking because of her name, or changed her name to match her hobby.
The second seems unlikely, but Piper really is fascinated by pies.
She is always tinkering in the kitchen, tweaking her recipes and improving her craft, to the delight of her friends.

Her latest interest?
Baking pies as circular as possible, to the point of mathematical perfection, with the help of her favorite number: π.

Piper has found a delightful formula that calculates π one term at a time, the Newton/Euler convergence transformation:

```text
π / 2 = sum, for k from 0 to infinity, of k! / (2k + 1)!!
```

Help Piper bake her mathematically perfect pie by calculating π.

Each task can be solved with a loop, but the point of this exercise is recursion: write each function so that it calls itself.
The file `pipers_pie.f90` declares the functions without the `recursive` keyword or a `result` clause, so add both to each function you make recursive.

## 1. Factorial

Let us warm up first.
The factorial of `n`, written `n!`, is defined as:

```text
0! = 1
n! = 1 × 2 × 3 × ... × n
```

Complete the `factorial` function, which takes an `integer`, `n`, and returns its factorial, an `integer`.
`n` is never negative, and never more than `12`, since `13!` is too large for a default `integer`.

```fortran
factorial(4)
! => 24
```

## 2. Double factorial

The double factorial of `n`, written `n!!`, multiplies every other number, down to `1` or `2`:

```text
0!! = 1
n!! = 1 × 3 × 5 × ... × n   for odd n
n!! = 2 × 4 × 6 × ... × n   for even n
```

Complete the `double_factorial` function, which takes an `integer`, `n`, and returns its double factorial, an `integer`.
`n` is never negative, and never more than `19`.

```fortran
double_factorial(5)
! => 15
double_factorial(6)
! => 48
```

## 3. Piper's pi

Complete the `pipers_pi` function, which takes an `integer`, `limit`, and returns an approximation of π, a `double precision` number.
It sums the terms of the formula for `k` from `0` to `limit`, instead of to infinity, and doubles the sum.
`limit` is never negative, and never more than `9`, since the formula then needs `(2 × 9 + 1)!!`, which is `19!!`, the largest that task 2 handles.

Here is the first term, for a `limit` of `0`:

```text
π / 2 ≈ 0! / (2 × 0 + 1)!!
      = 0! / 1!!
      = 1 / 1
      = 1
π ≈ 2
```

Each extra term improves the approximation.

```fortran
pipers_pi(0)
! => 2.0d0
pipers_pi(1)
! => 2.6666666666666665d0
```
