# About

## Comparison operators

Fortran has six [comparison operators][ref-fortran-operators], also called relational operators.
Each compares two numbers, and gives a `logical` result, from the [Booleans concept][concept-booleans].

| Operator | Meaning                  | Older form |
| -------- | ------------------------ | ---------- |
| `==`     | equal to                 | `.eq.`     |
| `/=`     | not equal to             | `.ne.`     |
| `<`      | less than                | `.lt.`     |
| `<=`     | less than or equal to    | `.le.`     |
| `>`      | greater than             | `.gt.`     |
| `>=`     | greater than or equal to | `.ge.`     |

```fortran
1 < 3    ! => .true.
3 > 3    ! => .false.
3 <= 3   ! => .true.
2 == 2   ! => .true.
2 /= 2   ! => .false.
```

"Not equal" is `/=`, which looks like the mathematical sign ≠.
It is not `!=`, as in C, Java, JavaScript and Python: in Fortran, `!` starts a comment, so `n != 0` is a syntax error.

The older forms, such as `.eq.` and `.lt.`, come from FORTRAN 77 and earlier, which had no `==` or `<`.
They still work, and you will see them in old code, but modern code uses the symbols.

A comparison is an expression like any other, so its result can be stored in a `logical` variable:

```fortran
logical :: is_late

is_late = minutes > 30
```

### Comparing different types

When a comparison mixes an `integer` with a `double precision`, the integer is converted first, as in arithmetic from the [Numbers concept][concept-numbers]:

```fortran
1 == 1.0d0          ! => .true.
7 / 2.0d0 == 3.5d0  ! => .true.
7 / 2 == 3.5d0      ! => .false., since 7 / 2 is 3
```

Two logicals cannot be compared with `==` or `/=`: use `.eqv.` and `.neqv.`, from the [Booleans concept][concept-booleans].

Comparing floating-point numbers with `==` is unreliable, since their arithmetic has small rounding errors.
As the [Numbers concept][concept-numbers] explains, check instead that their difference is smaller than some tolerance:

```fortran
0.1d0 + 0.2d0 == 0.3d0                ! => .false.
abs((0.1d0 + 0.2d0) - 0.3d0) < 1d-12  ! => .true.
```

GFortran warns about such a comparison: `Equality comparison for REAL(8) at (1) [-Wcompare-reals]`.

`==` and the other operators also compare strings, which the [Strings concept][concept-strings] introduces.

### Precedence

Comparison operators are applied after the arithmetic operators, and before the logical operators.
So neither side of these needs parentheses:

```fortran
n + 1 > 2 * n            ! the same as (n + 1) > (2 * n)
n > 0 .and. n < 10       ! the same as (n > 0) .and. (n < 10)
```

### No chained comparisons

In mathematics, and in Python and Julia, `1 <= n <= 5` checks that `n` is between 1 and 5.
In Fortran it is a compile error, since `1 <= n` is a `logical`, which cannot be compared with `5`.
Write two comparisons, joined by `.and.`:

```fortran
1 <= n .and. n <= 5
```

## The `if` construct

An [`if` construct][ref-fortran-if] runs a block of statements only when a condition is true:

```fortran
if (temperature > 30) then
  fan_speed = 3
end if
```

The condition is always in parentheses, and must be a scalar `logical`.
Unlike C or Python, Fortran has no idea of "truthiness": `if (n)`, where `n` is an `integer`, is a compile error.

An `else` block runs when the condition is false:

```fortran
if (temperature > 30) then
  fan_speed = 3
else
  fan_speed = 0
end if
```

Any number of `else if` blocks can test further conditions.
Fortran tests the conditions from top to bottom, and runs only the block of the first one that is true.
The `else` block, if there is one, comes last, and runs only if none of them is true.

```fortran
integer function sign_of(n)
  integer, intent(in) :: n

  if (n < 0) then
    sign_of = -1
  else if (n == 0) then
    sign_of = 0
  else
    sign_of = 1
  end if
end function sign_of

! sign_of(-5)  ! => -1
! sign_of(0)   ! => 0
! sign_of(42)  ! => 1
```

Some details of the syntax:

- `then` is required after each condition of an `if` and `else if`, but not after `else`.
- `else if` and `end if` can also be written as one word, `elseif` and `endif`.
- Indenting the blocks is not required, but makes the code much easier to read.
  This track uses two spaces.

