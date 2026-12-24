module spiral_matrix
  implicit none

contains

  ! Fill an n x n matrix with 1 to n**2, in an inward, clockwise spiral.
  function spiral(n) result(matrix)
    integer, intent(in) :: n
    integer :: matrix(n, n)
    integer :: row, col, d_row, d_col, step, run, next

    row = 1
    col = 0
    d_row = 0
    d_col = 1
    next = 1

    ! The straight runs have lengths n, n-1, n-1, n-2, n-2, ... 1, 1
    do run = 1, 2 * n - 1
      do step = 1, n - run / 2
        row = row + d_row
        col = col + d_col
        matrix(row, col) = next
        next = next + 1
      end do
      call turn_right(d_row, d_col)
    end do
  end function spiral

  subroutine turn_right(d_row, d_col)
    integer, intent(inout) :: d_row, d_col
    integer :: old_d_row

    old_d_row = d_row
    d_row = d_col
    d_col = -old_d_row
  end subroutine turn_right

end module spiral_matrix
