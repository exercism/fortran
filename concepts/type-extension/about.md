# About

A new derived type can *extend* an existing one: it starts with all the components and type-bound procedures of the existing type, and can add more of its own.
This is what Python, Java and C++ call [inheritance][wiki-inheritance].
Fortran added it in Fortran 2003, together with type-bound procedures, from the [Type-Bound Procedures concept][concept-type-bound-procedures], and polymorphism.

## Extending a type

The `extends` attribute names the type to extend, the *parent type*:

```fortran
type :: animal
  character(len=:), allocatable :: name
contains
  procedure :: describe
end type animal

type, extends(animal) :: bird
  logical :: can_fly = .true.
end type bird
```

A `bird` has every component and binding of `animal`, and adds its own component `can_fly`:

```fortran
type(bird) :: polly

polly%name = "Polly"
polly%can_fly       ! => .true.
polly%describe()    ! => "Polly is an animal"
```

A type can extend only one parent, unlike C++ and Python, which allow several.
But the parent can itself extend another type, to any depth: a `parrot` could extend `bird`.

### The parent component

An extended type also has a component named after its parent type, which holds all the inherited components together:

```fortran
polly%animal          ! a value of type animal
polly%animal%name     ! => "Polly", the same as polly%name
```

This is useful to pass the `animal` part of a `bird` to a procedure that takes exactly a `type(animal)`.

### Structure constructors

The structure constructor of an extended type takes the inherited components first, then the new ones:

```fortran
polly = bird(name="Polly", can_fly=.false.)
```

Keywords are the safest way to call it.
The standard also allows values by position, such as `bird("Polly", .false.)`, or a whole parent value, such as `bird(animal("Polly"), .false.)`.
But GFortran 13 rejects the first form, with `Too many components in structure constructor`, when the parent type has a deferred-length string component, as `animal` does.

## Overriding a binding

An extended type can replace an inherited procedure with its own, by binding a new procedure under the same name:

```fortran
type, extends(animal) :: bird
  logical :: can_fly = .true.
contains
  procedure :: describe => bird_describe
end type bird

...

function describe(self) result(text)
  class(animal), intent(in) :: self
  character(len=:), allocatable :: text

  text = self%name // " is an animal"
end function describe

function bird_describe(self) result(text)
  class(bird), intent(in) :: self
  character(len=:), allocatable :: text

  if (self%can_fly) then
    text = self%name // " is a bird that flies"
  else
    text = self%name // " is a bird that walks"
  end if
end function bird_describe
```

The overriding procedure must have the same arguments as the procedure it overrides: the same number, in the same order, with the same names, types and intents, and the same type of result.
Only the passed object changes, to `class(bird)`, so that the procedure can use the components that `bird` adds.
A different argument name is a compile error, such as `Dummy argument 'count' of 'sound' at (1) should be named 'times' as to match the corresponding argument of the overridden procedure`.

In Fortran, every binding can be overridden by default, as methods can in Java and Python.
C++ and C# allow it only for methods declared `virtual`.
The opposite attribute, `non_overridable`, forbids extensions to override a binding:

```fortran
procedure, non_overridable :: describe
```

### Calling the parent's procedure

An overriding procedure often wants to do what the parent's procedure does, and then a little more.
It can call it through the parent component, which is not polymorphic, so it always runs the parent's binding:

```fortran
text = self%animal%describe() // ", with wings"
```

Alternatively, it can call the parent's procedure by its own name, as `describe(self)`.
This is the only way when the parent type is abstract (see below), since a binding cannot be called on a value of an abstract type.
Python uses `super()` for this, Java uses `super`, and C# uses `base`.

## Polymorphism

A dummy argument declared `class(animal)` accepts a value of type `animal` or of any type that extends it.
When the procedure calls a binding on it, the binding of the actual argument's own type runs:

```fortran
function introduce(first, second) result(text)
  class(animal), intent(in) :: first
  class(animal), intent(in) :: second
  character(len=:), allocatable :: text

  text = first%describe() // ", and " // second%describe()
end function introduce
```

Here, `polly` is a `type(bird)` variable, and `rex` a `type(animal)`:

```fortran
polly = bird(name="Polly", can_fly=.true.)
rex = animal(name="Rex")

introduce(polly, rex)   ! => "Polly is a bird that flies, and Rex is an animal"
```

`introduce` does not need to know about birds: it works for every kind of animal, even those defined after it was written.
This is [polymorphism][wiki-polymorphism], and choosing the procedure while the program runs is called *dynamic dispatch*.

A dummy argument declared `type(animal)`, on the other hand, accepts only an `animal`.
Passing a `bird` is a compile error, `Type mismatch in argument 'a' at (1); passed TYPE(bird) to TYPE(animal)`, but passing `polly%animal` works.

## Abstract types and deferred bindings

An `abstract` type is only a template for other types:

```fortran
type, abstract :: animal
  character(len=:), allocatable :: name
contains
  procedure(sound_interface), deferred :: sound
  procedure :: describe
end type animal

abstract interface
  function sound_interface(self) result(noise)
    import :: animal
    class(animal), intent(in) :: self
    character(len=:), allocatable :: noise
  end function sound_interface
end interface
```

No variable can have an abstract type: `type(animal) :: a` is a compile error, `'a' at (1) is of the ABSTRACT type 'animal'`.
But a `class(animal)` argument can, since it holds a value of some extension.

