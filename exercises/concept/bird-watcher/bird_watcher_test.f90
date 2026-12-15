program bird_watcher_test_main
  use TesterMain
  use bird_watcher
  implicit none

  ! Task 1: Check how many birds visited today
  call set_task(1)
  call assert_equal(1, today([2, 5, 0, 7, 4, 1]), 'today([2, 5, 0, 7, 4, 1])')
  call assert_equal(0, today([0, 0, 1, 0, 0, 1, 0]), 'today([0, 0, 1, 0, 0, 1, 0])')
  call assert_equal(10, today([8, 8, 9, 5, 4, 7, 10]), 'today([8, 8, 9, 5, 4, 7, 10])')

  ! Task 2: Increment today's count
  call set_task(2)
  call assert_equal([2, 5, 0, 7, 4, 2], increment_todays_count([2, 5, 0, 7, 4, 1]), &
                    'increment_todays_count([2, 5, 0, 7, 4, 1])')
  call assert_equal([0, 0, 0, 4, 2, 3, 1], increment_todays_count([0, 0, 0, 4, 2, 3, 0]), &
                    'increment_todays_count([0, 0, 0, 4, 2, 3, 0]), no visits yet today')
  call assert_equal([8, 8, 9, 2, 1, 6, 5], increment_todays_count([8, 8, 9, 2, 1, 6, 4]), &
                    'increment_todays_count([8, 8, 9, 2, 1, 6, 4])')
  call assert_equal([1], increment_todays_count([0]), 'increment_todays_count([0]), a single day')

  ! Task 3: Check if there was a day with no visiting birds
  call set_task(3)
  call assert_equal(.true., has_day_without_birds([2, 5, 0, 7, 4, 1]), &
                    'has_day_without_birds([2, 5, 0, 7, 4, 1])')
  call assert_equal(.true., has_day_without_birds([5, 5, 4, 0, 7, 6, 7]), &
                    'has_day_without_birds([5, 5, 4, 0, 7, 6, 7])')
  call assert_equal(.false., has_day_without_birds([4, 5, 9, 10, 9, 4, 3]), &
                    'has_day_without_birds([4, 5, 9, 10, 9, 4, 3])')
  call assert_equal(.true., has_day_without_birds([0, 5, 4, 3, 7, 6, 0]), &
                    'has_day_without_birds([0, 5, 4, 3, 7, 6, 0])')

  ! Task 4: Calculate the number of visiting birds for the first number of days
  call set_task(4)
  call assert_equal(14, count_for_first_days([2, 5, 0, 7, 4, 1], 4), &
                    'count_for_first_days([2, 5, 0, 7, 4, 1], 4)')
  call assert_equal(1, count_for_first_days([0, 0, 1, 0, 0, 1, 0], 3), &
                    'count_for_first_days([0, 0, 1, 0, 0, 1, 0], 3)')
  call assert_equal(48, count_for_first_days([5, 9, 12, 6, 8, 8, 17], 6), &
                    'count_for_first_days([5, 9, 12, 6, 8, 8, 17], 6)')
  call assert_equal(5, count_for_first_days([5, 9, 12, 6, 8, 8, 17], 1), &
                    'count_for_first_days([5, 9, 12, 6, 8, 8, 17], 1), the first day only')
  call assert_equal(65, count_for_first_days([5, 9, 12, 6, 8, 8, 17], 7), &
                    'count_for_first_days([5, 9, 12, 6, 8, 8, 17], 7), the whole week')

  ! Task 5: Calculate the number of busy days
  call set_task(5)
  call assert_equal(2, busy_days([2, 5, 0, 7, 4, 1]), 'busy_days([2, 5, 0, 7, 4, 1])')
  call assert_equal(0, busy_days([1, 1, 1, 0, 0, 0, 0]), 'busy_days([1, 1, 1, 0, 0, 0, 0])')
  call assert_equal(5, busy_days([4, 9, 5, 7, 8, 8, 2]), 'busy_days([4, 9, 5, 7, 8, 8, 2])')
  call assert_equal(7, busy_days([5, 5, 5, 5, 5, 5, 5]), 'busy_days([5, 5, 5, 5, 5, 5, 5]), exactly 5 birds every day')

  ! Task 6: Find the busiest day
  call set_task(6)
  call assert_equal(4, busiest_day([2, 5, 0, 7, 4, 1]), 'busiest_day([2, 5, 0, 7, 4, 1])')
  call assert_equal(7, busiest_day([5, 9, 12, 6, 8, 8, 17]), 'busiest_day([5, 9, 12, 6, 8, 8, 17]), today')
  call assert_equal(1, busiest_day([9, 1, 1, 0, 0, 0, 0]), 'busiest_day([9, 1, 1, 0, 0, 0, 0]), the first day')
  call assert_equal(2, busiest_day([4, 9, 5, 9, 8, 9, 2]), 'busiest_day([4, 9, 5, 9, 8, 9, 2]), a tie goes to the earliest day')

  ! Task 7: Calculate averages by day of the week
  call set_task(7)
  call assert_equal(.true., &
                    all(abs(average_per_day([7, 2, 9, 1, 3, 0, 10], [2, 6, 4, 1, 3, 8, 9]) &
                            - [4.5d0, 4.0d0, 6.5d0, 1.0d0, 3.0d0, 4.0d0, 9.5d0]) < 1.0d-8), &
                    'averages of [7, 2, 9, 1, 3, 0, 10] and [2, 6, 4, 1, 3, 8, 9]')
  call assert_equal(.true., &
                    all(abs(average_per_day([1, 1, 1, 0, 0, 0, 0], [0, 0, 1, 0, 0, 1, 0]) &
                            - [0.5d0, 0.5d0, 1.0d0, 0.0d0, 0.0d0, 0.5d0, 0.0d0]) < 1.0d-8), &
                    'averages of two disappointing weeks')
  call assert_equal(.true., &
                    all(abs(average_per_day([5, 9, 12, 6, 8, 8, 17], [4, 9, 5, 7, 8, 8, 2]) &
                            - [4.5d0, 9.0d0, 8.5d0, 6.5d0, 8.0d0, 8.0d0, 9.5d0]) < 1.0d-8), &
                    'averages of two busy weeks')
  call assert_equal(32.5d0, sum(average_per_day([7, 2, 9, 1, 3, 0, 10], [2, 6, 4, 1, 3, 8, 9])), &
                    'sum of the averages of the first example')

  call test_report()

end program bird_watcher_test_main
