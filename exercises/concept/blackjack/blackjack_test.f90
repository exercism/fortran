program blackjack_test_main
  use TesterMain
  use blackjack
  implicit none

  ! Task 1: Calculate the value of a card
  call set_task(1)
  call assert_equal(11, parse_card("ace"), 'parse_card("ace")')
  call assert_equal(2, parse_card("two"), 'parse_card("two")')
  call assert_equal(3, parse_card("three"), 'parse_card("three")')
  call assert_equal(4, parse_card("four"), 'parse_card("four")')
  call assert_equal(5, parse_card("five"), 'parse_card("five")')
  call assert_equal(6, parse_card("six"), 'parse_card("six")')
  call assert_equal(7, parse_card("seven"), 'parse_card("seven")')
  call assert_equal(8, parse_card("eight"), 'parse_card("eight")')
  call assert_equal(9, parse_card("nine"), 'parse_card("nine")')
  call assert_equal(10, parse_card("ten"), 'parse_card("ten")')
  call assert_equal(10, parse_card("jack"), 'parse_card("jack")')
  call assert_equal(10, parse_card("queen"), 'parse_card("queen")')
  call assert_equal(10, parse_card("king"), 'parse_card("king")')
  call assert_equal(0, parse_card("joker"), 'parse_card("joker")')

  ! Task 2: Decide on the first turn
  call set_task(2)
  call assert_equal("P", first_turn("ace", "ace", "ace"), &
                    'first_turn("ace", "ace", "ace")')
  call assert_equal("P", first_turn("ace", "ace", "jack"), &
                    'first_turn("ace", "ace", "jack")')
  call assert_equal("S", first_turn("jack", "jack", "ace"), &
                    'first_turn("jack", "jack", "ace")')
  call assert_equal("S", first_turn("king", "king", "ace"), &
                    'first_turn("king", "king", "ace")')
  call assert_equal("H", first_turn("two", "two", "ace"), &
                    'first_turn("two", "two", "ace")')
  call assert_equal("H", first_turn("five", "five", "ace"), &
                    'first_turn("five", "five", "ace")')
  call assert_equal("S", first_turn("ace", "jack", "ace"), &
                    'first_turn("ace", "jack", "ace")')
  call assert_equal("S", first_turn("king", "ace", "queen"), &
                    'first_turn("king", "ace", "queen")')
  call assert_equal("S", first_turn("ace", "king", "ace"), &
                    'first_turn("ace", "king", "ace")')
  call assert_equal("S", first_turn("ace", "king", "ten"), &
                    'first_turn("ace", "king", "ten")')
  call assert_equal("W", first_turn("ace", "ten", "five"), &
                    'first_turn("ace", "ten", "five")')
  call assert_equal("W", first_turn("ace", "king", "nine"), &
                    'first_turn("ace", "king", "nine")')
  call assert_equal("S", first_turn("ten", "king", "ace"), &
                    'first_turn("ten", "king", "ace")')
  call assert_equal("S", first_turn("ten", "nine", "ace"), &
                    'first_turn("ten", "nine", "ace")')
  call assert_equal("S", first_turn("ten", "eight", "ace"), &
                    'first_turn("ten", "eight", "ace")')
  call assert_equal("S", first_turn("seven", "king", "ace"), &
                    'first_turn("seven", "king", "ace")')
  call assert_equal("S", first_turn("ten", "six", "six"), &
                    'first_turn("ten", "six", "six")')
  call assert_equal("H", first_turn("ten", "six", "seven"), &
                    'first_turn("ten", "six", "seven")')
  call assert_equal("H", first_turn("ten", "six", "ace"), &
                    'first_turn("ten", "six", "ace")')
  call assert_equal("S", first_turn("ten", "five", "six"), &
                    'first_turn("ten", "five", "six")')
  call assert_equal("H", first_turn("ten", "five", "seven"), &
                    'first_turn("ten", "five", "seven")')
  call assert_equal("H", first_turn("ten", "five", "king"), &
                    'first_turn("ten", "five", "king")')
  call assert_equal("S", first_turn("ten", "four", "six"), &
                    'first_turn("ten", "four", "six")')
  call assert_equal("H", first_turn("ten", "four", "seven"), &
                    'first_turn("ten", "four", "seven")')
  call assert_equal("H", first_turn("ten", "four", "queen"), &
                    'first_turn("ten", "four", "queen")')
  call assert_equal("S", first_turn("ten", "three", "six"), &
                    'first_turn("ten", "three", "six")')
  call assert_equal("H", first_turn("ten", "three", "seven"), &
                    'first_turn("ten", "three", "seven")')
  call assert_equal("H", first_turn("ten", "three", "queen"), &
                    'first_turn("ten", "three", "queen")')
  call assert_equal("S", first_turn("ten", "two", "six"), &
                    'first_turn("ten", "two", "six")')
  call assert_equal("H", first_turn("ten", "two", "seven"), &
                    'first_turn("ten", "two", "seven")')
  call assert_equal("H", first_turn("ten", "two", "queen"), &
                    'first_turn("ten", "two", "queen")')
  call assert_equal("H", first_turn("nine", "two", "queen"), &
                    'first_turn("nine", "two", "queen")')
  call assert_equal("H", first_turn("eight", "two", "two"), &
                    'first_turn("eight", "two", "two")')
  call assert_equal("H", first_turn("three", "two", "queen"), &
                    'first_turn("three", "two", "queen")')
  call assert_equal("H", first_turn("two", "two", "five"), &
                    'first_turn("two", "two", "five")')
  call assert_equal("H", first_turn("five", "queen", "ace"), &
                    'first_turn("five", "queen", "ace")')

  call test_report()

end program blackjack_test_main
