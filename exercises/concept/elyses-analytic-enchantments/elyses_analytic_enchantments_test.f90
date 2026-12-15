program elyses_analytic_enchantments_test_main
  use TesterMain
  use elyses_analytic_enchantments
  implicit none

  ! Task 1: Find the position of a card
  call set_task(1)
  call assert_equal(4, get_card_position([9, 7, 3, 2], 2), 'get_card_position([9, 7, 3, 2], 2)')
  call assert_equal(1, get_card_position([1, 2, 3], 1), 'get_card_position([1, 2, 3], 1), the first card')
  call assert_equal(0, get_card_position([1, 2, 3], 4), 'get_card_position([1, 2, 3], 4), not in the stack')
  call assert_equal(2, get_card_position([5, 8, 1, 8], 8), 'get_card_position([5, 8, 1, 8], 8), the first of two')

  ! Task 2: Find the position of the first even card
  call set_task(2)
  call assert_equal(2, first_even_card_position([5, 2, 3, 1]), 'first_even_card_position([5, 2, 3, 1])')
  call assert_equal(1, first_even_card_position([2, 4, 1, 3]), 'first_even_card_position([2, 4, 1, 3])')
  call assert_equal(4, first_even_card_position([1, 3, 5, 10]), 'first_even_card_position([1, 3, 5, 10])')
  call assert_equal(0, first_even_card_position([1, 3, 5]), 'first_even_card_position([1, 3, 5]), no even card')

  ! Task 3: Pick out the odd cards
  call set_task(3)
  call assert_equal([7, 9], odd_cards([4, 2, 8, 7, 9]), 'odd_cards([4, 2, 8, 7, 9])')
  call assert_equal([1, 3, 5], odd_cards([1, 3, 5]), 'odd_cards([1, 3, 5]), all odd')
  call assert_equal([5, 3, 1], odd_cards([10, 5, 2, 3, 6, 1]), 'odd_cards([10, 5, 2, 3, 6, 1])')
  call assert_equal([9], odd_cards([9]), 'odd_cards([9]), a single card')
  call assert_equal([integer ::], odd_cards([2, 4, 6]), 'odd_cards([2, 4, 6]), no odd card')

  ! Task 4: Add up the even cards
  call set_task(4)
  call assert_equal(12, even_card_total([3, 2, 6, 4, 9]), 'even_card_total([3, 2, 6, 4, 9])')
  call assert_equal(12, even_card_total([2, 4, 6]), 'even_card_total([2, 4, 6]), all even')
  call assert_equal(0, even_card_total([1, 3, 5]), 'even_card_total([1, 3, 5]), no even card')
  call assert_equal(10, even_card_total([10]), 'even_card_total([10]), a single card')

  ! Task 5: Make every card even
  call set_task(5)
  call assert_equal([4, 2, 8, 8, 10], make_all_even([4, 2, 8, 7, 9]), 'make_all_even([4, 2, 8, 7, 9])')
  call assert_equal([2, 4, 6], make_all_even([1, 3, 5]), 'make_all_even([1, 3, 5]), all odd')
  call assert_equal([2, 4, 6], make_all_even([2, 4, 6]), 'make_all_even([2, 4, 6]), all even')
  call assert_equal([10, 6, 2, 10], make_all_even([10, 5, 2, 9]), 'make_all_even([10, 5, 2, 9])')

  call test_report()

end program elyses_analytic_enchantments_test_main
