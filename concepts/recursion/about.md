# About

A *recursive* procedure is one that calls itself, directly or through other procedures.
Fortran has allowed recursion since Fortran 90, but only for procedures declared `recursive`.

Recursion suits problems that are defined in terms of a smaller version of themselves, such as factorials, the greatest common divisor, or structures that contain smaller structures of the same kind, like trees.

## Base cases and recursive cases

Every recursive procedure needs:

- a *base case*, which gives an answer directly, without calling the procedure again;
- a *recursive case*, which calls the procedure again on a smaller problem, one step closer to a base case.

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
sum_to(4)   ! => 10, which is 4 + (3 + (2 + (1 + 0)))
```

Each call has its own copy of its arguments and local variables, so the `n` of `sum_to(4)` is still `4` after `sum_to(3)` returns.

A function can have several base cases.
Euclid's algorithm for the greatest common divisor stops when the second number is `0`, and otherwise recurses with smaller numbers:

```fortran
recursive integer function gcd(a, b) result(divisor)
  integer, intent(in) :: a, b

  if (b == 0) then
    divisor = a
  else
    divisor = gcd(b, mod(a, b))
  end if
end function gcd
```

```fortran
gcd(48, 18)   ! => 6
```

## `recursive` and `result`

In Fortran 2008, a procedure that calls itself must be declared `recursive`.
Without it, GFortran reports `Function 'sum_to' at (1) cannot be called recursively, as it is not RECURSIVE`.

A function normally returns its result in a variable with the function's own name.
A recursive function that calls itself directly also needs a `result` clause, which names a different result variable, since inside the function the name `sum_to` must refer to the function.
Without the clause, GFortran reports `'sum_to' at (1) is the name of a recursive function and so refers to the result variable. Use an explicit RESULT variable for direct recursion`.

The type of the result can be given before `function`, or declared on the result variable, but not both:

```fortran
recursive integer function sum_to(n) result(total)
```

```fortran
recursive function sum_to(n) result(total)
  integer, intent(in) :: n
  integer :: total
```

The `result` clause is not only for recursion: any function can have one, and many programmers use it everywhere, for a clearer name.

Fortran 2018 makes every procedure recursive by default, unless it is declared `non_recursive`.
GFortran 13 does not implement this yet, even with `-std=f2018`, so write `recursive` wherever a procedure calls itself.

## Recursive subroutines

A subroutine, from the [Subroutines concept][concept-subroutines], can be recursive too, with `call` instead of a function call:

```fortran
recursive subroutine countdown(n)
  integer, intent(in) :: n

  if (n < 0) return   ! return leaves the subroutine at once
  print *, n
  call countdown(n - 1)
end subroutine countdown
```

`call countdown(3)` prints `3`, `2`, `1` and `0`.
A subroutine needs no `result` clause, since it has no result.

## Several recursive calls

A procedure can call itself more than once.
The Fibonacci numbers are defined by `fib(0) = 0`, `fib(1) = 1`, and otherwise `fib(n) = fib(n - 1) + fib(n - 2)`:

```fortran
recursive integer function fib(n) result(f)
  integer, intent(in) :: n

  if (n < 2) then
    f = n
  else
    f = fib(n - 1) + fib(n - 2)
  end if
end function fib
```

```fortran
fib(10)   ! => 55
```

This follows the definition exactly, but it is very slow for larger `n`: each call makes two more, so the number of calls grows about 1.6 times with each step, and the same values are computed again and again.
A loop that keeps the last two values computes `fib(40)` with 40 additions instead of hundreds of millions of calls.

## Mutual recursion

Two procedures can call each other.
Both must then be `recursive`:

```fortran
recursive logical function is_even(n) result(even)
  integer, intent(in) :: n

  if (n == 0) then
    even = .true.
  else
    even = is_odd(n - 1)
  end if
end function is_even

