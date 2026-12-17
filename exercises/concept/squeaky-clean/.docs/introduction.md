# Introduction

## Characters

### Characters are short strings

Fortran has no separate type for a single character.
A character is a string of length 1, from the [Strings concept][concept-strings]:

```fortran
character :: c    ! the same as character(len=1)
```

The character at position `i` of a string `s` is the substring `s(i:i)`, and a counted loop, from the [Loops concept][concept-loops], goes through a string one character at a time:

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

To build a new string one character at a time, start with an empty deferred-length string, `""`, and join each new part to it with `//`:

```fortran
function doubled(s) result(text)
  character(len=*), intent(in) :: s
  character(len=:), allocatable :: text
  integer :: i

  text = ""
  do i = 1, len(s)
    text = text // s(i:i) // s(i:i)
  end do
end function doubled

! doubled("abc")  ! => "aabbcc"
```

### Character codes

Every character is stored as a number, its *code*.
On almost every computer, Fortran stores ordinary English text as ASCII codes:

| Characters     | Codes     |
| -------------- | --------- |
| tab            | 9         |
| blank (space)  | 32        |
| `0` to `9`     | 48 to 57  |
| `A` to `Z`     | 65 to 90  |
| `a` to `z`     | 97 to 122 |

`iachar` gives the ASCII code of a character, and `achar` gives the character with an ASCII code:

```fortran
iachar("A")   ! => 65
achar(98)     ! => "b"
```

Fortran has no escape sequences such as `\t`, so `achar` is the way to make a tab: `achar(9)`.

### Comparing characters

The comparison operators compare characters by their codes.
Since the letters and the digits each have codes in a row, a range check tells what kind of character it is:

```fortran
c >= "0" .and. c <= "9"   ! => .true. if c is a digit
```

Fortran has no built-in functions such as `isdigit` or `isupper`: write comparisons like this one instead.

### Arithmetic with codes

Converting a character to its code and back makes arithmetic on characters possible.
Each lowercase letter's code is 32 more than its capital's, and Fortran has no built-in function to change case, so this is how to do it:

```fortran
achar(iachar("b") - 32)   ! => "B"
```

Check first that the character is a lowercase letter: otherwise other characters, such as `"B"` or `"!"`, would be changed too.

### Checking a set of characters

`verify(s, set)` gives the position of the first character of `s` that is not in `set`, or `0` if every character of `s` is in `set`:

```fortran
verify("12345", "0123456789")   ! => 0, all digits
verify("12a45", "0123456789")   ! => 3, the "a"
```

`scan(s, set)` does the opposite: it gives the position of the first character of `s` that is in `set`, or `0` if there is none.

[concept-loops]: https://exercism.org/tracks/fortran/concepts/loops
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
