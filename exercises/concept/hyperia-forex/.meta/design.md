# Design

## Goal

Teach the `operator-overloading` concept: overloading existing operators for a derived type, defining a new operator, defined assignment, and the generic interfaces behind them.

## Learning objectives

- Write the function behind an overloaded binary operator, taking the left operand as its first argument and the right operand as its second, both `intent(in)`.
- Write comparison operators that return a `logical`, and see that each one, such as `/=` beside `==`, needs its own function.
- Write arithmetic operators that return a new value of the type.
- Write the two specific functions behind one generic operator (`*`), one for each order of its operands, an amount and a number.
- Write the subroutine behind a defined assignment, with the variable on the left as an `intent(out)` first argument.
- Write the function behind a new operator, `.in.`, whose right operand is a string.
- Write a whole operator, `<=`, with its `interface` block and its function.

## Out of scope

- Writing the `interface` blocks in tasks 1 to 6: the tests do not compile without them, so the stub declares every block and every procedure's arguments (see **Open questions** in the roadmap).
- Named generic interfaces, such as `interface describe`: the exercise practises generics only through the operator `*`, which has two specific functions.
- Unary operators, precedence of defined operators, generics with the type's name, elemental operators and type-bound operators, which are in `about.md` only.
- Reporting an error for amounts in different currencies, which an operator cannot do: comparisons return `.false.`, and arithmetic assumes one currency.

## Concepts

- `operator-overloading`: `interface operator` for existing and new operators, `interface assignment`, and generic interfaces.

## Prerequisites

- `derived-types`: types, components, structure constructors and `%`; and through it `subroutines`, `strings`, `booleans`, `conditionals` and `numbers` (`nint`, `dble` and mixed arithmetic).

## Notes for maintainers

- Adapted from `csharp/hyperia-forex`.
  - Amounts are integer cents, so that the tests compare integers rather than reals, and `==` on amounts needs no tolerance.
  - C# throws `ArgumentException` for amounts in different currencies; a Fortran operator cannot report an error, so `==`, `<`, `>` and `<=` return `.false.` for them, and `+` and `-` are only tested with one currency.
  - C# multiplies and divides by a `decimal`; here the factor is `double precision`, and the cents are rounded with `nint`.
    Division is left out, since it repeats multiplication, to make room for task 7.
  - C#'s explicit cast to `double` and implicit conversion to `decimal` are merged into task 5, a defined assignment to `double precision`, the nearest Fortran has to a conversion.
  - Task 6, the defined operator `.in.` with a fixed exchange rate, is new: C# has no user-defined operators.
  - Task 7 is new too (see **Untested syntax in stubs** in the roadmap): the student writes `<=` from scratch, and the tests call only `can_afford`, which the stub declares, so that the stub compiles.
    A `can_afford` that compares the components would also pass, so the instructions ask for the operator.
    A test catches `.not. (a > b)`, which is `.true.` for amounts in different currencies.
- `currency` is `character(len=3)`, not a deferred-length string: GFortran 13 gives an empty string for a deferred-length component copied from another value in a structure constructor, as in `currency_amount(a%cents + b%cents, a%currency)`, which most solutions write.
- The tests read the result's components directly, rather than comparing amounts with `==`, so that tasks 3 to 6 do not depend on task 1.
  `(a + b)%cents` is not Fortran 2008, so each result goes into `test_amount` first.
- The stub's comparisons return `.false.`, so the 9 tests of tasks 1 and 2, and the 3 of task 7, that expect `.false.` pass on the stub.