recursive logical function is_odd(n) result(odd)
  integer, intent(in) :: n

  if (n == 0) then
    odd = .false.
  else
    odd = is_even(n - 1)
  end if
end function is_odd
```

```fortran
is_even(10)   ! => .true.
is_odd(7)     ! => .true.
```

## Recursion versus loops

Every recursive procedure can be rewritten as a loop, sometimes with extra bookkeeping, such as a stack of values still to do, and every loop as recursion.
In Fortran, a loop, from the [Loops concept][concept-loops], is usually the better choice when both are easy to write:

- Each call takes some memory, on the *call stack*, until it returns.
  Very deep recursion runs out of stack memory, and the program crashes with a segmentation fault and no useful message: with GFortran's default settings on Linux, `sum_to(10000000)` does this.
- A call costs more time than one step of a loop.

Some languages, such as Scheme and Elixir, promise to turn a *tail call*, a call that is the very last thing a function does, into a jump, so that tail recursion uses no extra memory.
Elm does the same when a function calls itself.
Fortran makes no such promise.
Do not count on the compiler doing it anyway: GFortran 13, even with `-O2`, keeps every call of a tail-recursive version of `sum_to`, and crashes for ten million calls.

Recursion is the better choice when the problem has a recursive structure that a loop would have to imitate, such as walking a tree, the linked structures of the [Pointers concept][concept-pointers], or algorithms that split a problem in two, such as quicksort.

## Local variables with a starting value

As the [Basics concept][concept-basics] explains, a local variable initialized in its declaration keeps its value between calls.
In a recursive procedure, such a variable is also shared by every active call, not copied for each one:

```fortran
recursive integer function count_calls(n) result(calls_so_far)
  integer, intent(in) :: n
  integer :: calls = 0    ! one variable, shared by every call

  calls = calls + 1
  if (n == 0) then
    calls_so_far = calls
  else
    calls_so_far = count_calls(n - 1)
  end if
end function count_calls
```

```fortran
count_calls(3)   ! => 4
count_calls(3)   ! => 8, since calls kept its value from the first time
```

To give each call its own copy, declare the variable without a starting value, and set it in an assignment.

## Large results

Recursive definitions such as the factorial grow very quickly.
A default `integer` holds values up to 2147483647, so `12!` is the largest factorial it can hold.
Beyond that, the multiplication overflows: GFortran gives no error, and `13!` comes out as `1932053504`, which is wrong.
The [Numbers concept][concept-numbers] describes the limits of each type, and the [Kinds concept][concept-kinds] shows how to declare larger integers.

## Recursion and `elemental`

In Fortran 2008, a procedure cannot be both `recursive` and `elemental`, from the [Elemental Procedures concept][concept-elemental-procedures]: GFortran rejects the combination with `-std=f2008`.
Fortran 2018 allows it.

## Further reading

- [Intel Fortran: RECURSIVE][web-intel-recursive]
- [Intel Fortran: FUNCTION][web-intel-function]
- [Wikipedia: Recursion (computer science)][wiki-recursion]
- [Wikipedia: Tail call][wiki-tail-call]
- [Wikipedia: Mutual recursion][wiki-mutual-recursion]

[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[concept-elemental-procedures]: https://exercism.org/tracks/fortran/concepts/elemental-procedures
[concept-kinds]: https://exercism.org/tracks/fortran/concepts/kinds
[concept-loops]: https://exercism.org/tracks/fortran/concepts/loops
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
[concept-pointers]: https://exercism.org/tracks/fortran/concepts/pointers
[concept-subroutines]: https://exercism.org/tracks/fortran/concepts/subroutines
[web-intel-function]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/function.html
[web-intel-recursive]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/recursive.html
[wiki-mutual-recursion]: https://en.wikipedia.org/wiki/Mutual_recursion
[wiki-recursion]: https://en.wikipedia.org/wiki/Recursion_(computer_science)
[wiki-tail-call]: https://en.wikipedia.org/wiki/Tail_call
