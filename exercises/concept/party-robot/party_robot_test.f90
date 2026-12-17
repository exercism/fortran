program party_robot_test_main
  use TesterMain
  use party_robot
  implicit none

  character(len=:), allocatable :: test_expected
  character(len=:), allocatable :: test_actual

  ! Task 1: Welcome a new guest to the party
  call set_task(1)
  call assert_equal("Welcome to my party, Christiane!", welcome("Christiane"), &
                    'welcome("Christiane")')
  call assert_equal("Welcome to my party, Chihiro!", welcome("Chihiro"), &
                    'welcome("Chihiro")')
  call assert_equal("Welcome to my party, Xuan Jing!", welcome("Xuan Jing"), &
                    'welcome("Xuan Jing")')
  call assert_equal(25, len(welcome("Ada")), 'len(welcome("Ada"))')

  ! Task 2: Welcome a new guest whose birthday is today
  call set_task(2)
  call assert_equal("Happy birthday Frank! You are now 58 years old!", &
                    happy_birthday("Frank", 58), 'happy_birthday("Frank", 58)')
  call assert_equal("Happy birthday Chihiro! You are now 61 years old!", &
                    happy_birthday("Chihiro", 61), 'happy_birthday("Chihiro", 61)')
  call assert_equal("Happy birthday Xuan Jing! You are now 17 years old!", &
                    happy_birthday("Xuan Jing", 17), 'happy_birthday("Xuan Jing", 17)')
  call assert_equal("Happy birthday Ada! You are now 100 years old!", &
                    happy_birthday("Ada", 100), 'happy_birthday("Ada", 100)')
  call assert_equal("Happy birthday Bo! You are now 5 years old!", &
                    happy_birthday("Bo", 5), 'happy_birthday("Bo", 5)')
  call assert_equal(45, len(happy_birthday("Ada", 36)), &
                    'len(happy_birthday("Ada", 36))')

  ! Task 3: Give directions
  call set_task(3)
  ! These messages are too long for a failure message, which is cut to 80 characters,
  ! so each test compares the part around the first difference.
  test_expected = "Welcome to my party, Christiane! You have been assigned to " // &
                  "table 027. Your table is on the left, exactly 23.8 meters " // &
                  "from here. You will be sitting next to Frank."
  test_actual = assign_table("Christiane", 27, "Frank", "on the left", 23.7834298d0)
  call assert_equal(test_excerpt(test_expected, test_actual), test_excerpt(test_actual, test_expected), &
                    'assign_table("Christiane", 27, "Frank", "on the left", 23.7834298d0)')
  test_expected = "Welcome to my party, Chihiro! You have been assigned to " // &
                  "table 022. Your table is straight ahead, exactly 9.2 meters " // &
                  "from here. You will be sitting next to Akachi Chikondi."
  test_actual = assign_table("Chihiro", 22, "Akachi Chikondi", "straight ahead", 9.2394381d0)
  call assert_equal(test_excerpt(test_expected, test_actual), test_excerpt(test_actual, test_expected), &
                    'assign_table("Chihiro", 22, "Akachi Chikondi", "straight ahead", 9.2394381d0)')
  test_expected = "Welcome to my party, Xuan Jing! You have been assigned to " // &
                  "table 004. Your table is by the window, exactly 23.5 meters " // &
                  "from here. You will be sitting next to Renee."
  test_actual = assign_table("Xuan Jing", 4, "Renee", "by the window", 23.470103d0)
  call assert_equal(test_excerpt(test_expected, test_actual), test_excerpt(test_actual, test_expected), &
                    'assign_table("Xuan Jing", 4, "Renee", "by the window", 23.470103d0)')
  test_expected = "Welcome to my party, Paula! You have been assigned to table " // &
                  "101. Your table is on the right, exactly 100.0 meters from " // &
                  "here. You will be sitting next to Chioma."
  test_actual = assign_table("Paula", 101, "Chioma", "on the right", 100.0d0)
  call assert_equal(test_excerpt(test_expected, test_actual), test_excerpt(test_actual, test_expected), &
                    'assign_table("Paula", 101, "Chioma", "on the right", 100.0d0)')
  test_expected = "Welcome to my party, Kofi! You have been assigned to table " // &
                  "007. Your table is behind the stage, exactly 1234.6 meters " // &
                  "from here. You will be sitting next to Lena."
  test_actual = assign_table("Kofi", 7, "Lena", "behind the stage", 1234.56d0)
  call assert_equal(test_excerpt(test_expected, test_actual), test_excerpt(test_actual, test_expected), &
                    'assign_table("Kofi", 7, "Lena", "behind the stage", 1234.56d0)')
  call assert_equal(.true., index(assign_table("Ada", 3, "Bo", "here", 9.96d0), "table 003.") > 0, &
                    'table 3 is written as 003')
  call assert_equal(.true., index(assign_table("Ada", 3, "Bo", "here", 9.96d0), "exactly 10.0 meters") > 0, &
                    '9.96 meters is rounded to 10.0')
  call assert_equal(144, len(assign_table("Ada", 3, "Bo", "here", 2.0d0)), &
                    'len(assign_table("Ada", 3, "Bo", "here", 2.0d0))')

  ! Task 4: Read the table number from an invitation
  call set_task(4)
  call assert_equal(27, table_number("27"), 'table_number("27")')
  call assert_equal(27, table_number("027"), 'table_number("027")')
  call assert_equal(4, table_number("4"), 'table_number("4")')
  call assert_equal(5, table_number("  5  "), 'table_number("  5  ")')
  call assert_equal(101, table_number("101"), 'table_number("101")')
  call assert_equal(12, table_number("12 "), 'table_number("12 ")')

  call test_report()

contains

  ! The part of text around the first place where it differs from other,
  ! or the start of text if they are the same.
  function test_excerpt(text, other) result(excerpt)
    character(len=*), intent(in) :: text
    character(len=*), intent(in) :: other
    character(len=:), allocatable :: excerpt
    integer, parameter :: before = 10
    integer, parameter :: width = 22
    integer :: first

    first = 1
    if (text /= other) then
      do while (first <= min(len(text), len(other)))
        if (text(first:first) /= other(first:first)) exit
        first = first + 1
      end do
    end if
    first = max(1, first - before)
    excerpt = text(first:min(len(text), first + width - 1))
    if (first > 1) excerpt = "..." // excerpt
  end function test_excerpt

end program party_robot_test_main
