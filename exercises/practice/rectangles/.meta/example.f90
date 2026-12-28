module rectangles
  implicit none
  private
  public :: count_rectangles

contains

  ! For each pair of rows, scan across for vertical sides that join them.
  ! Each side forms a rectangle with every earlier side that it is still
  ! connected to by unbroken horizontal edges in both rows.
  pure function count_rectangles(diagram) result(total)
    character(len=1), dimension(:,:), intent(in) :: diagram
    integer :: total
    integer :: top, bottom, col, sides

    total = 0
    do top = 1, size(diagram, 1) - 1
      do bottom = top + 1, size(diagram, 1)
        sides = 0
        do col = 1, size(diagram, 2)
          if (.not. (is_horizontal(diagram(top, col)) .and. is_horizontal(diagram(bottom, col)))) then
            sides = 0
          else if (is_side(diagram(top:bottom, col))) then
            total = total + sides
            sides = sides + 1
          end if
        end do
      end do
    end do
  end function count_rectangles

  ! Can this character be part of a horizontal edge?
  elemental logical function is_horizontal(char)
    character(len=1), intent(in) :: char

    is_horizontal = char == "-" .or. char == "+"
  end function is_horizontal

  ! Is this section of a column an unbroken vertical edge, with a corner at each end?
  pure logical function is_side(section)
    character(len=1), dimension(:), intent(in) :: section

    is_side = section(1) == "+" .and. section(size(section)) == "+" &
      .and. all(section == "|" .or. section == "+")
  end function is_side

end module rectangles
