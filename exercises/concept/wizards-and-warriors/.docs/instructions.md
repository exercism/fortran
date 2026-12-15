# Instructions

In this exercise, you are playing a role-playing game named "Wizards and Warriors", which allows you to play as either a wizard or a warrior.

There are different rules for warriors and wizards to determine how many points of damage they deal.

For a warrior, these are the rules:

- Deal 6 points of damage if the character they are attacking is not vulnerable.
- Deal 10 points of damage if the character they are attacking is vulnerable.

For a wizard, these are the rules:

- Deal 12 points of damage if the wizard prepared a spell in advance.
- Deal 3 points of damage if the wizard did not prepare a spell in advance.

In general, characters are never vulnerable.
However, wizards _are_ vulnerable if they have not prepared a spell.

The file `wizards_and_warriors.f90` declares three types:

- `fighter`, an abstract type for every character, with the bindings `describe`, `vulnerable` and `damage_points`;
- `warrior` and `wizard`, which extend `fighter`.

`damage_points` is deferred, so the stub already overrides it in both `warrior` and `wizard`.
The stub also declares every procedure, with its arguments.
Your job is to add the components, to write the body of each procedure, and, in task 3, to add one override of your own.

GFortran warns about some arguments that a procedure does not use, such as the `opponent` of a wizard, whose damage does not depend on it.
Some procedures also have no use for `self`, such as `vulnerable` in task 2.
The type decides which arguments each procedure must have, whether it uses them or not, so these warnings are expected.

## 1. Describe a character

Add a component to the `fighter` type, `character_type`, a string such as `"Warrior"` or `"Wizard"`.

Then complete three functions:

- `new_warrior` takes no arguments, and returns a new `warrior`, whose type is `"Warrior"`.
- `new_wizard` takes no arguments, and returns a new `wizard`, whose type is `"Wizard"`.
- `describe` is bound to `fighter`, and returns a description of the character, formatted as `"Character is a <character type>"`.

The placeholders in `new_warrior` and `new_wizard`, `warrior()` and `wizard()`, do not set the component, so replace them when you add it.
The compiler may not remind you.

```fortran
type(warrior) :: hilda

hilda = new_warrior()
hilda%describe()
! => "Character is a Warrior"
```

## 2. Make characters not vulnerable by default

Complete the `vulnerable` function, bound to `fighter`, so that it always returns `.false.`.

```fortran
hilda = new_warrior()
hilda%vulnerable()
! => .false.
```

## 3. Let wizards prepare a spell

Add a `logical` component to the `wizard` type, which says whether the wizard has prepared a spell.
A new wizard has not prepared one.

Complete the `prepare_spell` subroutine, bound to `wizard`, which prepares a spell.

Then make a wizard vulnerable when it has not prepared a spell.
To do this, override the binding `vulnerable` in the `wizard` type with a new function, `wizard_vulnerable`, that returns `.true.` if the wizard has not prepared a spell, and `.false.` if it has.

```fortran
type(wizard) :: merlin

merlin = new_wizard()
merlin%vulnerable()
! => .true.

call merlin%prepare_spell()
merlin%vulnerable()
! => .false.
```

## 4. Calculate the damage points of a wizard

Complete the `wizard_damage_points` function, which is bound to `wizard` as `damage_points`.
It takes the character being attacked, `opponent`, and returns the points of damage that the wizard deals: `12` if the wizard has prepared a spell, and `3` if not.

```fortran
merlin = new_wizard()
hilda = new_warrior()
call merlin%prepare_spell()
merlin%damage_points(hilda)
! => 12
```

## 5. Calculate the damage points of a warrior

Complete the `warrior_damage_points` function, which is bound to `warrior` as `damage_points`.
It takes the character being attacked, `opponent`, and returns the points of damage that the warrior deals: `10` if the opponent is vulnerable, and `6` if not.

```fortran
hilda = new_warrior()
merlin = new_wizard()
hilda%damage_points(merlin)
! => 10
```
