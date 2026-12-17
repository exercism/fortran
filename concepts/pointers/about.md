# About

A *pointer* is a variable that refers to another variable, its *target*.
Reading or changing the pointer reads or changes the target.
Fortran has had pointers since Fortran 90.

Fortran pointers are more limited than those of C and Go:

- there is no syntax to follow a pointer, such as C's `*p`: a pointer is used as if it were its target;
- there is no address-of operator, such as `&x`, and, as in Go but unlike C, no pointer arithmetic;
- a pointer can refer only to a variable declared with `target`, or to another pointer's target, or to a target created by `allocate`.

They are closer to references in Python and Java, which also need no special syntax.
The difference is assignment: in Python and Java, assigning to a variable makes it refer to another object, while in Fortran `=` changes the target, and only `=>` makes the pointer refer to another one.

## Pointers and targets

The `pointer` attribute declares a pointer, and the `target` attribute marks a variable that a pointer may refer to:

```fortran
integer, target :: votes
integer, pointer :: counter => null()
```

A pointer is always in one of three states:

- *associated*: it refers to a target;
- *disassociated*: it refers to nothing, like `NULL` in C or `nil` in Go;
- *undefined*: nobody knows, which is how a pointer starts unless its declaration says otherwise.

`=> null()` in the declaration makes the pointer start disassociated.
An undefined pointer cannot even be tested: passing it to `associated` is an error, and the result is meaningless.
So give every pointer a starting value, or point it somewhere before using it.

The `target` attribute is required: it marks the variables that a pointer might change, so that the compiler can optimize every other variable freely.
`p => x`, where `x` has neither `target` nor `pointer`, is a compile error: `Pointer assignment target is neither TARGET nor POINTER`.

## Pointer assignment: `=>` versus `=`

`=>` makes a pointer refer to a target, and `=` copies a value:

```fortran
integer, target :: x, y
integer, pointer :: p => null(), q => null()

x = 1
y = 2
p => x       ! p refers to x
p = 5        ! x => 5
q => p       ! q refers to p's target, x: not to p itself
p => y       ! p refers to y, and q still refers to x
q = p        ! copies 2 into x
x            ! => 2
```

`q => p` makes `q` refer to whatever `p` refers to at that moment.
There are no pointers to pointers: changing `p` afterwards does not change `q`.

Using a pointer that is not associated, as in `p = 5` with `p` disassociated, is an error that usually crashes the program with a segmentation fault.

## `associated`, `null()` and `nullify`

The intrinsic function `associated(p)` returns `.true.` if `p` is associated.
With a second argument, `associated(p, t)` returns `.true.` if `p` refers to the target `t`:

```fortran
p => x
associated(p)      ! => .true.
associated(p, x)   ! => .true.
associated(p, y)   ! => .false.
```

There are two ways to disassociate a pointer:

```fortran
p => null()
nullify(p)
```

`null()` is a function that returns a disassociated pointer, so it can also be passed as an argument, or used as a starting value.
`nullify` is a statement, and can take several pointers at once: `nullify(p, q)`.

## Allocating a target

`allocate(p)` creates a new, nameless target, and makes `p` refer to it:

```fortran
integer, pointer :: p => null()

allocate(p)
p = 42
deallocate(p)   ! frees the target, and disassociates p
```

This is the same `allocate` statement as for allocatable arrays, in the [Allocatable Arrays concept][concept-allocatable-arrays], and it can take `stat=` in the same way.
But there is an important difference.
An allocatable variable is freed automatically when it goes out of scope, and is never shared.
An allocated target belongs to no variable: it lasts until `deallocate`, however many pointers refer to it, or none.

This brings the classic problems of pointers in C:

- a *memory leak*: if the last pointer to an allocated target is pointed elsewhere, nothing can free the target any more;
- a *dangling pointer*: after `deallocate(p)`, any other pointer that referred to the same target still seems associated, but refers to freed memory.

```fortran
allocate(p)
q => p
deallocate(p)
associated(p)   ! => .false.
! q is now undefined: using it is an error, and associated(q) cannot tell
```

The same happens when a pointer refers to a local variable of a procedure that has returned.

For that reason, prefer `allocatable` to `pointer` whenever a variable only needs memory of a size chosen at run time.
Use a pointer only when you need several names for the same data, or a data structure that refers to itself.

## Pointers to derived types

A pointer to a derived type, from the [Derived Types concept][concept-derived-types], reaches its components with `%`, as the type's variables do:

```fortran
type(person), pointer :: someone => null()

allocate(someone)
someone%name = "Ada"
someone%age = 36
```

A pointer can also be declared with `class`, as a polymorphic variable, from the [Type Extension concept][concept-type-extension].
It can then refer to a value of any type in the family:

```fortran
class(animal), pointer :: pet => null()

allocate(dog :: pet)
```

## Pointer components and linked structures

A component of a derived type can be a pointer, even to the type that contains it.
This builds data structures such as linked lists and trees:

```fortran
type :: node
  integer :: value
  type(node), pointer :: next => null()
end type node
```

