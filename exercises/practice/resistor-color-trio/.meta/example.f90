module resistor_color_trio
  use, intrinsic :: iso_fortran_env, only: int64
  implicit none
  private
  public :: label

  ! Each color's value is its position in the array, counting from 0
  character(len=6), parameter :: BAND_COLORS(0:9) = [character(len=6) :: &
    "black", "brown", "red", "orange", "yellow", "green", "blue", "violet", "grey", "white"]

  ! Each prefix is 1000 times the one before
  character(len=4), parameter :: PREFIXES(0:3) = [character(len=4) :: "", "kilo", "mega", "giga"]

contains

  ! The resistance given by the first three bands, such as "33 kiloohms".
  ! Uses the largest metric prefix that leaves a whole number.
  pure function label(colors) result(text)
    character(len=*), intent(in) :: colors(:)
    character(len=:), allocatable :: text
    character(len=20) :: digits
    integer(int64) :: ohms
    integer :: prefix

    ! The largest value, 99 gigaohms, is too big for a default integer
    ohms = (10 * color_code(colors(1)) + color_code(colors(2))) * 10_int64**color_code(colors(3))

    prefix = 0
    do while (ohms > 0 .and. modulo(ohms, 1000_int64) == 0 .and. prefix < ubound(PREFIXES, 1))
      ohms = ohms / 1000
      prefix = prefix + 1
    end do

    write (digits, "(i0)") ohms
    text = trim(digits) // " " // trim(PREFIXES(prefix)) // "ohms"
  end function label

  ! The numerical value of a band color, or -1 if the color is unknown
  pure integer function color_code(color)
    character(len=*), intent(in) :: color

    do color_code = 0, 9
      if (BAND_COLORS(color_code) == color) return
    end do
    color_code = -1
  end function color_code

end module resistor_color_trio
