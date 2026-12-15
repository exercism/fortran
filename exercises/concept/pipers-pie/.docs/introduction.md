# Introduction

## Recursion

A *recursive* function is one that calls itself.
Some problems are defined in terms of a smaller version of themselves, and recursion lets the code follow the definition.

### Base cases and recursive cases

Every recursive function needs:

- a *base case*, which returns an answer directly, without calling the function again;
- a *recursive case*, which calls the function again on a smaller problem, one step closer to the base case.

The sum of the integers from 1 to `n` is `0` when `n` is `0`, and otherwise `n` plus the sum from 1 to `n - 1`:

```fortran
recursive integer function sum_to(n) result(total)
  integer, intent(in) :: n

  if (n == 0) then
    total = 0                      ! base case
  else
    total = n + sum_to(n - 1)      ! recursive case
  end if
end function sum_to
```

```fortran
sum_to(4)   ! => 10
```

`sum_to(4)` unfolds like this.
These lines are not code: they show the steps of the calculation.

```fortran
sum_to(4)
4 + sum_to(3)
4 + (3 + sum_to(2))
4 + (3 + (2 + sum_to(1)))
4 + (3 + (2 + (1 + sum_to(0))))
4 + (3 + (2 + (1 + 0)))
10
```

Each call waits for the one it made to return, then finishes its own addition.

### `recursive` and `result`

A function that calls itself needs two things in its first line: the `recursive` keyword, which is new, and a `result` clause.

In Fortran 2008, a function may call itself only if it is declared `recursive`.
Without the keyword, GFortran stops with the error `Function 'sum_to' at (1) cannot be called recursively, as it is not RECURSIVE`.

The `result` clause is the one from the [Strings concept][concept-strings].
It gives the result variable a name of its own, and leaves the function's name free for calls: here `total` holds the result, and `sum_to(n - 1)` is a call.
Without the clause, GFortran rejects the call.
Inside the function, assign to `total`, and not to the function's name, or the error is `'sum_to' at (1) is not a variable`.

If you leave out both `recursive` and `result`, the only message is `Unclassifiable statement`, at the line with the recursive call.

The type can go at the start of the line, as in `recursive integer function`, or be declared on the result variable instead:

```fortran
recursive function sum_to(n) result(total)
  integer, intent(in) :: n
  integer :: total
  ! ...
end function sum_to
```

### Recursion versus loops

The same sum can be written with a `do` loop, from the [Loops concept][concept-loops]:

```fortran
total = 0
do i = 1, n
  total = total + i
end do
```

In Fortran, a loop is usually the better choice when both are easy to write.
Each recursive call uses some memory until it returns, and very deep recursion, millions of calls, runs out of memory and crashes the program.
Some languages, such as Scheme, run a call that is the last step of a function without using more memory.
Fortran, like Python and Java, makes no such promise.

Recursion is the better choice when it follows the definition of the problem closely, as for factorials, or for structures that contain smaller structures of the same kind.

### When recursion goes wrong

A recursive function must always move towards a base case.
If the base case is missing, or a call does not make the problem smaller, the function calls itself until the program runs out of memory and crashes.

Check what happens for the smallest inputs, such as `0`, and make sure every recursive call gets closer to one of them.

Recursive definitions can also grow very quickly.
A default `integer` holds values up to 2147483647, as the [Numbers concept][concept-numbers] explains, so `12!` is the largest factorial it can hold.

[concept-loops]: https://exercism.org/tracks/fortran/concepts/loops
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
