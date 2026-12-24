module resistor_color_duo
  implicit none
  private
  public :: value

  ! Each color's value is its position in the array, counting from 0
  character(len=6), parameter :: BAND_COLORS(0:9) = [character(len=6) :: &
    "black", "brown", "red", "orange", "yellow", "green", "blue", "violet", "grey", "white"]

contains

  ! The two-digit number given by the first two bands
  pure integer function value(colors)
    character(len=*), intent(in) :: colors(:)

    value = 10 * color_code(colors(1)) + color_code(colors(2))
  end function value

  ! The numerical value of a band color, or -1 if the color is unknown
  pure integer function color_code(color)
    character(len=*), intent(in) :: color

    do color_code = 0, 9
      if (BAND_COLORS(color_code) == color) return
    end do
    color_code = -1
  end function color_code

end module resistor_color_duo
