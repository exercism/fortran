! These tests are auto-generated with test data from:
! https://github.com/exercism/problem-specifications/blob/main/exercises/state-of-tic-tac-toe/canonical-data.json
! File last updated on 2026-12-28T17:15:56+00:00

program state_of_tic_tac_toe_test_main
  use TesterMain
  use state_of_tic_tac_toe

  implicit none

  ! Test 1: Finished game where X won via left column victory
  call assert_equal("win", &
    gamestate(reshape([character(len=1) :: &
      "X", "O", "O", &
      "X", " ", " ", &
      "X", " ", " "], [3, 3], order=[2, 1])), &
    "Finished game where X won via left column victory")

  ! Test 2: Finished game where X won via middle column victory
  call assert_equal("win", &
    gamestate(reshape([character(len=1) :: &
      "O", "X", "O", &
      " ", "X", " ", &
      " ", "X", " "], [3, 3], order=[2, 1])), &
    "Finished game where X won via middle column victory")

  ! Test 3: Finished game where X won via right column victory
  call assert_equal("win", &
    gamestate(reshape([character(len=1) :: &
      "O", "O", "X", &
      " ", " ", "X", &
      " ", " ", "X"], [3, 3], order=[2, 1])), &
    "Finished game where X won via right column victory")

  ! Test 4: Finished game where O won via left column victory
  call assert_equal("win", &
    gamestate(reshape([character(len=1) :: &
      "O", "X", "X", &
      "O", "X", " ", &
      "O", " ", " "], [3, 3], order=[2, 1])), &
    "Finished game where O won via left column victory")

  ! Test 5: Finished game where O won via middle column victory
  call assert_equal("win", &
    gamestate(reshape([character(len=1) :: &
      "X", "O", "X", &
      " ", "O", "X", &
      " ", "O", " "], [3, 3], order=[2, 1])), &
    "Finished game where O won via middle column victory")

  ! Test 6: Finished game where O won via right column victory
  call assert_equal("win", &
    gamestate(reshape([character(len=1) :: &
      "X", "X", "O", &
      " ", "X", "O", &
      " ", " ", "O"], [3, 3], order=[2, 1])), &
    "Finished game where O won via right column victory")

  ! Test 7: Finished game where X won via top row victory
  call assert_equal("win", &
    gamestate(reshape([character(len=1) :: &
      "X", "X", "X", &
      "X", "O", "O", &
      "O", " ", " "], [3, 3], order=[2, 1])), &
    "Finished game where X won via top row victory")

  ! Test 8: Finished game where X won via middle row victory
  call assert_equal("win", &
    gamestate(reshape([character(len=1) :: &
      "O", " ", " ", &
      "X", "X", "X", &
      " ", "O", " "], [3, 3], order=[2, 1])), &
    "Finished game where X won via middle row victory")

  ! Test 9: Finished game where X won via bottom row victory
  call assert_equal("win", &
    gamestate(reshape([character(len=1) :: &
      " ", "O", "O", &
      "O", " ", "X", &
      "X", "X", "X"], [3, 3], order=[2, 1])), &
    "Finished game where X won via bottom row victory")

  ! Test 10: Finished game where O won via top row victory
  call assert_equal("win", &
    gamestate(reshape([character(len=1) :: &
      "O", "O", "O", &
      "X", "X", "O", &
      "X", "X", " "], [3, 3], order=[2, 1])), &
    "Finished game where O won via top row victory")

  ! Test 11: Finished game where O won via middle row victory
  call assert_equal("win", &
    gamestate(reshape([character(len=1) :: &
      "X", "X", " ", &
      "O", "O", "O", &
      "X", " ", " "], [3, 3], order=[2, 1])), &
    "Finished game where O won via middle row victory")

  ! Test 12: Finished game where O won via bottom row victory
  call assert_equal("win", &
    gamestate(reshape([character(len=1) :: &
      "X", "O", "X", &
      " ", "X", "X", &
      "O", "O", "O"], [3, 3], order=[2, 1])), &
    "Finished game where O won via bottom row victory")

  ! Test 13: Finished game where X won via falling diagonal victory
  call assert_equal("win", &
    gamestate(reshape([character(len=1) :: &
      "X", "O", "O", &
      " ", "X", " ", &
      " ", " ", "X"], [3, 3], order=[2, 1])), &
    "Finished game where X won via falling diagonal victory")

  ! Test 14: Finished game where X won via rising diagonal victory
  call assert_equal("win", &
    gamestate(reshape([character(len=1) :: &
      "O", " ", "X", &
      "O", "X", " ", &
      "X", " ", " "], [3, 3], order=[2, 1])), &
    "Finished game where X won via rising diagonal victory")

  ! Test 15: Finished game where O won via falling diagonal victory
  call assert_equal("win", &
    gamestate(reshape([character(len=1) :: &
      "O", "X", "X", &
      "O", "O", "X", &
      "X", " ", "O"], [3, 3], order=[2, 1])), &
    "Finished game where O won via falling diagonal victory")

  ! Test 16: Finished game where O won via rising diagonal victory
  call assert_equal("win", &
    gamestate(reshape([character(len=1) :: &
      " ", " ", "O", &
      " ", "O", "X", &
      "O", "X", "X"], [3, 3], order=[2, 1])), &
    "Finished game where O won via rising diagonal victory")

  ! Test 17: Finished game where X won via a row and a column victory
  call assert_equal("win", &
    gamestate(reshape([character(len=1) :: &
      "X", "X", "X", &
      "X", "O", "O", &
      "X", "O", "O"], [3, 3], order=[2, 1])), &
    "Finished game where X won via a row and a column victory")

  ! Test 18: Finished game where X won via two diagonal victories
  call assert_equal("win", &
    gamestate(reshape([character(len=1) :: &
      "X", "O", "X", &
      "O", "X", "O", &
      "X", "O", "X"], [3, 3], order=[2, 1])), &
    "Finished game where X won via two diagonal victories")

  ! Test 19: Draw
  call assert_equal("draw", &
    gamestate(reshape([character(len=1) :: &
      "X", "O", "X", &
      "X", "X", "O", &
      "O", "X", "O"], [3, 3], order=[2, 1])), &
    "Draw")

  ! Test 20: Another draw
  call assert_equal("draw", &
    gamestate(reshape([character(len=1) :: &
      "X", "X", "O", &
      "O", "X", "X", &
      "X", "O", "O"], [3, 3], order=[2, 1])), &
    "Another draw")

  ! Test 21: Ongoing game: one move in
  call assert_equal("ongoing", &
    gamestate(reshape([character(len=1) :: &
      " ", " ", " ", &
      "X", " ", " ", &
      " ", " ", " "], [3, 3], order=[2, 1])), &
    "Ongoing game: one move in")

  ! Test 22: Ongoing game: two moves in
  call assert_equal("ongoing", &
    gamestate(reshape([character(len=1) :: &
      "O", " ", " ", &
      " ", "X", " ", &
      " ", " ", " "], [3, 3], order=[2, 1])), &
    "Ongoing game: two moves in")

  ! Test 23: Ongoing game: five moves in
  call assert_equal("ongoing", &
    gamestate(reshape([character(len=1) :: &
      "X", " ", " ", &
      " ", "X", "O", &
      "O", "X", " "], [3, 3], order=[2, 1])), &
    "Ongoing game: five moves in")

  ! Test 24: Invalid board: X went twice
  call assert_equal("Wrong turn order: X went twice", &
    gamestate(reshape([character(len=1) :: &
      "X", "X", " ", &
      " ", " ", " ", &
      " ", " ", " "], [3, 3], order=[2, 1])), &
    "Invalid board: X went twice")

  ! Test 25: Invalid board: O started
  call assert_equal("Wrong turn order: O started", &
    gamestate(reshape([character(len=1) :: &
      "O", "O", "X", &
      " ", " ", " ", &
      " ", " ", " "], [3, 3], order=[2, 1])), &
    "Invalid board: O started")

  ! Test 26: Invalid board: X won and O kept playing
  call assert_equal("Impossible board: game should have ended after the game was won", &
    gamestate(reshape([character(len=1) :: &
      "X", "X", "X", &
      "O", "O", "O", &
      " ", " ", " "], [3, 3], order=[2, 1])), &
    "Invalid board: X won and O kept playing")

  ! Test 27: Invalid board: players kept playing after a win
  call assert_equal("Impossible board: game should have ended after the game was won", &
    gamestate(reshape([character(len=1) :: &
      "X", "X", "X", &
      "O", "O", "O", &
      "X", "O", "X"], [3, 3], order=[2, 1])), &
    "Invalid board: players kept playing after a win")

  ! Test 28: Invalid board: O kept playing after X wins
  call assert_equal("Impossible board: game should have ended after the game was won", &
    gamestate(reshape([character(len=1) :: &
      "O", "O", " ", &
      "X", "X", "X", &
      " ", "O", " "], [3, 3], order=[2, 1])), &
    "Invalid board: O kept playing after X wins")

  ! Test 29: Invalid board: X kept playing after O wins
  call assert_equal("Impossible board: game should have ended after the game was won", &
    gamestate(reshape([character(len=1) :: &
      "X", "X", " ", &
      "O", "O", "O", &
      " ", "X", "X"], [3, 3], order=[2, 1])), &
    "Invalid board: X kept playing after O wins")

  call test_report()

end program
