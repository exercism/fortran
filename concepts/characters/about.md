# About

## Characters are short strings

Fortran has no separate type for a single character, as C and Java do with `char`.
A character is a string of length 1, from the [Strings concept][concept-strings]:

```fortran
character :: c    ! the same as character(len=1)

c = "x"
```

The character at position `i` of a string `s` is the substring `s(i:i)`.

## Looping over a string

A counted loop, from the [Loops concept][concept-loops], goes through a string one character at a time:

```fortran
integer function count_vowels(s)
  character(len=*), intent(in) :: s
  integer :: i

  count_vowels = 0
  do i = 1, len(s)
    if (index("aeiou", s(i:i)) > 0) count_vowels = count_vowels + 1
  end do
end function count_vowels

! count_vowels("education")  ! => 5
```

`index("aeiou", s(i:i)) > 0` is a short way to check whether a character is one of a set.

Remember that a fixed-length string may end in blanks, which the loop also visits.
To skip them, loop to `len_trim(s)` rather than `len(s)`.

To build a new string one character at a time, start with an empty deferred-length string, and join each character to it with `//`:

```fortran
function digits_only(s) result(digits)
  character(len=*), intent(in) :: s
  character(len=:), allocatable :: digits
  integer :: i

  digits = ""
  do i = 1, len(s)
    if (s(i:i) >= "0" .and. s(i:i) <= "9") digits = digits // s(i:i)
  end do
end function digits_only

! digits_only("R2-D2 and C-3PO")  ! => "223"
```

## Character codes

Every character is stored as a number, its *code*.
On almost every computer, Fortran stores ordinary English text as [ASCII][wiki-ascii] codes, from 0 to 127:

| Characters     | Codes     |
| -------------- | --------- |
| tab            | 9         |
| newline        | 10        |
| blank (space)  | 32        |
| `0` to `9`     | 48 to 57  |
| `A` to `Z`     | 65 to 90  |
| `a` to `z`     | 97 to 122 |

[`iachar`][ref-gfortran-iachar] gives the ASCII code of a character, and [`achar`][ref-gfortran-achar] gives the character with an ASCII code:

```fortran
iachar("A")   ! => 65
achar(98)     ! => "b"
```

`ichar` and `char` do the same, but use the computer's own character set, which is almost always ASCII.
`iachar` and `achar` are guaranteed to use ASCII, so they are the safer choice.

Fortran has no escape sequences such as `\n` and `\t`, so `achar` is the usual way to make characters that would be invisible in a string literal, or cannot be typed into one:

```fortran
character(len=*), parameter :: tab = achar(9)

text = "one" // achar(10) // "two"   ! two lines
```

The built-in function [`new_line("a")`][ref-gfortran-new-line] also gives a newline character.

## Comparing characters

`==`, `<` and the other comparison operators from the [Conditionals concept][concept-conditionals] compare characters by their codes.
Since the letters and the digits each have codes in a row, a range check tells what kind of character it is:

```fortran
logical function is_digit(c)
  character, intent(in) :: c

  is_digit = c >= "0" .and. c <= "9"
end function is_digit

! is_digit("5")  ! => .true.
! is_digit("x")  ! => .false.
```

Fortran has no built-in functions like C's `isdigit` and `isupper`, Java's `Character.isDigit`, or Python's `str.isdigit`, so such checks are written as comparisons like these.

In ASCII, all capital letters come before all lowercase letters, and the digits come before both:

```fortran
"9" < "A"   ! => .true.
"Z" < "a"   ! => .true.
```

## Arithmetic with codes

Converting a character to its code and back makes arithmetic on characters possible.

A digit's value is its distance from `"0"`:

```fortran
iachar("7") - iachar("0")   ! => 7
achar(iachar("0") + 5)      ! => "5"
```

### Changing case

Each lowercase letter's code is 32 more than its capital's: `iachar("a") - iachar("A")` is `32`.
So adding or subtracting 32 changes the case of a letter.
Fortran has no built-in function to change case, so it is written as a loop:

```fortran
function to_upper(s) result(upper)
  character(len=*), intent(in) :: s
  character(len=len(s)) :: upper
  integer :: i

  upper = s
  do i = 1, len(s)
    if (s(i:i) >= "a" .and. s(i:i) <= "z") then
      upper(i:i) = achar(iachar(s(i:i)) - 32)
    end if
  end do
end function to_upper

! to_upper("Hello, world!")  ! => "HELLO, WORLD!"
```

Here the result has the same length as the argument, declared as `len=len(s)`, so it can be changed one character at a time by assigning to a substring.

Check first that the character is a lowercase letter: otherwise other characters, such as `"!"`, would be changed too.

## Searching for a set of characters

The `index` function from the [Strings concept][concept-strings] looks for one string inside another.
Two more functions look for any one of a set of characters:

- [`scan(s, set)`][ref-gfortran-scan] gives the position of the first character of `s` that **is** in `set`;
- [`verify(s, set)`][ref-gfortran-verify] gives the position of the first character of `s` that **is not** in `set`.

Each returns `0` if there is no such character, and, like `index`, takes `back=.true.` to search from the end.

```fortran
scan("Hello, world", "ol")                 ! => 3, the first "l"
scan("Hello, world", "ol", back=.true.)    ! => 11, the last "l"
scan("Hello", "xyz")                       ! => 0

verify("12345", "0123456789")              ! => 0, all digits
verify("12a45", "0123456789")              ! => 3, the "a"
```

`verify(s, set) == 0` is a short way to check that every character of `s` is in `set`.

Watch out for blanks at the end of a fixed-length string: they are characters too, so `verify` finds them unless the set includes a blank, or the string is trimmed first.

```fortran
word = "abc"                  ! with len=10
verify(word, "abc")           ! => 4, the first blank
verify(trim(word), "abc")     ! => 0
```

## Beyond ASCII

Characters outside ASCII, such as `é` or `ω`, are usually stored in [UTF-8][wiki-utf8], which uses two to four bytes for each of them.
The default `character` kind holds one byte per character, so such a character counts as more than one:

```fortran
len("é")   ! => 2, in a file saved as UTF-8
```

Substrings and loops then work on bytes, not on whole characters.
Fortran 2003 added an optional Unicode character kind, but this syllabus does not cover it.

[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[concept-loops]: https://exercism.org/tracks/fortran/concepts/loops
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
[ref-gfortran-achar]: https://gcc.gnu.org/onlinedocs/gfortran/ACHAR.html
[ref-gfortran-iachar]: https://gcc.gnu.org/onlinedocs/gfortran/IACHAR.html
[ref-gfortran-new-line]: https://gcc.gnu.org/onlinedocs/gfortran/NEW_005fLINE.html
[ref-gfortran-scan]: https://gcc.gnu.org/onlinedocs/gfortran/SCAN.html
[ref-gfortran-verify]: https://gcc.gnu.org/onlinedocs/gfortran/VERIFY.html
[wiki-ascii]: https://en.wikipedia.org/wiki/ASCII
[wiki-utf8]: https://en.wikipedia.org/wiki/UTF-8
