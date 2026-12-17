# Introduction

## Strings

### The `character` type

Fortran's string type is called `character`.
A string literal is written between double quotes, or single quotes:

```fortran
"Hello"
'Hello'
```

Every `character` value has a *length*, which is part of its type.
A variable declared with `character(len=n)` always holds exactly `n` characters.
A shorter value is padded with blanks at the end, and a longer one is cut short:

```fortran
character(len=8) :: word

word = "Fortran"    ! => "Fortran ", with one blank added
```

Without a length, as in `character :: initial`, the length is 1.

A constant can take its length from its value, with `len=*`:

```fortran
character(len=*), parameter :: track = "Fortran"   ! the length is 7
```

In this syllabus, results that are strings are shown with double quotes, so that blanks at the ends can be seen.

### Strings as arguments and results

A function that takes a string declares it with `len=*`, so that it accepts a string of any length.

A variable declared with `character(len=:), allocatable` has a *deferred length*: it takes the length of whatever is assigned to it.
A function that returns a string usually declares its result this way, so that the result is exactly as long as it needs to be.
Such a function needs the `result` clause, which gives the result a name of its own, so that it can be declared like any other variable.
In this example, the result is called `greeting`, and the function sets it by assigning to `greeting`, not to `greet`:

```fortran
function greet(name) result(greeting)
  character(len=*), intent(in) :: name
  character(len=:), allocatable :: greeting

  greeting = "Hello, " // name // "!"
end function greet

! greet("Ada")  ! => "Hello, Ada!"
```

### Length and blanks

| Function      | Result                                             |
| ------------- | -------------------------------------------------- |
| `len(s)`      | the length of `s`, including any blanks at the end  |
| `trim(s)`     | `s` without the blanks at the end                   |
| `adjustl(s)`  | `s` with its blanks at the start moved to the end   |

```fortran
len(word)                   ! => 8
trim(word)                  ! => "Fortran"
adjustl("   padded")        ! => "padded   "
trim(adjustl("   padded"))  ! => "padded"
```

`adjustl` keeps the length of the string, so `trim(adjustl(s))` removes the blanks at both ends.

### Joining strings

The `//` operator joins two strings.
The length of the result is the sum of their lengths, so blanks at the end of the first string stay in the middle:

```fortran
word // "!"         ! => "Fortran !", with word as above
trim(word) // "!"   ! => "Fortran!"
```

### Substrings

`s(i:j)` is the part of `s` from position `i` to position `j`, with both ends included.
Positions start at 1, and either end can be left out:

```fortran
word(1:4)   ! => "Fort"
word(5:)    ! => "ran ", to the end
word(:3)    ! => "For", from the start
word(2:2)   ! => "o", a single character
```

If `j` is less than `i`, the substring is empty.
Otherwise, both positions must be within the string: the compiler usually cannot check them, and a wrong position gives a wrong result, or a crash.

### Searching

`index(s, sub)` gives the position where `sub` first appears in `s`, or `0` if it does not appear:

```fortran
index("Hello, world", "o")   ! => 5
index("Hello", "z")          ! => 0
```

### Comparing strings

`==` and `/=` compare strings.
Before comparing two strings of different lengths, Fortran pads the shorter one with blanks, so blanks at the end make no difference:

```fortran
"abc" == "abc   "   ! => .true.
```
