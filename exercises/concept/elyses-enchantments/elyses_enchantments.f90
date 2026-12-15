module elyses_enchantments
  implicit none

contains

  ! Task 1
  integer function get_card(stack, position)
    integer, intent(in) :: stack(:)
    integer, intent(in) :: position

    get_card = -1 ! Replace this line with your implementation
  end function get_card

  ! Task 2
  function set_card(stack, position, card) result(new_stack)
    integer, intent(in) :: stack(:)
    integer, intent(in) :: position
    integer, intent(in) :: card
    integer :: new_stack(size(stack))

    new_stack = -1 ! Replace this line with your implementation
  end function set_card

  ! Task 3
  function make_stack(card, number) result(stack)
    integer, intent(in) :: card
    integer, intent(in) :: number
    integer :: stack(number)

    stack = -1 ! Replace this line with your implementation
  end function make_stack

  ! Task 4
  function enchant(stack) result(new_stack)
    integer, intent(in) :: stack(:)
    integer :: new_stack(size(stack))

    new_stack = -1 ! Replace this line with your implementation
  end function enchant

  ! Task 5
  function swap_top_and_bottom(stack) result(new_stack)
    integer, intent(in) :: stack(:)
    integer :: new_stack(size(stack))

    new_stack = -1 ! Replace this line with your implementation
  end function swap_top_and_bottom

  ! Task 6
  function top_cards(stack, number) result(cards)
    integer, intent(in) :: stack(:)
    integer, intent(in) :: number
    integer :: cards(number)

    cards = -1 ! Replace this line with your implementation
  end function top_cards

  ! Task 7
  integer function find_card(stack, card)
    integer, intent(in) :: stack(:)
    integer, intent(in) :: card

    find_card = -1 ! Replace this line with your implementation
  end function find_card

  ! Task 8
  integer function stack_total(stack)
    integer, intent(in) :: stack(:)

    stack_total = -1 ! Replace this line with your implementation
  end function stack_total

end module elyses_enchantments
