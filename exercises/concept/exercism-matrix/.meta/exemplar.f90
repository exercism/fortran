module exercism_matrix
  implicit none

contains

  ! Task 1
  function exercism_logo() result(logo)
    integer :: logo(11, 18)

    logo = reshape([ &
      0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, &
      0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, &
      0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, &
      0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 1, 0, &
      0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, &
      1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, &
      0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, &
      0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, &
      0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0, &
      0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, &
      0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0], &
      [11, 18], order=[2, 1])
  end function exercism_logo

  ! Task 2
  function frown(logo) result(sad_logo)
    integer, intent(in) :: logo(:, :)
    integer :: sad_logo(size(logo, 1), size(logo, 2))

    sad_logo = logo
    sad_logo(7:9, :) = logo(9:7:-1, :)
  end function frown

  ! Task 3
  function stickerwall(logo) result(wall)
    integer, intent(in) :: logo(:, :)
    integer :: wall(2 * size(logo, 1) + 1, 2 * size(logo, 2))
    integer :: sad_logo(size(logo, 1), size(logo, 2))
    integer :: rows, cols

    rows = size(logo, 1)
    cols = size(logo, 2)
    sad_logo = frown(logo)

    wall(1:rows, 1:cols) = logo
    wall(1:rows, cols + 1:) = sad_logo
    wall(rows + 1, :) = 1
    wall(rows + 2:, 1:cols) = sad_logo
    wall(rows + 2:, cols + 1:) = logo
  end function stickerwall

  ! Task 4
  function column_pixel_count(dots) result(counts)
    integer, intent(in) :: dots(:, :)
    integer :: counts(size(dots, 1), size(dots, 2))

    counts = dots * spread(count(dots /= 0, dim=1), dim=1, ncopies=size(dots, 1))
  end function column_pixel_count

  ! Task 5
  function lie_down(logo) result(sideways)
    integer, intent(in) :: logo(:, :)
    integer :: sideways(size(logo, 2), size(logo, 1))

    sideways = transpose(logo)
  end function lie_down

end module exercism_matrix
