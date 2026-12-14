module election_day
  implicit none

  type :: election_result
    character(len=:), allocatable :: name
    integer :: votes
  end type election_result

contains

  ! Task 1
  function new_vote_counter(initial_votes) result(counter)
    integer, intent(in) :: initial_votes
    integer, pointer :: counter

    counter => null() ! Replace this line with your implementation
  end function new_vote_counter

  ! Task 2
  integer function vote_count(counter)
    integer, pointer, intent(in) :: counter

    vote_count = -1 ! Replace this line with your implementation
  end function vote_count

  ! Task 3
  subroutine increment_vote_count(counter, increment)
    integer, pointer, intent(in) :: counter
    integer, intent(in) :: increment

    ! Replace this comment with your implementation
  end subroutine increment_vote_count

  ! Task 4
  function new_election_result(name, votes) result(election)
    character(len=*), intent(in) :: name
    integer, intent(in) :: votes
    type(election_result), pointer :: election

    election => null() ! Replace this line with your implementation
  end function new_election_result

  ! Task 5
  function display_result(election) result(message)
    type(election_result), pointer, intent(in) :: election
    character(len=:), allocatable :: message

    message = "" ! Replace this line with your implementation
  end function display_result

  ! Task 6
  subroutine swap_counters(first, second)
    integer, pointer, intent(inout) :: first
    integer, pointer, intent(inout) :: second

    ! Replace this comment with your implementation
  end subroutine swap_counters

end module election_day