Blocks can be nested, one inside another:

```fortran
if (n > 0) then
  if (mod(n, 2) == 0) then
    category = 2   ! positive and even
  else
    category = 1   ! positive and odd
  end if
end if
```

### Guarding a calculation

As the [Booleans concept][concept-booleans] explains, Fortran does not promise to skip the right side of `.and.` when the left side is false.
So `n /= 0 .and. 100 / n > 5` may still divide by zero.

Where one test must come before another, nest them:

```fortran
if (n /= 0) then
  if (100 / n > 5) then
    ! ...
  end if
end if
```

### Naming an `if` construct

An `if` construct can be given a name.
The name must then also follow its `end if`, and may also appear after `else`, and after the `then` of each `else if`:

```fortran
check_sign: if (n > 0) then
  ! ...
else if (n < 0) then check_sign
  ! ...
else check_sign
  ! ...
end if check_sign
```

Names are rarely needed for `if`, but can make long or deeply nested blocks easier to follow.
They are more useful for loops, as the [Loops concept][concept-loops] explains.

## The `if` statement

For a single statement, there is a shorter form, the `if` statement, on one line, without `then` or `end if`:

```fortran
if (n < 0) n = 0
```

The statement runs only if the condition is true.
It cannot have an `else`.
It must be a single statement, which cannot be another `if`, and cannot start a block, such as `if (n > 0) then`.

## Conditionals in functions

A common pattern in a function is to set the result in every branch:

```fortran
double precision function shipping_cost(weight)
  double precision, intent(in) :: weight

  if (weight <= 1.0d0) then
    shipping_cost = 5.0d0
  else if (weight <= 10.0d0) then
    shipping_cost = 12.0d0
  else
    shipping_cost = 30.0d0
  end if
end function shipping_cost
```

Another is to set a default first, then change it where needed:

```fortran
double precision function ticket_price(age)
  integer, intent(in) :: age

  ticket_price = 12.0d0
  if (age < 12) ticket_price = 6.0d0
end function ticket_price

! ticket_price(8)   ! => 6.0d0
! ticket_price(30)  ! => 12.0d0
```

Make sure that every path through the function sets the result.
If one does not, for example an `if` with no `else`, the function returns whatever value happens to be in memory, which is a bug.
The compiler does not always warn about it.

## No conditional expression

Many languages have a conditional expression, which chooses between two values, such as `test ? a : b` in C, Java and JavaScript, or `a if test else b` in Python.
Fortran 2008 has none: `if` is a statement, not an expression, and has no value.

The built-in function [`merge`][ref-gfortran-merge], from the [Booleans concept][concept-booleans], does a similar job for simple values:

```fortran
merge(0, n, n < 0)  ! => 0 if n is negative, otherwise n
```

But it is a function, so both values may be evaluated, whichever is chosen, and it cannot guard a calculation.
For a choice that must not evaluate one of the values, such as one that would divide by zero, use an `if` construct.

The Fortran 2023 standard adds a conditional expression, written `(test ? a : b)`, but it is not part of Fortran 2008, which this track uses.

## Choosing among many values

When a long chain of `else if` blocks compares one value with several constants, a `select case` construct is often clearer.
The [Select Case concept][concept-select-case] explains it.

## The arithmetic `if`

Very old code may contain an *arithmetic `if`*, such as `if (x) 10, 20, 30`, which jumps to one of three numbered statements, depending on whether `x` is negative, zero or positive.
It was declared obsolescent in Fortran 90, and deleted from the standard in Fortran 2018.
Never use it in new code.

[concept-booleans]: https://exercism.org/tracks/fortran/concepts/booleans
[concept-loops]: https://exercism.org/tracks/fortran/concepts/loops
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
[concept-select-case]: https://exercism.org/tracks/fortran/concepts/select-case
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
[ref-fortran-if]: https://fortran-lang.org/learn/quickstart/operators_control_flow/#conditional-construct-if
[ref-fortran-operators]: https://fortran-lang.org/learn/quickstart/operators_control_flow/#logical-operators
[ref-gfortran-merge]: https://gcc.gnu.org/onlinedocs/gfortran/MERGE.html
