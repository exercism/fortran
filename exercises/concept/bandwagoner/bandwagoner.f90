module bandwagoner
  implicit none

  ! Task 1: add the components of a coach
  type :: coach
  end type coach

  ! Task 2: add the components of a team's stats
  type :: stats
  end type stats

  ! Task 3: add the components of a team
  type :: team
  end type team

contains

  ! Task 1
  function create_coach(name, former_player) result(new_coach)
    character(len=*), intent(in) :: name
    logical, intent(in) :: former_player
    type(coach) :: new_coach

    new_coach = coach() ! Replace this line with your implementation
  end function create_coach

  function describe_coach(head_coach) result(description)
    type(coach), intent(in) :: head_coach
    character(len=:), allocatable :: description

    description = "#" ! Replace this line with your implementation
  end function describe_coach

  ! Task 2
  function create_stats(wins, losses) result(new_stats)
    integer, intent(in) :: wins
    integer, intent(in) :: losses
    type(stats) :: new_stats

    new_stats = stats() ! Replace this line with your implementation
  end function create_stats

  double precision function win_percentage(season)
    type(stats), intent(in) :: season

    win_percentage = -1d0 ! Replace this line with your implementation
  end function win_percentage

  ! Task 3
  function create_team(name, head_coach, season) result(new_team)
    character(len=*), intent(in) :: name
    type(coach), intent(in) :: head_coach
    type(stats), intent(in) :: season
    type(team) :: new_team

    new_team = team() ! Replace this line with your implementation
  end function create_team

  function describe_team(club) result(description)
    type(team), intent(in) :: club
    character(len=:), allocatable :: description

    description = "#" ! Replace this line with your implementation
  end function describe_team

  ! Task 4
  subroutine replace_coach(club, new_coach)
    type(team), intent(inout) :: club
    type(coach), intent(in) :: new_coach

    ! Replace this comment with your implementation
  end subroutine replace_coach

  ! Task 5
  logical function is_same_team(first, second)
    type(team), intent(in) :: first
    type(team), intent(in) :: second

    is_same_team = .false. ! Replace this line with your implementation
  end function is_same_team

  ! Task 6
  logical function root_for_team(club)
    type(team), intent(in) :: club

    root_for_team = .false. ! Replace this line with your implementation
  end function root_for_team

end module bandwagoner
