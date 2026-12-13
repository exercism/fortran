module magician_in_training
  implicit none

contains

  ! Task 1
  subroutine insert_at_top(stack, card)
    integer, allocatable, intent(inout) :: stack(:)
    integer, intent(in) :: card

    stack = [-1] ! Replace this line with your implementation
  end subroutine insert_at_top

  ! Task 2
  subroutine remove_card(stack, position)
    integer, allocatable, intent(inout) :: stack(:)
    integer, intent(in) :: position

    stack = [-1] ! Replace this line with your implementation
  end subroutine remove_card

  ! Task 3
  subroutine insert_card(stack, position, card)
    integer, allocatable, intent(inout) :: stack(:)
    integer, intent(in) :: position
    integer, intent(in) :: card

    stack = [-1] ! Replace this line with your implementation
  end subroutine insert_card

  ! Task 4
  function high_cards(stack, threshold) result(cards)
    integer, intent(in) :: stack(:)
    integer, intent(in) :: threshold
    integer, allocatable :: cards(:)

    cards = [-1] ! Replace this line with your implementation
  end function high_cards

  ! Task 5
  subroutine clear_stack(stack)
    integer, allocatable, intent(inout) :: stack(:)

    stack = [-1] ! Replace this line with your implementation
  end subroutine clear_stack

end module magician_in_training
