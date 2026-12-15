program cars_assemble_test_main
  use TesterMain
  use cars_assemble
  implicit none

  ! Task 1: Calculate the success rate
  call set_task(1)
  call assert_equal(0.0d0, success_rate(0), "success_rate(0)")
  call assert_equal(1.0d0, success_rate(1), "success_rate(1)")
  call assert_equal(1.0d0, success_rate(2), "success_rate(2)")
  call assert_equal(1.0d0, success_rate(3), "success_rate(3)")
  call assert_equal(1.0d0, success_rate(4), "success_rate(4)")
  call assert_equal(0.9d0, success_rate(5), "success_rate(5)")
  call assert_equal(0.9d0, success_rate(7), "success_rate(7)")
  call assert_equal(0.9d0, success_rate(8), "success_rate(8)")
  call assert_equal(0.8d0, success_rate(9), "success_rate(9)")
  call assert_equal(0.77d0, success_rate(10), "success_rate(10)")

  ! Task 2: Calculate the production rate per hour
  call set_task(2)
  call assert_equal(0.0d0, production_rate_per_hour(0), &
                    "production_rate_per_hour(0)")
  call assert_equal(221.0d0, production_rate_per_hour(1), &
                    "production_rate_per_hour(1)")
  call assert_equal(884.0d0, production_rate_per_hour(4), &
                    "production_rate_per_hour(4)")
  call assert_equal(1193.4d0, production_rate_per_hour(6), &
                    "production_rate_per_hour(6)")
  call assert_equal(1392.3d0, production_rate_per_hour(7), &
                    "production_rate_per_hour(7)")
  call assert_equal(1591.2d0, production_rate_per_hour(9), &
                    "production_rate_per_hour(9)")
  call assert_equal(1701.7d0, production_rate_per_hour(10), &
                    "production_rate_per_hour(10)")

  ! Task 3: Calculate the number of working cars produced per minute
  call set_task(3)
  call assert_equal(0, working_items_per_minute(0), &
                    "working_items_per_minute(0)")
  call assert_equal(3, working_items_per_minute(1), &
                    "working_items_per_minute(1)")
  call assert_equal(16, working_items_per_minute(5), &
                    "working_items_per_minute(5)")
  call assert_equal(19, working_items_per_minute(6), &
                    "working_items_per_minute(6)")
  call assert_equal(26, working_items_per_minute(8), &
                    "working_items_per_minute(8)")
  call assert_equal(26, working_items_per_minute(9), &
                    "working_items_per_minute(9)")
  call assert_equal(28, working_items_per_minute(10), &
                    "working_items_per_minute(10)")

  call test_report()

end program cars_assemble_test_main
