module resistor_color_duo
  implicit none

contains

  integer function value(colors)
    character(len=*), intent(in) :: colors(:)

    value = -1 ! Replace this line in your implementation
  end function value

end module resistor_color_duo
