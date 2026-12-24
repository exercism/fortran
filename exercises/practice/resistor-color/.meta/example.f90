module resistor_color
  implicit none
  private
  public :: color_code, colors

  ! Each color's value is its position in the array, counting from 0
  character(len=6), parameter :: BAND_COLORS(0:9) = [character(len=6) :: &
    "black", "brown", "red", "orange", "yellow", "green", "blue", "violet", "grey", "white"]

contains

  ! The numerical value of a band color, or -1 if the color is unknown
  pure integer function color_code(color)
    character(len=*), intent(in) :: color

    do color_code = 0, 9
      if (BAND_COLORS(color_code) == color) return
    end do
    color_code = -1
  end function color_code

  ! All the band colors, in order of their values
  pure function colors()
    character(len=6) :: colors(10)

    colors = BAND_COLORS
  end function colors

end module resistor_color
