# About

## The `logical` type

Fortran's [boolean][wiki-boolean] type is called `logical`.
It has two values, written `.true.` and `.false.`, with a dot at each end.

```fortran
logical :: is_open
logical, parameter :: debug = .false.

is_open = .true.
```

Fortran ignores case here too, so `.TRUE.` is the same value, but modern code is in lowercase.

`print *,` shows the two values as `T` and `F`.

## Logicals are not numbers

In some languages, true and false are numbers in disguise.
In C, `0` counts as false and any other number as true, and in Python, `True + 1` is `2`.

In Fortran, `logical` and `integer` are separate types, and the compiler does not convert one to the other.
Each of these is a compile error:

```fortran
integer :: n
logical :: flag

flag = 1         ! Error: Cannot convert INTEGER(4) to LOGICAL(4)
n = flag + 1     ! Error: Operands of binary numeric operator '+' are LOGICAL(4)/INTEGER(4)
```

The `(4)` in these messages is the *kind* of each type, which the [Kinds concept][concept-kinds] explains.

When you do need a number, the built-in function [`merge`][ref-gfortran-merge] chooses between two values.
It returns its first argument if its third argument is true, and its second argument otherwise:

```fortran
merge(1, 0, .true.)   ! => 1
merge(1, 0, .false.)  ! => 0
```

## Logical operators

Fortran has five [logical operators][ref-fortran-logical-operators].
Like the values, each is a word between dots.

| Operator | Meaning                          | Other languages                                 |
| -------- | -------------------------------- | ----------------------------------------------- |
| `.not.`  | true if its operand is false     | `!` in C, Java and JavaScript; `not` in Python |
| `.and.`  | true if both operands are true   | `&&` in C, Java and JavaScript; `and` in Python |
| `.or.`   | true if either operand is true   | `\|\|` in C, Java and JavaScript; `or` in Python |
| `.eqv.`  | true if both operands are equal  | `==` on booleans                                |
| `.neqv.` | true if the operands are unequal | `!=` on booleans                                |

```fortran
.not. .true.          ! => .false.
.true. .and. .false.  ! => .false.
.true. .or. .false.   ! => .true.
.true. .eqv. .true.   ! => .true.
.true. .neqv. .true.  ! => .false.
```

### `.eqv.` and `.neqv.`

Comparing two logicals with `==` or `/=`, as you would in many languages, is a compile error:

```text
Error: Logicals at (1) must be compared with .eqv. instead of ==
```

Use `.eqv.` and `.neqv.` instead.

`.neqv.` is the same as [exclusive or][wiki-xor]: true when exactly one of its operands is true.
Fortran 2008 has no separate `.xor.` operator.

Comparing a logical with `.true.`, as in `flag .eqv. .true.`, gives the same value as `flag` itself, so just write `flag`.

### Precedence

When an expression has more than one operator, Fortran applies them in this order:

1. `.not.`
2. `.and.`
3. `.or.`
4. `.eqv.` and `.neqv.`, from left to right

So `.not.` is applied first, and `.and.` comes before `.or.`, as `*` comes before `+` in arithmetic:

```fortran
.true. .or. .true. .and. .false.    ! => .true.
(.true. .or. .true.) .and. .false.  ! => .false.
.not. .false. .and. .false.         ! => .false.
```

The rules are easy to misread, so use parentheses whenever an expression mixes operators.

All the comparison operators, such as `==` and `<`, from the [Conditionals concept][concept-conditionals], are applied before the logical operators, so a comparison never needs parentheses before `.and.` or `.or.`.

### Pitfall: `.not. .not.`

Two `.not.` operators cannot follow each other:

```fortran
.not. .not. flag    ! Error: The name 'not' cannot be used as a defined operator
.not. (.not. flag)  ! => flag
```

The compiler's message is confusing: it reads the second `.not.` as the name of an operator you might have defined yourself.

`.not.` can follow any of the other operators, as in `.true. .and. .not. .false.`, but not another `.not.`.

## Logical functions

A function can return a `logical` result, just as it returns an `integer` in the [Basics concept][concept-basics]:

```fortran
logical function can_vote(is_adult, is_citizen)
  logical, intent(in) :: is_adult
  logical, intent(in) :: is_citizen

  can_vote = is_adult .and. is_citizen
end function can_vote

! can_vote(.true., .true.)   ! => .true.
! can_vote(.true., .false.)  ! => .false.
```

A name that reads as a yes-or-no question, such as `is_adult` or `can_vote`, makes the meaning of a logical clear.

## No short-circuit evaluation

In C, Java, JavaScript and Python, `&&` and `||` (or `and` and `or`) use [short-circuit evaluation][wiki-short-circuit]: they evaluate the left operand first, and skip the right one when the answer is already known.

Fortran makes no such promise.
The standard lets the compiler evaluate the operands of `.and.` and `.or.` in any order, and skip an operand only if the answer is already known without it.
It may skip one operand, or evaluate both, and it can differ from one compiler, or one optimization setting, to the next.

So in `a .and. b`, never rely on `b` being skipped when `a` is false, for example to guard against something that is unsafe to compute.
This test, which uses comparisons from the [Conditionals concept][concept-conditionals], may still divide by zero when `n` is `0`:

```fortran
n /= 0 .and. 100 / n > 5
```

Equally, if `b` is a call to a function that does something else as well, such as printing, do not rely on it being called.

Where the order matters, test the first condition with an `if` statement, from the [Conditionals concept][concept-conditionals], and the second only inside it.

## Kinds

Like `integer`, `logical` comes in more than one kind, which the [Kinds concept][concept-kinds] explains.
The default kind is all that this track needs.

[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[concept-kinds]: https://exercism.org/tracks/fortran/concepts/kinds
[ref-fortran-logical-operators]: https://fortran-lang.org/learn/quickstart/operators_control_flow/#logical-operators
[ref-gfortran-merge]: https://gcc.gnu.org/onlinedocs/gfortran/MERGE.html
[wiki-boolean]: https://en.wikipedia.org/wiki/Boolean_data_type
[wiki-short-circuit]: https://en.wikipedia.org/wiki/Short-circuit_evaluation
[wiki-xor]: https://en.wikipedia.org/wiki/Exclusive_or
