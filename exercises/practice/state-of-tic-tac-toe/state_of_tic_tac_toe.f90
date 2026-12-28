module state_of_tic_tac_toe
  implicit none

contains

  function gamestate(board) result(state)
    character(len=1), intent(in) :: board(3, 3)
    character(len=:), allocatable :: state

    state = "" ! Replace this line in your implementation
  end function gamestate

end module state_of_tic_tac_toe
