# About

## The `character` type

Fortran's [string][wiki-string] type is called `character`.
Every `character` value has a *length*, a number of characters, which is part of its type.

A string literal is written between double quotes or single quotes, and the two are the same:

```fortran
"Hello"
'Hello'
```

To put a quote inside a literal, use the other kind of quote, or double it.
The results here are shown without quotes around them:

```fortran
"It's"         ! => It's
'It''s'        ! => It's
"Say ""hi"""   ! => Say "hi"
```

A backslash is an ordinary character in Fortran 2008: `"\n"` is two characters, `\` and `n`, not a newline as in C, Java, JavaScript and Python.
The [Characters concept][concept-characters] shows how to make a newline or a tab.

In this syllabus, results that are strings are shown with double quotes, so that blanks at the ends can be seen: `! => "Fortran "`.

## Fixed-length strings

A variable declared with `character(len=n)` always holds exactly `n` characters:

```fortran
character(len=8) :: word
character :: initial    ! the same as character(len=1)
```

Assigning a shorter value pads it with blanks at the end, and assigning a longer value cuts it short:

```fortran
character(len=8) :: word
character(len=3) :: short

word = "Fortran"    ! => "Fortran ", with one blank added
short = "Fortran"   ! => "For"
```

Cutting a string short is not an error, though GFortran warns about it when it can see it at compile time.
Blank padding is the source of many surprises, as the rest of this document shows.

### Constants

A `parameter` from the [Basics concept][concept-basics] can take its length from its value, with `len=*`:

```fortran
character(len=*), parameter :: planet = "Mars"   ! length 4
```

## Length and blanks

Several built-in functions deal with the length of a string and its blanks:

| Function      | Result                                               |
| ------------- | ---------------------------------------------------- |
| `len(s)`      | the length of `s`, including any blanks at the end    |
| `len_trim(s)` | the length of `s` without the blanks at the end       |
| `trim(s)`     | `s` without the blanks at the end                     |
| `adjustl(s)`  | `s` with its blanks at the start moved to the end     |
| `adjustr(s)`  | `s` with its blanks at the end moved to the start     |

```fortran
word = "Fortran"            ! with len=8
len(word)                   ! => 8
len_trim(word)              ! => 7
trim(word)                  ! => "Fortran"

line = "   padded"          ! with len=12
adjustl(line)               ! => "padded      "
trim(adjustl(line))         ! => "padded"
adjustr(line)               ! => "      padded"
```

`adjustl` and `adjustr` keep the length of the string, so blanks are moved, not removed.
To remove the blanks at both ends, as `strip` does in Python and `trim` does in Java and JavaScript, write `trim(adjustl(s))`.

These functions deal only with blanks, the space character.
A tab or a newline is not a blank, and `trim` leaves it alone, unlike `strip` and `trim` in those languages, which remove tabs and newlines too.

## Joining strings

The `//` operator joins two strings, a job done by `+` in Java, JavaScript and Python:

```fortran
"Hello, " // "world"   ! => "Hello, world"
```

The length of the result is the sum of the lengths, so any blanks at the end of the first string stay in the middle:

```fortran
word // "!"         ! => "Fortran !"
trim(word) // "!"   ! => "Fortran!"
```

Fortran has no operator to join a string and a number.
Turning a number into a string is part of the [String Formatting concept][concept-string-formatting].

`repeat(s, n)` joins `n` copies of `s`: `repeat("ab", 3)` is `"ababab"`.

## Substrings

`s(i:j)` is the part of `s` from position `i` to position `j`, with both ends included.
Positions start at 1.

```fortran
word = "Fortran"   ! with len=8
word(1:4)          ! => "Fort"
word(5:)           ! => "ran ", to the end
word(:3)           ! => "For", from the start
word(2:2)          ! => "o", a single character
```

If `j` is less than `i`, the substring is empty, with length 0.
Otherwise, both positions must be within the string.
A position outside it is a bug: the program may crash, or give a wrong result.
The compiler catches it only when it knows both the positions and the length, as in `word(1:9)` for a `word` of length 8: `Substring end index at (1) exceeds the string length`.
GFortran's `-fcheck=bounds` option makes the program stop with an error message instead.

A substring can also be assigned to, which changes part of a variable:

