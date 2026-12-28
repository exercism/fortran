module simple_cipher
  implicit none

contains

  function random_key() result(key)
    character(len=:), allocatable :: key

    key = "?" ! Replace this line in your implementation
  end function random_key

  function encode(plaintext, key) result(ciphertext)
    character(len=*), intent(in) :: plaintext, key
    character(len=:), allocatable :: ciphertext

    ciphertext = "" ! Replace this line in your implementation
  end function encode

  function decode(ciphertext, key) result(plaintext)
    character(len=*), intent(in) :: ciphertext, key
    character(len=:), allocatable :: plaintext

    plaintext = "" ! Replace this line in your implementation
  end function decode

end module simple_cipher
