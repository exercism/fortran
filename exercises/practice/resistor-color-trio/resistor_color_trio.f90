module resistor_color_trio
  implicit none

contains

  function label(colors) result(text)
    character(len=*), intent(in) :: colors(:)
    character(len=:), allocatable :: text

    text = "" ! Replace this line in your implementation
  end function label

end module resistor_color_trio
