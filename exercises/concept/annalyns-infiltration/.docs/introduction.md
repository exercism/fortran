# Introduction

## Booleans

### The `logical` type

Fortran's type for true and false is called `logical`.
It has two values, written `.true.` and `.false.`, with a dot at each end.

```fortran
logical :: is_open

is_open = .true.
```

A `logical` is not a number: you cannot use `1` and `0` in place of `.true.` and `.false.`.

### Logical operators

The operators are words between dots, too:

- `.not.` is true if its operand is false.
- `.and.` is true if both its operands are true.
- `.or.` is true if either of its operands is true, or both are.
- `.eqv.` is true if its operands have the same value.
- `.neqv.` is true if its operands have different values.

```fortran
.not. .true.           ! => .false.
.true. .and. .false.   ! => .false.
.true. .or. .false.    ! => .true.
.false. .eqv. .false.  ! => .true.
.true. .neqv. .false.  ! => .true.
```

You cannot compare two logicals with `==`: use `.eqv.` instead.

When an expression mixes operators, `.not.` is applied first, then `.and.`, then `.or.`, and last `.eqv.` and `.neqv.`.
So `.not.` can follow another operator, and applies only to the value after it:

```fortran
.true. .and. .not. .false.  ! => .true.
```

Parentheses make the meaning clear:

```fortran
.true. .or. (.true. .and. .false.)  ! => .true.
(.true. .or. .true.) .and. .false.  ! => .false.
```

### Logical functions

A function can return a `logical`, and take `logical` arguments:

```fortran
logical function can_vote(is_adult, is_citizen)
  logical, intent(in) :: is_adult
  logical, intent(in) :: is_citizen

  can_vote = is_adult .and. is_citizen
end function can_vote
```

```fortran
can_vote(.true., .true.)   ! => .true.
can_vote(.true., .false.)  ! => .false.
```
