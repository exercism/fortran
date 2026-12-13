module blackjack
  implicit none

contains

  ! Task 1
  integer function parse_card(card)
    character(len=*), intent(in) :: card

    parse_card = -1 ! Replace this line with your implementation
  end function parse_card

  ! Task 2
  character function first_turn(card1, card2, dealer_card)
    character(len=*), intent(in) :: card1
    character(len=*), intent(in) :: card2
    character(len=*), intent(in) :: dealer_card

    first_turn = "?" ! Replace this line with your implementation
  end function first_turn

end module blackjack
