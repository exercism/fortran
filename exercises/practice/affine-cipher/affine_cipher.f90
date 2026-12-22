module affine_cipher
  implicit none

contains

  function encode(phrase, a, b) result(ciphertext)
    character(len=*), intent(in) :: phrase
    integer, intent(in) :: a, b
    character(len=:), allocatable :: ciphertext

    ciphertext = "" ! Replace this line in your implementation
  end function encode

  function decode(phrase, a, b) result(plaintext)
    character(len=*), intent(in) :: phrase
    integer, intent(in) :: a, b
    character(len=:), allocatable :: plaintext

    plaintext = "" ! Replace this line in your implementation
  end function decode

end module affine_cipher
