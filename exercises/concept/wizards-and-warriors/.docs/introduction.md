# Introduction

## Type Extension

A new derived type can *extend* an existing one: it starts with all the components and type-bound procedures of the existing type, and can add more of its own.
This is what Python, Java and C++ call inheritance.

### Extending a type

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

A `bird` has two components, `name` from `animal` and its own `can_fly`, and the binding of `animal`:

```fortran
type(bird) :: polly

polly%name = "Polly"
polly%can_fly     ! => .true.
polly%describe()  ! => "Polly is an animal"
```

The structure constructor takes the components of both types:

```fortran
polly = bird(name="Polly", can_fly=.false.)
```

Always use the names of the components here: GFortran can reject the values by position, as in `bird("Polly", .false.)`.

A procedure bound to `animal` takes a passed object declared `class(animal)`.
As the [Type-Bound Procedures concept][concept-type-bound-procedures] says, `class` also accepts the types built on `animal`, so the same `describe` works for a `bird`.

An extended type can also add bindings of its own, such as `procedure :: fly` in `bird`.
Only a `bird`, and the types that extend it, then have `fly`.

### Overriding a binding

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

The new procedure must take the same arguments as the one it overrides, with the same names, types and intents, and return the same type of result.
Only the passed object changes, from `class(animal)` to `class(bird)`, so that the new procedure can use the components that `bird` adds.

If `polly` can fly, `polly%describe()` is now `"Polly is a bird that flies"`, while any other animal is still described as `"... is an animal"`.

### Polymorphism

A dummy argument declared `class(animal)` accepts an `animal` or any type that extends it.
When a procedure calls a binding on such an argument, the binding of the actual argument's own type runs:

```fortran
function introduce(first, second) result(text)
  class(animal), intent(in) :: first
  class(animal), intent(in) :: second
  character(len=:), allocatable :: text

  text = first%describe() // ", and " // second%describe()
end function introduce
```

Given the bird `polly` and an `animal` called Rex, `introduce(polly, rex)` calls `bird_describe` for the first and `describe` for the second:

```fortran
introduce(polly, rex)   ! => "Polly is a bird that flies, and Rex is an animal"
```

The same code works differently for different types: this is called *polymorphism*.

A variable can be declared `class(animal), allocatable` as well, and then holds a value of any of these types, whichever was last assigned to it.

### Abstract types and deferred bindings

Sometimes the parent type is only a template, and every animal should be a specific kind of animal, each with its own sound.
An `abstract` type cannot have values of its own: `type(animal) :: a` is then a compile error.
It can declare a `deferred` binding, which has no procedure, only an *interface*: the arguments and result that every extension's procedure must have.

```fortran
type, abstract :: animal
  character(len=:), allocatable :: name
contains
  procedure(sound_interface), deferred :: sound
end type animal

abstract interface
  function sound_interface(self) result(noise)
    import :: animal
    class(animal), intent(in) :: self
    character(len=:), allocatable :: noise
  end function sound_interface
end interface
```

The `abstract interface` block describes the procedure, without a body.
It names the interface, here `sound_interface`, which the `procedure(...)` of the binding refers to.
The `import :: animal` line lets the interface use the type `animal`, which is defined outside the block.

Every type that extends `animal` must then override `sound`, or it is a compile error:

```fortran
type, extends(animal) :: dog
contains
  procedure :: sound => dog_sound
end type dog

...

function dog_sound(self) result(noise)
  class(dog), intent(in) :: self
  character(len=:), allocatable :: noise

  noise = self%name // " says Woof"
end function dog_sound
```

[concept-type-bound-procedures]: https://exercism.org/tracks/fortran/concepts/type-bound-procedures
