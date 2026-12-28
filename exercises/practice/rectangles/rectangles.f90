module rectangles
  implicit none

contains

  function count_rectangles(diagram) result(total)
    character(len=1), dimension(:,:), intent(in) :: diagram
    integer :: total

    total = -1 ! Replace this line in your implementation
  end function count_rectangles

end module rectangles
