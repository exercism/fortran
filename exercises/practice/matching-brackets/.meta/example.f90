module matching_brackets
  implicit none
  private
  public :: isPaired

  ! Matching brackets have the same position in both strings
  character(len=*), parameter :: OPENING = "([{"
  character(len=*), parameter :: CLOSING = ")]}"

contains

  ! Are all the brackets in the text matched and nested correctly?
  pure function isPaired(value) result(paired)
    character(len=*), intent(in) :: value
    logical :: paired
    integer :: stack(len(value)) ! The kinds of the brackets that are still open
    integer :: depth, i, kind_opened, kind_closed

    paired = .false.
    depth = 0
    do i = 1, len(value)
      kind_opened = index(OPENING, value(i:i))
      kind_closed = index(CLOSING, value(i:i))

      if (kind_opened > 0) then
        depth = depth + 1
        stack(depth) = kind_opened
      else if (kind_closed > 0) then
        if (depth == 0) return
        if (stack(depth) /= kind_closed) return
        depth = depth - 1
      end if
    end do
    paired = depth == 0
  end function isPaired

end module matching_brackets
