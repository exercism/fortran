module magician_in_training
  implicit none

contains

  ! Task 1
  subroutine insert_at_top(stack, card)
    integer, allocatable, intent(inout) :: stack(:)
    integer, intent(in) :: card

    if (allocated(stack)) then
      stack = [stack, card]
    else
      stack = [card]
    end if
  end subroutine insert_at_top

  ! Task 2
  subroutine remove_card(stack, position)
    integer, allocatable, intent(inout) :: stack(:)
    integer, intent(in) :: position

    if (position >= 1 .and. position <= size(stack)) then
      stack = [stack(:position - 1), stack(position + 1:)]
    end if
  end subroutine remove_card

  ! Task 3
  subroutine insert_card(stack, position, card)
    integer, allocatable, intent(inout) :: stack(:)
    integer, intent(in) :: position
    integer, intent(in) :: card

    if (position >= 1 .and. position <= size(stack) + 1) then
      stack = [stack(:position - 1), card, stack(position:)]
    end if
  end subroutine insert_card

  ! Task 4
  function high_cards(stack, threshold) result(cards)
    integer, intent(in) :: stack(:)
    integer, intent(in) :: threshold
    integer, allocatable :: cards(:)
    integer :: i, n

    allocate(cards(count(stack > threshold)))
    n = 0
    do i = 1, size(stack)
      if (stack(i) > threshold) then
        n = n + 1
        cards(n) = stack(i)
      end if
    end do
  end function high_cards

  ! Task 5
  subroutine clear_stack(stack)
    integer, allocatable, intent(inout) :: stack(:)

    if (allocated(stack)) deallocate(stack)
  end subroutine clear_stack

end module magician_in_training