```fortran
word = "Fortran"
word(1:1) = "f"    ! word => "fortran "
```

A single character is a substring of length 1, `s(i:i)`.
Unlike in C or Python, `s(i)` is not a character of `s`, but a compile error.
The [Characters concept][concept-characters] shows how to work through a string one character at a time.

## Searching

`index(s, sub)` gives the position where `sub` first appears in `s`, or `0` if it does not appear.
With `back=.true.`, it gives the position where `sub` last appears:

```fortran
index("Hello, world", "o")               ! => 5
index("Hello, world", "o", back=.true.)  ! => 9
index("Hello", "z")                      ! => 0
```

Positions start at 1, so `0` can never be a real position.
This differs from Python's `find` and Java's and JavaScript's `indexOf`, which count from 0 and return `-1`.

`index` combines well with substrings, to cut a string at a separator:

```fortran
line = "key=value"     ! with len=12
i = index(line, "=")   ! => 4
line(:i - 1)           ! => "key"
line(i + 1:)           ! => "value   "
```

`scan` and `verify`, which search for any one of a set of characters, are part of the [Characters concept][concept-characters].

## Comparing strings

`==` and `/=` compare strings, from the [Conditionals concept][concept-conditionals].
Before comparing two strings of different lengths, Fortran pads the shorter one with blanks, so blanks at the end make no difference:

```fortran
"abc" == "abc   "   ! => .true.
"abc" == "ABC"      ! => .false.
```

`<`, `<=`, `>` and `>=` compare strings character by character, in the order of the computer's character set, which is almost always [ASCII][wiki-ascii].
In ASCII, all capital letters come before all lowercase letters:

```fortran
"apple" < "banana"   ! => .true.
"Zebra" < "apple"    ! => .true.
```

The functions `llt`, `lle`, `lgt` and `lge` do the same comparisons, but are guaranteed to use ASCII order on every computer.

Fortran has no built-in function to change the case of a string.
The [Characters concept][concept-characters] shows how to write one.

## Strings as arguments

A function that takes a string usually declares it with `len=*`, an *assumed length*.
It then accepts a string of any length, and `len` gives the length of the string that was passed:

```fortran
integer function name_length(name)
  character(len=*), intent(in) :: name

  name_length = len(name)
end function name_length

! name_length("Ada")    ! => 3
! name_length("Grace")  ! => 5
```

## Strings that change length

A variable declared with `character(len=:), allocatable` has a *deferred length*: it takes the length of whatever is assigned to it.

```fortran
character(len=:), allocatable :: text

text = "Hello"             ! len(text) => 5
text = text // ", world"   ! len(text) => 12
```

This is the easiest way to build a string whose length is not known in advance.
`allocatable` is explained more fully in the [Allocatable Arrays concept][concept-allocatable-arrays].
For a string, it is enough to know that each assignment gives the variable the length of its new value.

A variable like this has no value, and no length, until something is assigned to it.
Using it before then is a bug.

### Returning a string

A function that returns a string usually returns one with a deferred length, so that the result is exactly as long as it needs to be.
Its result must be declared like any other variable, so the function uses the `result` clause from the [Basics concept][concept-basics] to give the result its own name:

```fortran
function greet(name) result(greeting)
  character(len=*), intent(in) :: name
  character(len=:), allocatable :: greeting

  greeting = "Hello, " // name // "!"
end function greet

! greet("Ada")  ! => "Hello, Ada!"
```

A function can also return a string of a fixed length, such as `character(len=20)`, but then the result is padded with blanks, or cut short, to that length.

## Kinds and Unicode

The default `character` kind holds one byte per character, which is enough for ASCII.
Fortran 2003 added an optional kind for Unicode, `selected_char_kind("ISO_10646")`, which GFortran supports, but this syllabus does not cover it.

[concept-allocatable-arrays]: https://exercism.org/tracks/fortran/concepts/allocatable-arrays
[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[concept-characters]: https://exercism.org/tracks/fortran/concepts/characters
[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[concept-string-formatting]: https://exercism.org/tracks/fortran/concepts/string-formatting
[wiki-ascii]: https://en.wikipedia.org/wiki/ASCII
[wiki-string]: https://en.wikipedia.org/wiki/String_(computer_science)
