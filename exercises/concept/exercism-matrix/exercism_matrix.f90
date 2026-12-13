module exercism_matrix
  implicit none

contains

  ! Task 1
  function exercism_logo() result(logo)
    integer :: logo(11, 18)

    logo = -1 ! Replace this line with your implementation
  end function exercism_logo

  ! Task 2
  function frown(logo) result(sad_logo)
    integer, intent(in) :: logo(:, :)
    integer :: sad_logo(size(logo, 1), size(logo, 2))

    sad_logo = -1 ! Replace this line with your implementation
  end function frown

  ! Task 3
  function stickerwall(logo) result(wall)
    integer, intent(in) :: logo(:, :)
    integer :: wall(2 * size(logo, 1) + 1, 2 * size(logo, 2))

    wall = -1 ! Replace this line with your implementation
  end function stickerwall

  ! Task 4
  function column_pixel_count(dots) result(counts)
    integer, intent(in) :: dots(:, :)
    integer :: counts(size(dots, 1), size(dots, 2))

    counts = -1 ! Replace this line with your implementation
  end function column_pixel_count

  ! Task 5
  function lie_down(logo) result(sideways)
    integer, intent(in) :: logo(:, :)
    integer :: sideways(size(logo, 2), size(logo, 1))

    sideways = -1 ! Replace this line with your implementation
  end function lie_down

end module exercism_matrix
