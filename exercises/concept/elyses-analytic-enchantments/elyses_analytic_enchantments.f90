module elyses_analytic_enchantments
  implicit none

contains

  ! Task 1
  integer function get_card_position(stack, card)
    integer, intent(in) :: stack(:)
    integer, intent(in) :: card

    get_card_position = -1 ! Replace this line with your implementation
  end function get_card_position

  ! Task 2
  integer function first_even_card_position(stack)
    integer, intent(in) :: stack(:)

    first_even_card_position = -1 ! Replace this line with your implementation
  end function first_even_card_position

  ! Task 3
  function odd_cards(stack) result(odds)
    integer, intent(in) :: stack(:)
    integer :: odds(count(mod(stack, 2) /= 0))

    odds = -1 ! Replace this line with your implementation
  end function odd_cards

  ! Task 4
  integer function even_card_total(stack)
    integer, intent(in) :: stack(:)

    even_card_total = -1 ! Replace this line with your implementation
  end function even_card_total

  ! Task 5
  function make_all_even(stack) result(new_stack)
    integer, intent(in) :: stack(:)
    integer :: new_stack(size(stack))

    new_stack = -1 ! Replace this line with your implementation
  end function make_all_even

end module elyses_analytic_enchantments
