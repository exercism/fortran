module affine_cipher
  implicit none
  private
  public :: encode, decode

  integer, parameter :: ALPHABET_SIZE = 26
  integer, parameter :: GROUP_SIZE = 5
  character(len=*), parameter :: COPRIME_ERROR = "a and m must be coprime."

contains

  ! Encrypt phrase with E(x) = (ax + b) mod m, in space-separated groups.
  ! Returns an error message if a is not coprime to the alphabet size.
  function encode(phrase, a, b) result(ciphertext)
    character(len=*), intent(in) :: phrase
    integer, intent(in) :: a, b
    character(len=:), allocatable :: ciphertext

    if (inverse(a) == 0) then
      ciphertext = COPRIME_ERROR
    else
      ciphertext = grouped(translate(phrase, a, b))
    end if
  end function encode

  ! Decrypt phrase with D(y) = (a^-1)(y - b) mod m.
  ! Returns an error message if a is not coprime to the alphabet size.
  function decode(phrase, a, b) result(plaintext)
    character(len=*), intent(in) :: phrase
    integer, intent(in) :: a, b
    character(len=:), allocatable :: plaintext
    integer :: a_inverse

    a_inverse = inverse(a)
    if (a_inverse == 0) then
      plaintext = COPRIME_ERROR
    else
      ! Decryption is also an affine function: a^-1 * y + (-a^-1 * b)
      plaintext = translate(phrase, a_inverse, -a_inverse * modulo(b, ALPHABET_SIZE))
    end if
  end function decode

  ! Modular multiplicative inverse of a, or 0 if there is none
  pure integer function inverse(a)
    integer, intent(in) :: a

    do inverse = 1, ALPHABET_SIZE - 1
      if (modulo(modulo(a, ALPHABET_SIZE) * inverse, ALPHABET_SIZE) == 1) return
    end do
    inverse = 0
  end function inverse

  ! Map each letter x to (ax + b) mod m, keep digits and drop everything else
  pure function translate(phrase, a, b) result(res)
    character(len=*), intent(in) :: phrase
    integer, intent(in) :: a, b
    character(len=:), allocatable :: res
    integer :: i

    res = ""
    do i = 1, len(phrase)
      select case (phrase(i:i))
        case ("a":"z")
          res = res // shifted(iachar(phrase(i:i)) - iachar("a"), a, b)
        case ("A":"Z")
          res = res // shifted(iachar(phrase(i:i)) - iachar("A"), a, b)
        case ("0":"9")
          res = res // phrase(i:i)
      end select
    end do
  end function translate

  ! The lower case letter with index (ax + b) mod m
  pure character function shifted(x, a, b)
    integer, intent(in) :: x, a, b

    shifted = achar(iachar("a") + modulo(modulo(a, ALPHABET_SIZE) * x + modulo(b, ALPHABET_SIZE), ALPHABET_SIZE))
  end function shifted

  ! Insert a space between each group of GROUP_SIZE characters
  pure function grouped(text) result(res)
    character(len=*), intent(in) :: text
    character(len=:), allocatable :: res
    integer :: i

    res = ""
    do i = 1, len(text), GROUP_SIZE
      if (i > 1) res = res // " "
      res = res // text(i:min(i + GROUP_SIZE - 1, len(text)))
    end do
  end function grouped

end module affine_cipher
