# Instructions

In this exercise you will write some utility functions to help a developer clean up identifier names.

In the first four tasks, you will build up the `transform` function, which converts a single character.
Then you will use it in the `clean` function, which converts a whole identifier, and write `is_clean`, which checks one.

All the strings in this exercise use only ASCII characters.

The file `squeaky_clean.f90` already declares all three functions, but `transform` and `clean` return `"#"`, and `is_clean` returns `.false.`.
Replace each placeholder with your own code.

`transform` takes one argument, `c`, a single `character`, and returns a string of exactly the right length: one character, two, or none at all.
Characters that none of its rules apply to come back unchanged.

## 1. Replace hyphens with underscores

Complete the `transform` function, so that it replaces a hyphen with an underscore, and returns any other character unchanged:

```fortran
transform("-")
! => "_"

transform("a")
! => "a"
```

## 2. Remove white space

Change `transform` so that it removes a blank or a tab, by returning an empty string, `""`:

```fortran
transform(" ")
! => ""
```

## 3. Convert camelCase to kebab-case

Change `transform` so that it replaces a capital letter with a hyphen, followed by the same letter in lowercase:

```fortran
transform("D")
! => "-d"
```

## 4. Omit digits

Change `transform` so that it removes a digit:

```fortran
transform("7")
! => ""
```

## 5. Clean an identifier

Complete the `clean` function, which takes one argument, `identifier`, as a `character(len=*)`.
It applies `transform` to every character of `identifier`, and returns the results joined together, as a string of exactly the right length.
An empty identifier gives an empty string.

```fortran
clean("  a2b Cd-x!  ")
! => "ab-cd_x!"
```

## 6. Check whether an identifier is clean

Complete the `is_clean` function, which takes one argument, `identifier`, as a `character(len=*)`.
It returns `.true.` if every character of `identifier` is a lowercase letter, an underscore or a hyphen, and `.false.` otherwise.
An empty identifier is clean.

```fortran
is_clean("my_id")
! => .true.

is_clean("myId")
! => .false.
```