A component cannot be of its own type unless it is a pointer (or, from Fortran 2008, `allocatable`).
Here `=> null()` is the component's default value, as in the [Derived Types concept][concept-derived-types], so every new node starts with no next node.

A loop follows the list until it reaches a disassociated pointer:

```fortran
type(node), pointer :: head => null(), item => null()

allocate(head)
head%value = 1
allocate(head%next)
head%next%value = 2

item => head
do while (associated(item))
  print *, item%value   ! prints 1, then 2
  item => item%next
end do
```

## Pointers to arrays

A pointer to an array is declared with `:` for each dimension, and can refer to a whole array or to a section of one, from the [Arrays concept][concept-arrays]:

```fortran
integer, target :: a(5)
integer, pointer :: row(:) => null()

a = [1, 2, 3, 4, 5]
row => a(2:4)
row(1) = 0     ! changes a(2)
a              ! => [1, 0, 3, 4, 5]
size(row)      ! => 3
```

A pointer to a section has indices that start at 1, whatever part of the array it refers to.
A pointer to a whole array keeps the array's own bounds: after `row => a`, with `a` declared as `a(0:4)`, `row(0)` is `a(0)`.
A section with a step, such as `a(1:5:2)`, works too: the pointer then refers to elements that are not next to each other in memory.

`allocate(row(10))` creates a new array of 10 elements for the pointer.

## Pointers and procedures

A function can return a pointer, if its result has the `pointer` attribute.
The caller must use `=>` for the result:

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

```fortran
p => higher(x, y)   ! p refers to x or y
```

With `p = higher(x, y)` instead, the value is copied into the target that `p` already refers to.
If `p` does not refer to anything, the program crashes.
And if a function allocates a new target for its result, a caller that uses `=` leaks that target, since nothing refers to it any more.

A dummy argument can be a pointer.
Its `intent` then applies to the pointer, its association, and not to the value of its target:

| Declaration | Can change the target's value | Can change what the pointer refers to |
| ----------- | ----------------------------- | ------------------------------------- |
| `pointer, intent(in)` | yes | no |
| `pointer, intent(inout)` | yes | yes, and the caller's pointer follows |
| `pointer, intent(out)` | yes | yes; the pointer starts undefined |

So a subroutine can add a node to the front of the linked list above, by making the caller's pointer refer to the new node:

```fortran
subroutine add_first(head, value)
  type(node), pointer, intent(inout) :: head
  integer, intent(in) :: value
  type(node), pointer :: new_node

  allocate(new_node)
  new_node%value = value
  new_node%next => head
  head => new_node
end subroutine add_first
```

```fortran
call add_first(head, 0)   ! the list is now 0, 1, 2
```

The actual argument for a pointer dummy must itself be a pointer.
Fortran 2008 relaxes this for an `intent(in)` pointer, which also accepts a variable with the `target` attribute.

An ordinary dummy argument, without `pointer`, can receive a pointer too: it receives the pointer's target, which must then be associated.

## A pitfall: `=> null()` in a procedure

As the [Basics concept][concept-basics] explains, a local variable initialized in its declaration keeps its value between calls.
The same is true of a local pointer declared with `=> null()`: it is disassociated only before the first call, and keeps its association from one call to the next.

```fortran
integer function calls()
  integer, pointer :: total => null()

  if (.not. associated(total)) then
    allocate(total)
    total = 0
  end if
  total = total + 1
  calls = total
end function calls
```

Here the three calls `calls()`, `calls()`, `calls()` return `1`, `2` and `3`.
Inside a procedure, to start every call with a disassociated pointer, declare it without a starting value, then `nullify` it as the first statement.

## Further reading

- [Intel Fortran: POINTER][web-intel-pointer]
- [Intel Fortran: TARGET][web-intel-target]
- [Intel Fortran: Pointer assignments][web-intel-pointer-assignments]
- [GNU Fortran: ASSOCIATED][ref-gfortran-associated]
- [GNU Fortran: NULL][ref-gfortran-null]
- [Wikipedia: Pointer (computer programming)][wiki-pointer]
- [Wikipedia: Dangling pointer][wiki-dangling-pointer]
- [Wikipedia: Linked list][wiki-linked-list]

[concept-allocatable-arrays]: https://exercism.org/tracks/fortran/concepts/allocatable-arrays
[concept-arrays]: https://exercism.org/tracks/fortran/concepts/arrays
[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[concept-derived-types]: https://exercism.org/tracks/fortran/concepts/derived-types
[concept-type-extension]: https://exercism.org/tracks/fortran/concepts/type-extension
[ref-gfortran-associated]: https://gcc.gnu.org/onlinedocs/gfortran/ASSOCIATED.html
[ref-gfortran-null]: https://gcc.gnu.org/onlinedocs/gfortran/NULL.html
[web-intel-pointer]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/pointer-fortran.html
[web-intel-pointer-assignments]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/pointer-assignments.html
[web-intel-target]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/target.html
[wiki-dangling-pointer]: https://en.wikipedia.org/wiki/Dangling_pointer
[wiki-linked-list]: https://en.wikipedia.org/wiki/Linked_list
[wiki-pointer]: https://en.wikipedia.org/wiki/Pointer_(computer_programming)
