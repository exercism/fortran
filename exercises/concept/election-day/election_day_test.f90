program election_day_test_main
  use TesterMain
  use election_day
  implicit none

  integer, target :: test_votes
  integer, target :: test_other_votes
  integer, pointer :: test_counter => null()
  integer, pointer :: test_second => null()
  type(election_result), target :: test_election_target
  type(election_result), pointer :: test_election => null()
  type(election_result), pointer :: test_first_election => null()
  logical :: test_swapped

  ! Task 1: Create a vote counter
  call set_task(1)
  test_counter => new_vote_counter(2)
  call assert_equal(.true., associated(test_counter), "a new counter refers to something")
  call assert_equal(2, test_value_of(test_counter), "a new counter starts with the votes given")
  test_counter => new_vote_counter(0)
  call assert_equal(0, test_value_of(test_counter), "a new counter can start with no votes")
  test_second => new_vote_counter(7)
  call assert_equal(.false., associated(test_second, test_counter), "two counters have their own targets")
  call assert_equal(0, test_value_of(test_counter), "a second counter does not change the first")
  call assert_equal(7, test_value_of(test_second), "a second counter has its own votes")

  ! Task 2: Get the number of votes from a counter
  call set_task(2)
  test_votes = 3
  test_counter => test_votes
  call assert_equal(3, vote_count(test_counter), "a counter that refers to 3 votes has 3 votes")
  test_votes = 12
  call assert_equal(12, vote_count(test_counter), "a counter sees a change to its target")
  allocate(test_counter)
  test_counter = 5
  call assert_equal(5, vote_count(test_counter), "an allocated counter with 5 votes has 5 votes")
  deallocate(test_counter)
  call assert_equal(0, vote_count(test_counter), "a counter that refers to nothing has no votes")

  ! Task 3: Increment the votes of a counter
  call set_task(3)
  test_votes = 3
  test_counter => test_votes
  call increment_vote_count(test_counter, 2)
  call assert_equal(5, test_votes, "incrementing 3 votes by 2 changes the target to 5")
  call assert_equal(5, test_value_of(test_counter), "incrementing 3 votes by 2 gives the counter 5")
  call increment_vote_count(test_counter, 1)
  call assert_equal(6, test_votes, "a second increment adds to the first")
  call increment_vote_count(test_counter, 0)
  call assert_equal(6, test_votes, "incrementing by 0 leaves the votes unchanged")
  test_second => test_votes
  call increment_vote_count(test_second, 4)
  call assert_equal(10, test_value_of(test_counter), "two counters of one target share its votes")

  ! Task 4: Create an election result
  call set_task(4)
  test_election => new_election_result("Peter", 3)
  call assert_equal(.true., associated(test_election), "a new election result refers to something")
  call assert_equal("Peter", test_name_of(test_election), "a new election result has the name given")
  call assert_equal(3, test_votes_of(test_election), "a new election result has the votes given")
  test_first_election => test_election
  test_election => new_election_result("Mary", 0)
  call assert_equal("Mary", test_name_of(test_election), "a second election result has its own name")
  call assert_equal(0, test_votes_of(test_election), "an election result can have no votes")
  call assert_equal("Peter", test_name_of(test_first_election), "a second election result does not change the first")

  ! Task 5: Announce the results
  call set_task(5)
  test_election_target = election_result("Peter", 51)
  test_election => test_election_target
  call assert_equal("Peter (51)", display_result(test_election), "Peter with 51 votes")
  test_election_target = election_result("John", 32)
  call assert_equal("John (32)", display_result(test_election), "John with 32 votes")
  test_election_target = election_result("Ann", 0)
  call assert_equal("Ann (0)", display_result(test_election), "a candidate with no votes")
  test_election_target = election_result("Ruth", 1234567)
  call assert_equal("Ruth (1234567)", display_result(test_election), "a candidate with many votes")
  call assert_equal(14, len(display_result(test_election)), "a message has no blanks at the end")

  ! Task 6: Swap the counters
  call set_task(6)
  test_votes = 3
  test_other_votes = 7
  test_counter => test_votes
  test_second => test_other_votes
  call swap_counters(test_counter, test_second)
  call assert_equal(.true., associated(test_counter, test_other_votes), &
    "after a swap, the first counter refers to the second target")
  call assert_equal(.true., associated(test_second, test_votes), &
    "after a swap, the second counter refers to the first target")
  call assert_equal(7, test_value_of(test_counter), "after a swap, the first counter has 7 votes")
  call assert_equal(3, test_votes, "a swap does not change the first target")
  call assert_equal(7, test_other_votes, "a swap does not change the second target")
  ! A solution that swaps the values instead would crash on an empty counter, so then skip that swap: both tests fail
  test_swapped = associated(test_counter, test_other_votes) .and. associated(test_second, test_votes)
  test_counter => null()
  test_second => test_votes
  if (test_swapped) call swap_counters(test_counter, test_second)
  call assert_equal(.true., associated(test_counter, test_votes), &
    "swapping with an empty counter moves the target to the first counter")
  call assert_equal(.false., associated(test_second), &
    "swapping with an empty counter leaves the second counter empty")

  call test_report()

contains

  integer function test_value_of(counter)
    integer, pointer, intent(in) :: counter

    if (associated(counter)) then
      test_value_of = counter
    else
      test_value_of = -1
    end if
  end function test_value_of

  function test_name_of(election) result(name)
    type(election_result), pointer, intent(in) :: election
    character(len=:), allocatable :: name

    name = "(no result)"
    if (associated(election)) then
      if (allocated(election%name)) name = election%name
    end if
  end function test_name_of

  integer function test_votes_of(election)
    type(election_result), pointer, intent(in) :: election

    if (associated(election)) then
      test_votes_of = election%votes
    else
      test_votes_of = -1
    end if
  end function test_votes_of

end program election_day_test_main
