module crypto_square
  implicit none

contains

  function ciphertext(plaintext) result(encoded)
    character(len=*), intent(in) :: plaintext
    character(len=:), allocatable :: encoded

    encoded = "" ! Replace this line in your implementation
  end function ciphertext

end module crypto_square
