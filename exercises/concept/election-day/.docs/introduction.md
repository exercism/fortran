# Introduction

## Pointers

A *pointer* is a variable that refers to another variable, its *target*.
Reading or changing the pointer reads or changes the target.

### Pointers and targets

A pointer is declared with the `pointer` attribute.
A variable that a pointer may refer to needs the `target` attribute:

```fortran
integer, target :: votes
integer, pointer :: counter => null()
```

`=> null()` makes the pointer start *disassociated*: it does not refer to anything yet.
Without it, a pointer starts *undefined*.
Even asking whether an undefined pointer refers to anything is an error.

So give every pointer in a module or a program the starting value `=> null()`.
Inside a procedure, a starting value applies only before the first call, as the [Loops concept][concept-loops] explains for other variables.
There, make a local pointer refer to something before using it.

### `=>` and `=`

`=>`, *pointer assignment*, makes a pointer refer to a target:

```fortran
votes = 3
counter => votes
```

From then on, using `counter` means using `votes`.
There is no special syntax to follow a pointer, as there is in C and Go, where `*counter` is the target:

```fortran
counter          ! => 3, the value of votes
counter = 5      ! changes votes
votes            ! => 5
```

So the two assignments do very different things:

- `p => x` changes which variable `p` refers to;
- `p = x` copies the value of `x` into the variable that `p` already refers to.

Using a pointer that does not refer to anything, as in `counter = 5` while `counter` is disassociated, usually crashes the program.

### `associated` and `null()`

The intrinsic function `associated` returns `.true.` if a pointer refers to something:

```fortran
integer, pointer :: p => null()

associated(p)          ! => .false.
p => votes
associated(p)          ! => .true.
associated(p, votes)   ! => .true., since p refers to votes
p => null()
associated(p)          ! => .false. again
```

With a second argument, `associated` checks whether the pointer refers to that particular target.

### Allocating a target

A pointer does not need an existing variable to refer to.
The `allocate` statement, from the [Allocatable Arrays concept][concept-allocatable-arrays], creates a new, nameless target for it:

```fortran
integer, pointer :: p => null()

allocate(p)   ! p now refers to a new integer
p = 42
```

The new target lasts until the program frees it with `deallocate(p)`, even after the procedure that allocated it has returned.

The same works for a derived type, such as the `person` type of the [Derived Types concept][concept-derived-types], with a `name` and an `age`.
`%` picks out a component through the pointer, as it does for a variable of the type:

```fortran
type(person), pointer :: someone => null()

allocate(someone)
someone%name = "Ada"
someone%age = 36
```

### Pointers and procedures

A dummy argument can be a pointer.
Then its `intent` applies to the pointer itself, not to its target:

- `integer, pointer, intent(in) :: p`: the procedure cannot change what `p` refers to, but it can still change the value of the target;
- `integer, pointer, intent(inout) :: p`: the procedure can also make `p` refer to something else with `=>`, and the caller's pointer then refers to the same thing.

```fortran
subroutine reset(score)
  integer, pointer, intent(in) :: score

  score = 0           ! changes the caller's target
end subroutine reset

subroutine disconnect(score)
  integer, pointer, intent(inout) :: score

  score => null()     ! changes the caller's pointer, and leaves its target alone
end subroutine disconnect
```

The argument passed must be a pointer, or, for an `intent(in)` pointer, a variable with the `target` attribute.

A function can also return a pointer, by giving its result the `pointer` attribute.
This one returns a pointer to whichever target has the higher value:

```fortran
function higher(a, b) result(best)
  integer, pointer, intent(in) :: a
  integer, pointer, intent(in) :: b
  integer, pointer :: best

  if (a >= b) then
    best => a
  else
    best => b
  end if
end function higher
```

The caller uses `=>`, so that its own pointer refers to the same target as the result:

```fortran
integer, target :: x, y
integer, pointer :: p => null()

x = 10
y = 25
p => higher(x, y)   ! p refers to y
p                   ! => 25
```

The target must still exist after the function returns.
A target made by `allocate` does, but a local variable of the function does not, so never return a pointer to one.

[concept-allocatable-arrays]: https://exercism.org/tracks/fortran/concepts/allocatable-arrays
[concept-loops]: https://exercism.org/tracks/fortran/concepts/loops
[concept-derived-types]: https://exercism.org/tracks/fortran/concepts/derived-types
