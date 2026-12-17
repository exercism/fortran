program bandwagoner_test_main
  use TesterMain
  use bandwagoner
  implicit none

  type(team) :: test_team
  character(len=:), allocatable :: test_expected
  character(len=:), allocatable :: test_actual

  ! Task 1: Define the coach
  call set_task(1)
  call assert_equal("Larry Bird (former player)", describe_coach(create_coach("Larry Bird", .true.)), &
                    "describe a coach who was a former player")
  call assert_equal("Erik Spoelstra", describe_coach(create_coach("Erik Spoelstra", .false.)), &
                    "describe a coach who was not a former player")
  call assert_equal(14, len(describe_coach(create_coach("Erik Spoelstra", .false.))), &
                    "the description has no blanks at the end")
  call assert_equal("Steve Kerr (former player)", describe_coach(create_coach("Steve Kerr", .true.)), &
                    "describe another former player")

  ! Task 2: Define the stats
  call set_task(2)
  call assert_equal(70.73170731707317d0, win_percentage(create_stats(58, 24)), "win percentage of 58 wins, 24 losses")
  call assert_equal(89.02439024390245d0, win_percentage(create_stats(73, 9)), "win percentage of 73 wins, 9 losses")
  call assert_equal(47.5609756097561d0, win_percentage(create_stats(39, 43)), "win percentage of 39 wins, 43 losses")
  call assert_equal(50d0, win_percentage(create_stats(41, 41)), "win percentage of 41 wins, 41 losses")
  call assert_equal(0d0, win_percentage(create_stats(0, 82)), "win percentage of no wins")

  ! Task 3: Define the team
  call set_task(3)
  ! Descriptions of teams are too long for a failure message, which is cut to 80 characters,
  ! so each test compares the part around the first difference.
  test_expected = "Indiana Pacers, coached by Larry Bird (former player)"
  test_actual = describe_team(create_team("Indiana Pacers", create_coach("Larry Bird", .true.), create_stats(58, 24)))
  call assert_equal(test_excerpt(test_expected, test_actual), test_excerpt(test_actual, test_expected), &
                    "describe a team whose coach was a former player")
  test_expected = "LA Lakers, coached by Del Harris"
  test_actual = describe_team(create_team("LA Lakers", create_coach("Del Harris", .false.), create_stats(61, 21)))
  call assert_equal(test_excerpt(test_expected, test_actual), test_excerpt(test_actual, test_expected), &
                    "describe a team whose coach was not a former player")
  call assert_equal(32, len(describe_team(create_team("LA Lakers", create_coach("Del Harris", .false.), &
                                                      create_stats(61, 21)))), &
                    "the team's description has no blanks at the end")

  ! Task 4: Replace the coach
  call set_task(4)
  test_team = create_team("New York Knicks", create_coach("Willis Reed", .true.), create_stats(6, 8))
  call replace_coach(test_team, create_coach("Red Holzman", .true.))
  test_expected = "New York Knicks, coached by Red Holzman (former player)"
  test_actual = describe_team(test_team)
  call assert_equal(test_excerpt(test_expected, test_actual), test_excerpt(test_actual, test_expected), &
                    "replace a former player with another")

  test_team = create_team("LA Lakers", create_coach("Del Harris", .false.), create_stats(31, 33))
  call replace_coach(test_team, create_coach("Magic Johnson", .true.))
  test_expected = "LA Lakers, coached by Magic Johnson (former player)"
  test_actual = describe_team(test_team)
  call assert_equal(test_excerpt(test_expected, test_actual), test_excerpt(test_actual, test_expected), &
                    "replace a coach with a former player")

  test_team = create_team("Miami Heat", create_coach("Pat Riley", .true.), create_stats(10, 11))
  call replace_coach(test_team, create_coach("Erik Spoelstra", .false.))
  test_expected = "Miami Heat, coached by Erik Spoelstra"
  test_actual = describe_team(test_team)
  call assert_equal(test_excerpt(test_expected, test_actual), test_excerpt(test_actual, test_expected), &
                    "replace a former player with a coach who was not")

  ! Task 5: Check for the same team
  call set_task(5)
  test_team = create_team("Boston Celtics", create_coach("Red Auerbach", .false.), create_stats(58, 22))
  call assert_equal(.true., is_same_team(test_team, test_team), "a team is the same as itself")
  call assert_equal(.true., &
                    is_same_team(test_team, &
                                 create_team("Boston Celtics", create_coach("Red Auerbach", .false.), create_stats(58, 22))), &
                    "two entries with the same values are the same team")
  call assert_equal(.false., &
                    is_same_team(test_team, &
                                 create_team("Boston Bruins", create_coach("Red Auerbach", .false.), create_stats(58, 22))), &
                    "a different name is a different team")
  call assert_equal(.false., &
                    is_same_team(test_team, &
                                 create_team("Boston Celtics", create_coach("Brad Stevens", .false.), create_stats(58, 22))), &
                    "a different coach's name is a different team")
  call assert_equal(.false., &
                    is_same_team(test_team, &
                                 create_team("Boston Celtics", create_coach("Red Auerbach", .true.), create_stats(58, 22))), &
                    "a different coach's former player status is a different team")
  call assert_equal(.false., &
                    is_same_team(test_team, &
                                 create_team("Boston Celtics", create_coach("Red Auerbach", .false.), create_stats(59, 22))), &
                    "different wins are a different team")
  call assert_equal(.false., &
                    is_same_team(test_team, &
                                 create_team("Boston Celtics", create_coach("Red Auerbach", .false.), create_stats(58, 21))), &
                    "different losses are a different team")
  call replace_coach(test_team, create_coach("Brad Stevens", .false.))
  call assert_equal(.true., &
                    is_same_team(test_team, &
                                 create_team("Boston Celtics", create_coach("Brad Stevens", .false.), create_stats(58, 22))), &
                    "replace_coach does not change the name or the stats")

  ! Task 6: Check if you should root for a team
  call set_task(6)
  call assert_equal(.true., &
                    root_for_team(create_team("San Antonio Spurs", create_coach("Gregg Popovich", .false.), &
                                              create_stats(56, 26))), &
                    "root for a team coached by Gregg Popovich")
  call assert_equal(.true., &
                    root_for_team(create_team("Indiana Pacers", create_coach("Larry Bird", .true.), create_stats(58, 24))), &
                    "root for a team whose coach was a former player")
  call assert_equal(.true., &
                    root_for_team(create_team("Chicago Bulls", create_coach("Tom Thibodeau", .false.), create_stats(50, 16))), &
                    "root for the Chicago Bulls")
  call assert_equal(.true., &
                    root_for_team(create_team("LA Lakers", create_coach("Del Harris", .false.), create_stats(61, 21))), &
                    "root for a team with more than 60 wins")
  call assert_equal(.true., &
                    root_for_team(create_team("Atlanta Hawks", create_coach("Mike Budenholzer", .false.), &
                                              create_stats(60, 22))), &
                    "root for a team with exactly 60 wins")
  call assert_equal(.true., &
                    root_for_team(create_team("Miami Heat", create_coach("Erik Spoelstra", .false.), create_stats(39, 43))), &
                    "root for a team with more losses than wins")
  call assert_equal(.false., &
                    root_for_team(create_team("Miami Heat", create_coach("Erik Spoelstra", .false.), create_stats(54, 28))), &
                    "do not root for a team that meets none of the rules")
  call assert_equal(.false., &
                    root_for_team(create_team("Miami Heat", create_coach("Erik Spoelstra", .false.), create_stats(41, 41))), &
                    "do not root for a team with as many losses as wins")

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

end program bandwagoner_test_main
