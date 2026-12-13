program lillys_lasagna_leftovers_test_main
  use TesterMain
  use lillys_lasagna_leftovers
  implicit none

  integer :: test_portion
  integer :: test_remainder

  ! Task 1: Allow changing the preparation time
  call set_task(1)
  call assert_equal(150, preparation_time(10, 15), "preparation_time(10, 15)")
  call assert_equal(10, preparation_time(minutes_per_layer=5, num_layers=2), &
                    "preparation_time(minutes_per_layer=5, num_layers=2)")
  call assert_equal(190, preparation_time(10), "preparation_time(10)")
  call assert_equal(19, preparation_time(1), "preparation_time(1)")
  call assert_equal(0, preparation_time(0), "preparation_time(0)")

  ! Task 2: Allow changing the time in the oven
  call set_task(2)
  call assert_equal(337, remaining_minutes_in_oven("normal"), 'remaining_minutes_in_oven("normal")')
  call assert_equal(237, remaining_minutes_in_oven("shorter"), 'remaining_minutes_in_oven("shorter")')
  call assert_equal(137, remaining_minutes_in_oven("very short"), 'remaining_minutes_in_oven("very short")')
  call assert_equal(437, remaining_minutes_in_oven("longer"), 'remaining_minutes_in_oven("longer")')
  call assert_equal(537, remaining_minutes_in_oven(cooking_style="very long"), &
                    'remaining_minutes_in_oven(cooking_style="very long")')
  call assert_equal(337, remaining_minutes_in_oven(), "remaining_minutes_in_oven()")

  ! Task 3: Split the leftovers
  call set_task(3)
  call assert_equal(5, split_leftovers(weight=20, human=10, alien=5), &
                    "split_leftovers(weight=20, human=10, alien=5)")
  call assert_equal(8, split_leftovers(weight=20, alien=10, human=2), &
                    "split_leftovers(weight=20, alien=10, human=2)")
  call assert_equal(4, split_leftovers(alien=12, weight=20, human=4), &
                    "split_leftovers(alien=12, weight=20, human=4)")
  call assert_equal(20, split_leftovers(30, 4, 6), "split_leftovers(30, 4, 6)")
  call assert_equal(5, split_leftovers(20, human=5), "split_leftovers(20, human=5)")
  call assert_equal(5, split_leftovers(20, alien=5), "split_leftovers(20, alien=5)")
  call assert_equal(0, split_leftovers(20), "split_leftovers(20)")
  call assert_equal(4, split_leftovers(weight=24), "split_leftovers(weight=24)")

  ! Task 4: Share the leftovers
  call set_task(4)
  test_remainder = -1
  call share_leftovers(1000, 3, test_portion, test_remainder)
  call assert_equal(333, test_portion, "share_leftovers(1000, 3, portion, remainder): portion")
  call assert_equal(1, test_remainder, "share_leftovers(1000, 3, portion, remainder): remainder")

  test_remainder = -1
  call share_leftovers(900, 3, test_portion, test_remainder)
  call assert_equal(300, test_portion, "share_leftovers(900, 3, portion, remainder): portion")
  call assert_equal(0, test_remainder, "share_leftovers(900, 3, portion, remainder): remainder")

  test_remainder = -1
  call share_leftovers(50, 4, remainder=test_remainder, portion=test_portion)
  call assert_equal(12, test_portion, "share_leftovers(50, 4, remainder=r, portion=p): portion")
  call assert_equal(2, test_remainder, "share_leftovers(50, 4, remainder=r, portion=p): remainder")

  call share_leftovers(750, 4, test_portion)
  call assert_equal(187, test_portion, "share_leftovers(750, 4, portion), without the remainder")

  call test_report()

end program lillys_lasagna_leftovers_test_main