An abstract type can declare `deferred` bindings, such as `sound`.
A deferred binding has no procedure, only an *interface*: the arguments and result that every extension's procedure must have.
The `abstract interface` block describes it, like the first lines of a procedure without its body.
`import :: animal` lets the interface use the type `animal`, which is defined outside the block.
The [Procedure Arguments concept][concept-procedure-arguments] covers interfaces in more detail.

Every type that extends `animal` must override each deferred binding, unless it is abstract too:

```fortran
type, extends(animal) :: dog
contains
  procedure :: sound => dog_sound
end type dog
```

A type that does not is a compile error, `Derived-type 'dog' declared at (1) must be ABSTRACT because 'sound' is DEFERRED and not overridden`.

An abstract type can also have ordinary components and bindings, such as `name` and `describe`, which every extension inherits.
This matches abstract classes in Java, C# and C++, and Python's `abc` module.

## Polymorphic variables

A variable declared with `class`, other than a dummy argument, must be `allocatable` (or a pointer, from the [Pointers concept][concept-pointers]).
It can then hold a value of any type in the family, chosen when it is allocated.
Any one of these three lines gives `pet` a value:

```fortran
class(animal), allocatable :: pet

allocate(bird :: pet)            ! a bird, with default components
allocate(pet, source=polly)      ! a copy of polly
pet = polly                      ! a copy of polly, by assignment
```

`allocate` with a type, or with `source=`, works as for the allocatable arrays of the [Allocatable Arrays concept][concept-allocatable-arrays].
Assignment to a polymorphic variable is a Fortran 2008 feature.
GFortran supports it for variables, but GFortran 13 crashes when assigning to a polymorphic component of a derived type, so `allocate(..., source=...)` is the safer choice there.

Calling a binding on `pet` runs the binding of the type it holds: `pet%describe()` calls `bird_describe` while `pet` holds a bird.
But only the components and bindings of `animal` can be used directly: `pet%can_fly` is a compile error, since not every animal can fly.

### Arrays of mixed types

An array has one declared type, so an array cannot hold a bird in one element and a dog in another.
The usual way around this is a small type with a polymorphic component:

```fortran
type :: pen
  class(animal), allocatable :: resident
end type pen

type(pen) :: pens(2)

allocate(pens(1)%resident, source=polly)
allocate(pens(2)%resident, source=rex)
pens(1)%resident%describe()   ! => "Polly is a bird that flies"
```

## `select type`

To use what only one type in the family has, the `select type` construct asks which type a polymorphic value holds:

```fortran
select type (pet)
type is (bird)
  print *, pet%can_fly        ! here, pet is a bird
class default
  print *, "some other animal"
end select
```

Inside each block, the value has the type that the block names, so `pet%can_fly` works inside `type is (bird)`.

- `type is (bird)` matches exactly a `bird`, not an extension of `bird`.
- `class is (bird)` matches a `bird` or any extension of it.
- `class default` matches anything else.

At most one block runs.
A `type is` block wins over a `class is` block, and the most specific `class is` wins over a less specific one, whatever their order.

An expression, such as a component, needs a name inside the construct, given with `=>`:

```fortran
select type (resident => pens(1)%resident)
type is (bird)
  print *, resident%can_fly
end select
```

Code with many `select type` constructs is often a sign that a binding is missing: a binding overridden in each type does the same job, and works for types added later.

The intrinsic functions `same_type_as(a, b)` and `extends_type_of(a, mold)` compare the types of two values without a `select type`.

## Private components and extensions

A `private` component, from the [Type-Bound Procedures concept][concept-type-bound-procedures], is private to its module.
An extension defined in the same module can use it, but an extension in another module cannot, even though its values contain it.
Fortran has nothing like `protected` in Java, C# or C++, which gives access to extensions alone.

## Further reading

- [Fortran-lang: Putting Fortran's object-related features to practical use][ref-fortran-oop]
- [Intel Fortran: Type extension][web-intel-type-extension]
- [Intel Fortran: SELECT TYPE][web-intel-select-type]
- [Intel Fortran: ABSTRACT INTERFACE][web-intel-abstract-interface]
- [GFortran: SAME_TYPE_AS][ref-gfortran-same-type-as] and [EXTENDS_TYPE_OF][ref-gfortran-extends-type-of]
- [Wikipedia: Inheritance][wiki-inheritance]
- [Wikipedia: Method overriding][wiki-method-overriding]
- [Wikipedia: Polymorphism][wiki-polymorphism]

[concept-allocatable-arrays]: https://exercism.org/tracks/fortran/concepts/allocatable-arrays
[concept-pointers]: https://exercism.org/tracks/fortran/concepts/pointers
[concept-procedure-arguments]: https://exercism.org/tracks/fortran/concepts/procedure-arguments
[concept-type-bound-procedures]: https://exercism.org/tracks/fortran/concepts/type-bound-procedures
[ref-fortran-oop]: https://fortran-lang.org/learn/oop_features_in_fortran/
[ref-gfortran-extends-type-of]: https://gcc.gnu.org/onlinedocs/gfortran/EXTENDS_005fTYPE_005fOF.html
[ref-gfortran-same-type-as]: https://gcc.gnu.org/onlinedocs/gfortran/SAME_005fTYPE_005fAS.html
[web-intel-abstract-interface]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/abstract-interface.html
[web-intel-select-type]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/select-type.html
[web-intel-type-extension]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/type-extension.html
[wiki-inheritance]: https://en.wikipedia.org/wiki/Inheritance_(object-oriented_programming)
[wiki-method-overriding]: https://en.wikipedia.org/wiki/Method_overriding
[wiki-polymorphism]: https://en.wikipedia.org/wiki/Polymorphism_(computer_science)
