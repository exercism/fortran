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

    allocate(counter)
    counter = initial_votes
  end function new_vote_counter

  ! Task 2
  integer function vote_count(counter)
    integer, pointer, intent(in) :: counter

    if (associated(counter)) then
      vote_count = counter
    else
      vote_count = 0
    end if
  end function vote_count

  ! Task 3
  subroutine increment_vote_count(counter, increment)
    integer, pointer, intent(in) :: counter
    integer, intent(in) :: increment

    counter = counter + increment
  end subroutine increment_vote_count

  ! Task 4
  function new_election_result(name, votes) result(election)
    character(len=*), intent(in) :: name
    integer, intent(in) :: votes
    type(election_result), pointer :: election

    allocate(election)
    election%name = name
    election%votes = votes
  end function new_election_result

  ! Task 5
  function display_result(election) result(message)
    type(election_result), pointer, intent(in) :: election
    character(len=:), allocatable :: message
    character(len=100) :: buffer

    write(buffer, '(a, a, i0, a)') election%name, " (", election%votes, ")"
    message = trim(buffer)
  end function display_result

  ! Task 6
  subroutine swap_counters(first, second)
    integer, pointer, intent(inout) :: first
    integer, pointer, intent(inout) :: second
    integer, pointer :: temp

    temp => first
    first => second
    second => temp
  end subroutine swap_counters

end module election_day
