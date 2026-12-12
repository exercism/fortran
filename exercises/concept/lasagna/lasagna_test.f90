program lasagna_test_main
  use TesterMain
  use lasagna
  implicit none

  ! Task 1: Set the expected bake time
  call assert_equal(60, expected_bake_time, "1. expected bake time")

  ! Task 2: Calculate the preparation time in minutes
  call assert_equal(0, preparation_time(0), "2. preparation time for no layers")
  call assert_equal(2, preparation_time(1), "2. preparation time for one layer")
  call assert_equal(8, preparation_time(4), "2. preparation time for four layers")
  call assert_equal(16, preparation_time(8), "2. preparation time for eight layers")

  ! Task 3: Calculate the remaining oven time in minutes
  call assert_equal(60, remaining_time(0), "3. remaining time at the start")
  call assert_equal(30, remaining_time(30), "3. remaining time after 30 minutes")
  call assert_equal(10, remaining_time(50), "3. remaining time after 50 minutes")
  call assert_equal(0, remaining_time(60), "3. remaining time after 60 minutes")

  ! Task 4: Calculate the total working time in minutes
  call assert_equal(32, total_working_time(1, 30), "4. total time: one layer, 30 minutes in oven")
  call assert_equal(26, total_working_time(3, 20), "4. total time: three layers, 20 minutes in oven")
  call assert_equal(8, total_working_time(4, 0), "4. total time: four layers, not yet in oven")

  call test_report()

end program lasagna_test_main
