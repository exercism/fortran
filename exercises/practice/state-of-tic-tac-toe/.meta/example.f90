module state_of_tic_tac_toe
  implicit none
  private
  public :: gamestate

contains

  ! Return "win", "draw" or "ongoing", or an error message if the board is invalid
  pure function gamestate(board) result(state)
    character(len=1), intent(in) :: board(3, 3)
    character(len=:), allocatable :: state
    integer :: x_count, o_count
    logical :: x_won, o_won

    x_count = count(board == "X")
    o_count = count(board == "O")
    x_won = has_won(board, "X")
    o_won = has_won(board, "O")

    if (x_count > o_count + 1) then
      state = "Wrong turn order: X went twice"
    else if (o_count > x_count) then
      state = "Wrong turn order: O started"
    else if ((x_won .and. x_count == o_count) .or. (o_won .and. x_count > o_count)) then
      ! The winner must have made the last move
      state = "Impossible board: game should have ended after the game was won"
    else if (x_won .or. o_won) then
      state = "win"
    else if (x_count + o_count == size(board)) then
      state = "draw"
    else
      state = "ongoing"
    end if
  end function gamestate

  ! Does the player have a complete row, column or diagonal?
  pure logical function has_won(board, player)
    character(len=1), intent(in) :: board(3, 3), player
    logical :: marks(3, 3)
    integer :: i

    marks = board == player
    has_won = any(all(marks, dim=1)) .or. any(all(marks, dim=2)) &
      .or. all([(marks(i, i), i = 1, 3)]) &
      .or. all([(marks(i, 4 - i), i = 1, 3)])
  end function has_won

end module state_of_tic_tac_toe
