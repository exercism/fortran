program magician_in_training_test_main
  use TesterMain
  use magician_in_training
  implicit none

  integer, allocatable :: test_stack(:)

  ! Task 1: Insert a card at the top of the stack
  call set_task(1)
  test_stack = [5, 9, 7, 1]
  call insert_at_top(test_stack, 8)
  call assert_equal([5, 9, 7, 1, 8], test_stack, "insert 8 at the top of [5, 9, 7, 1]")

  test_stack = [2]
  call insert_at_top(test_stack, 2)
  call assert_equal([2, 2], test_stack, "insert 2 at the top of [2]")

  test_stack = [integer ::]
  call insert_at_top(test_stack, 4)
  call assert_equal([4], test_stack, "insert 4 at the top of an empty stack")

  if (allocated(test_stack)) deallocate(test_stack)
  call insert_at_top(test_stack, 3)
  call assert_equal([3], test_stack, "insert 3 at the top of an unallocated stack")

  ! Task 2: Remove a card from the stack
  call set_task(2)
  test_stack = [3, 2, 6, 4, 8]
  call remove_card(test_stack, 3)
  call assert_equal([3, 2, 4, 8], test_stack, "remove position 3 from [3, 2, 6, 4, 8]")

  test_stack = [3, 2, 6, 4, 8]
  call remove_card(test_stack, 1)
  call assert_equal([2, 6, 4, 8], test_stack, "remove position 1, the bottom card")

  test_stack = [3, 2, 6, 4, 8]
  call remove_card(test_stack, 5)
  call assert_equal([3, 2, 6, 4], test_stack, "remove position 5, the top card")

  test_stack = [7]
  call remove_card(test_stack, 1)
  call assert_equal([integer ::], test_stack, "remove the only card")

  test_stack = [3, 2, 6, 4, 8]
  call remove_card(test_stack, 0)
  call assert_equal([3, 2, 6, 4, 8], test_stack, "position 0 leaves the stack unchanged")

  test_stack = [3, 2, 6, 4, 8]
  call remove_card(test_stack, 6)
  call assert_equal([3, 2, 6, 4, 8], test_stack, "position 6 of 5 cards leaves the stack unchanged")

  test_stack = [integer ::]
  call remove_card(test_stack, 1)
  call assert_equal([integer ::], test_stack, "removing from an empty stack leaves it empty")

  ! Task 3: Insert a card in the stack
  call set_task(3)
  test_stack = [5, 9, 7, 1]
  call insert_card(test_stack, 3, 8)
  call assert_equal([5, 9, 8, 7, 1], test_stack, "insert 8 at position 3 of [5, 9, 7, 1]")

  test_stack = [5, 9, 7, 1]
  call insert_card(test_stack, 1, 8)
  call assert_equal([8, 5, 9, 7, 1], test_stack, "insert 8 at position 1, the bottom")

  test_stack = [5, 9, 7, 1]
  call insert_card(test_stack, 5, 8)
  call assert_equal([5, 9, 7, 1, 8], test_stack, "insert 8 at position 5, the new top")

  test_stack = [integer ::]
  call insert_card(test_stack, 1, 6)
  call assert_equal([6], test_stack, "insert 6 at position 1 of an empty stack")

  test_stack = [5, 9, 7, 1]
  call insert_card(test_stack, 0, 8)
  call assert_equal([5, 9, 7, 1], test_stack, "position 0 leaves the stack unchanged")

  test_stack = [5, 9, 7, 1]
  call insert_card(test_stack, 6, 8)
  call assert_equal([5, 9, 7, 1], test_stack, "position 6 of 4 cards leaves the stack unchanged")

  ! Task 4: Pick out the high cards
  call set_task(4)
  call assert_equal([9, 7, 8], high_cards([5, 9, 7, 1, 8], 6), "high_cards([5, 9, 7, 1, 8], 6)")
  call assert_equal([5, 9, 7, 1, 8], high_cards([5, 9, 7, 1, 8], 0), "high_cards([5, 9, 7, 1, 8], 0)")
  call assert_equal([10], high_cards([10, 9, 9], 9), "high_cards([10, 9, 9], 9)")
  call assert_equal([integer ::], high_cards([5, 9, 7, 1, 8], 10), "high_cards([5, 9, 7, 1, 8], 10)")
  call assert_equal([integer ::], high_cards([integer ::], 3), "high_cards of an empty stack")

  ! Task 5: Clear the stack
  call set_task(5)
  test_stack = [5, 9, 7]
  call clear_stack(test_stack)
  call assert_equal(.false., allocated(test_stack), "clearing [5, 9, 7] leaves it unallocated")

  test_stack = [integer ::]
  call clear_stack(test_stack)
  call assert_equal(.false., allocated(test_stack), "clearing an empty stack leaves it unallocated")

  ! Last, since deallocating an unallocated array stops the program
  if (allocated(test_stack)) deallocate(test_stack)
  call clear_stack(test_stack)
  call assert_equal(.false., allocated(test_stack), "clearing an unallocated stack does nothing")

  call test_report()

end program magician_in_training_test_main
