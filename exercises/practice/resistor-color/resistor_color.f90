module resistor_color
  implicit none

contains

  integer function color_code(color)
    character(len=*), intent(in) :: color

    color_code = -1 ! Replace this line in your implementation
  end function color_code

  function colors()
    character(len=6), allocatable :: colors(:)

    colors = [character(len=6) :: ] ! Replace this line in your implementation
  end function colors

end module resistor_color
