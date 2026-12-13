program elyses_enchantments_test_main
  use TesterMain
  use elyses_enchantments
  implicit none

  ! Task 1: Retrieve a card from a stack
  call set_task(1)
  call assert_equal(4, get_card([1, 2, 4, 1], 3), 'get_card([1, 2, 4, 1], 3)')
  call assert_equal(1, get_card([1, 2, 4, 1], 1), 'get_card([1, 2, 4, 1], 1), the bottom card')
  call assert_equal(8, get_card([1, 2, 4, 8], 4), 'get_card([1, 2, 4, 8], 4), the top card')
  call assert_equal(9, get_card([9], 1), 'get_card([9], 1), the only card')

  ! Task 2: Exchange a card in the stack
  call set_task(2)
  call assert_equal([1, 2, 6, 1], set_card([1, 2, 4, 1], 3, 6), 'set_card([1, 2, 4, 1], 3, 6)')
  call assert_equal([7, 2, 4, 1], set_card([1, 2, 4, 1], 1, 7), &
                    'set_card([1, 2, 4, 1], 1, 7), the bottom card')
  call assert_equal([1, 2, 4, 10], set_card([1, 2, 4, 1], 4, 10), &
                    'set_card([1, 2, 4, 1], 4, 10), the top card')
  call assert_equal([5], set_card([3], 1, 5), 'set_card([3], 1, 5), the only card')

  ! Task 3: Conjure a stack of cards
  call set_task(3)
  call assert_equal([7, 7, 7], make_stack(7, 3), 'make_stack(7, 3)')
  call assert_equal([2], make_stack(2, 1), 'make_stack(2, 1)')
  call assert_equal([10, 10, 10, 10, 10], make_stack(10, 5), 'make_stack(10, 5)')

  ! Task 4: Enchant the stack
  call set_task(4)
  call assert_equal([2, 4, 8, 2], enchant([1, 2, 4, 1]), 'enchant([1, 2, 4, 1])')
  call assert_equal([20], enchant([10]), 'enchant([10])')
  call assert_equal([14, 6, 18, 2, 10], enchant([7, 3, 9, 1, 5]), 'enchant([7, 3, 9, 1, 5])')

  ! Task 5: Swap the top and bottom cards
  call set_task(5)
  call assert_equal([1, 9, 7, 5], swap_top_and_bottom([5, 9, 7, 1]), &
                    'swap_top_and_bottom([5, 9, 7, 1])')
  call assert_equal([2, 3], swap_top_and_bottom([3, 2]), 'swap_top_and_bottom([3, 2])')
  call assert_equal([6], swap_top_and_bottom([6]), 'swap_top_and_bottom([6]), the only card')
  call assert_equal([4, 4, 8, 4], swap_top_and_bottom([4, 4, 8, 4]), &
                    'swap_top_and_bottom([4, 4, 8, 4]), with equal top and bottom')

  ! Task 6: Take the top cards
  call set_task(6)
  call assert_equal([7, 1], top_cards([5, 9, 7, 1], 2), 'top_cards([5, 9, 7, 1], 2)')
  call assert_equal([1], top_cards([5, 9, 7, 1], 1), 'top_cards([5, 9, 7, 1], 1)')
  call assert_equal([5, 9, 7, 1], top_cards([5, 9, 7, 1], 4), &
                    'top_cards([5, 9, 7, 1], 4), the whole stack')
  call assert_equal([3, 8, 6], top_cards([2, 10, 3, 8, 6], 3), 'top_cards([2, 10, 3, 8, 6], 3)')

  ! Task 7: Find a card
  call set_task(7)
  call assert_equal(3, find_card([5, 9, 7, 1], 7), 'find_card([5, 9, 7, 1], 7)')
  call assert_equal(1, find_card([5, 9, 7, 1], 5), 'find_card([5, 9, 7, 1], 5), the bottom card')
  call assert_equal(4, find_card([5, 9, 7, 1], 1), 'find_card([5, 9, 7, 1], 1), the top card')
  call assert_equal(0, find_card([5, 9, 7, 1], 10), 'find_card([5, 9, 7, 1], 10), not in the stack')
  call assert_equal(2, find_card([3, 2, 6, 2], 2), 'find_card([3, 2, 6, 2], 2), the lowest position')
  call assert_equal(0, find_card([integer ::], 4), 'find_card([integer ::], 4), an empty stack')

  ! Task 8: Add up the stack
  call set_task(8)
  call assert_equal(8, stack_total([1, 2, 4, 1]), 'stack_total([1, 2, 4, 1])')
  call assert_equal(5, stack_total([5]), 'stack_total([5])')
  call assert_equal(55, stack_total([1, 2, 3, 4, 5, 6, 7, 8, 9, 10]), 'stack_total of the cards 1 to 10')
  call assert_equal(0, stack_total([integer ::]), 'stack_total([integer ::]), an empty stack')

  call test_report()

end program elyses_enchantments_test_main
