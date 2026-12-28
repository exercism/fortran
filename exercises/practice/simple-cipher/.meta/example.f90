module simple_cipher
  implicit none
  private
  public :: random_key, encode, decode

  integer, parameter :: ALPHABET_SIZE = 26
  integer, parameter :: KEY_LENGTH = 100

contains

  ! Generate a key of random lowercase letters
  function random_key() result(key)
    character(len=:), allocatable :: key
    real :: random(KEY_LENGTH)
    integer :: i

    call random_number(random)
    allocate(character(len=KEY_LENGTH) :: key)
    do i = 1, KEY_LENGTH
      key(i:i) = letter(int(random(i) * ALPHABET_SIZE))
    end do
  end function random_key

  ! Shift each letter forwards by the matching letter of the key
  pure function encode(plaintext, key) result(ciphertext)
    character(len=*), intent(in) :: plaintext, key
    character(len=:), allocatable :: ciphertext

    ciphertext = shifted(plaintext, key, 1)
  end function encode

  ! Shift each letter backwards by the matching letter of the key
  pure function decode(ciphertext, key) result(plaintext)
    character(len=*), intent(in) :: ciphertext, key
    character(len=:), allocatable :: plaintext

    plaintext = shifted(ciphertext, key, -1)
  end function decode

  ! Shift text by the key, repeated as needed, in the given direction (1 or -1)
  pure function shifted(text, key, direction) result(res)
    character(len=*), intent(in) :: text, key
    integer, intent(in) :: direction
    character(len=len(text)) :: res
    integer :: i, key_idx

    do i = 1, len(text)
      key_idx = modulo(i - 1, len(key)) + 1
      res(i:i) = letter(letter_index(text(i:i)) + direction * letter_index(key(key_idx:key_idx)))
    end do
  end function shifted

  ! Zero-based position of a lowercase letter in the alphabet
  pure integer function letter_index(char)
    character(len=1), intent(in) :: char

    letter_index = iachar(char) - iachar("a")
  end function letter_index

  ! The lowercase letter at a zero-based position, wrapping around the alphabet
  pure character function letter(idx)
    integer, intent(in) :: idx

    letter = achar(iachar("a") + modulo(idx, ALPHABET_SIZE))
  end function letter

end module simple_cipher
