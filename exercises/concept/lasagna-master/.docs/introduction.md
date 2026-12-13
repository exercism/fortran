# Introduction

## Subroutines

A function computes one result, and is used in an expression.
A *subroutine* has no result.
Instead, it is run with a `call` statement, and passes its results back through its arguments.

### Writing and calling a subroutine

A subroutine is written like a function, with `subroutine` in place of `function` and no result type:

```fortran
subroutine split_time(total_minutes, hours, minutes)
  integer, intent(in) :: total_minutes
  integer, intent(out) :: hours
  integer, intent(out) :: minutes

  hours = total_minutes / 60
  minutes = mod(total_minutes, 60)
end subroutine split_time
```

The caller passes its own variables for `hours` and `minutes`, and the subroutine sets them:

```fortran
integer :: h, m

call split_time(135, h, m)
! h => 2
! m => 15
```

A subroutine goes after `contains` in a module, alongside the functions.
It cannot be used in an expression, so `h = split_time(135, h, m)` is a compile error.

### Intent

Each argument's intent says what the subroutine does with it:

- `intent(in)`: the subroutine only reads the argument.
- `intent(out)`: the subroutine sets the argument, and passes the value back to the caller.
  The argument has no value when the subroutine starts, so set it before reading it.
- `intent(inout)`: the subroutine reads the argument, can change it, and passes the new value back.

An assignment to an `intent(out)` or `intent(inout)` argument changes the caller's own variable.
This differs from C, Java, JavaScript, Python and Go, where assigning to a parameter never changes the caller's variable.

The caller must pass a variable for an `intent(out)` or `intent(inout)` argument, since the subroutine will change it.
A constant or an expression, such as `5` or `n + 1`, is a compile error.

### Several results

A subroutine can pass back several results, each through an `intent(out)` argument, as `split_time` does with `hours` and `minutes`.
They can be of different types.

### Changing an array

An array argument with `intent(inout)` lets a subroutine change the caller's array in place:

```fortran
subroutine add_bonus(scores, bonus)
  integer, intent(inout) :: scores(:)
  integer, intent(in) :: bonus
  integer :: i

  do i = 1, size(scores)
    scores(i) = scores(i) + bonus
  end do
end subroutine add_bonus

integer :: team(3)

team = [4, 7, 9]
call add_bonus(team, 5)
! team => [9, 12, 14]
```

An array argument with `intent(out)` lets a subroutine fill an array that the caller has declared.
The caller's array must already have the right size, and `size` gives it inside the subroutine.

### Functions or subroutines?

Use a function when a procedure computes a single value from arguments that are all `intent(in)`.
Use a subroutine when it has several results, or changes its arguments.

### Arrays of strings

An array can hold strings, all with the same length.
As an argument, `character(len=*)` takes the length from the caller's array:

```fortran
character(len=*), intent(in) :: names(:)
```

`names(2)` is then the second string, and `names(2) == "Ada"` compares it with `"Ada"`, ignoring the blanks at its end.
Assigning a string to an element pads it with blanks, or cuts it short, to the element's length, as for any `character` variable.

In an array constructor, all the strings must have the same length, unless the constructor starts with their type.
Then shorter strings are padded with blanks:

```fortran
[character(len=6) :: "Ada", "Grace", "Alan"]   ! => ["Ada   ", "Grace ", "Alan  "]
```
