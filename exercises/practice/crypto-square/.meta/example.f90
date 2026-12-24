module crypto_square
  implicit none
  private
  public :: ciphertext

contains

  ! Encode plaintext with a square code: write the normalized text in rows,
  ! then read down the columns, separated by spaces.
  pure function ciphertext(plaintext) result(encoded)
    character(len=*), intent(in) :: plaintext
    character(len=:), allocatable :: encoded
    character(len=:), allocatable :: text
    integer :: rows, cols, row, col, idx

    text = normalized(plaintext)

    ! The smallest rectangle that holds the text, with cols - rows <= 1
    cols = 0
    do while (cols * cols < len(text))
      cols = cols + 1
    end do
    rows = cols
    if (cols * (cols - 1) >= len(text)) rows = max(cols - 1, 0)

    encoded = ""
    do col = 1, cols
      if (col > 1) encoded = encoded // " "
      do row = 1, rows
        idx = (row - 1) * cols + col
        if (idx <= len(text)) then
          encoded = encoded // text(idx:idx)
        else
          encoded = encoded // " "
        end if
      end do
    end do
  end function ciphertext

  ! Keep only letters and digits, with the letters in lower case
  pure function normalized(text) result(res)
    character(len=*), intent(in) :: text
    character(len=:), allocatable :: res
    integer :: i

    res = ""
    do i = 1, len(text)
      select case (text(i:i))
        case ("a":"z", "0":"9")
          res = res // text(i:i)
        case ("A":"Z")
          res = res // achar(iachar(text(i:i)) - iachar("A") + iachar("a"))
      end select
    end do
  end function normalized

end module crypto_square
