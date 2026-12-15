program pipers_pie_test_main
  use TesterMain
  use pipers_pie
  implicit none

  ! Task 1: Factorial
  call set_task(1)
  call assert_equal(1, factorial(0), "factorial of 0")
  call assert_equal(1, factorial(1), "factorial of 1")
  call assert_equal(2, factorial(2), "factorial of 2")
  call assert_equal(24, factorial(4), "factorial of 4")
  call assert_equal(5040, factorial(7), "factorial of 7")
  call assert_equal(479001600, factorial(12), "factorial of 12, the largest a default integer holds")

  ! Task 2: Double factorial
  call set_task(2)
  call assert_equal(1, double_factorial(0), "double factorial of 0")
  call assert_equal(1, double_factorial(1), "double factorial of 1")
  call assert_equal(2, double_factorial(2), "double factorial of 2")
  call assert_equal(15, double_factorial(5), "double factorial of 5, an odd number")
  call assert_equal(48, double_factorial(6), "double factorial of 6, an even number")
  call assert_equal(3840, double_factorial(10), "double factorial of 10")
  call assert_equal(654729075, double_factorial(19), "double factorial of 19")

  ! Task 3: Piper's pi
  call set_task(3)
  call assert_equal(2.0d0, pipers_pi(0), "pipers_pi(0): 1 term")
  call assert_equal(2.6666666666666665d0, pipers_pi(1), "pipers_pi(1): 2 terms")
  call assert_equal(2.933333333333333d0, pipers_pi(2), "pipers_pi(2): 3 terms")
  call assert_equal(3.0476190476190474d0, pipers_pi(3), "pipers_pi(3): 4 terms")
  call assert_equal(3.1215007215007216d0, pipers_pi(5), "pipers_pi(5): 6 terms")
  call assert_equal(3.140578169680337d0, pipers_pi(9), "pipers_pi(9): 10 terms")

  call test_report()

end program pipers_pie_test_main
