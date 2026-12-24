module spiral_matrix
  implicit none

contains

  function spiral(n) result(matrix)
    integer, intent(in) :: n
    integer :: matrix(n, n)

    matrix = 0 ! Replace this line in your implementation
  end function spiral

end module spiral_matrix
