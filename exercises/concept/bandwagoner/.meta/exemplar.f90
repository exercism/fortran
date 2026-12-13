module bandwagoner
  implicit none

  ! Task 1: add the components of a coach
  type :: coach
    character(len=:), allocatable :: name
    logical :: former_player
  end type coach

  ! Task 2: add the components of a team's stats
  type :: stats
    integer :: wins
    integer :: losses
  end type stats

  ! Task 3: add the components of a team
  type :: team
    character(len=:), allocatable :: name
    type(coach) :: head_coach
    type(stats) :: season
  end type team

contains

  ! Task 1
  function create_coach(name, former_player) result(new_coach)
    character(len=*), intent(in) :: name
    logical, intent(in) :: former_player
    type(coach) :: new_coach

    new_coach = coach(name, former_player)
  end function create_coach

  function describe_coach(head_coach) result(description)
    type(coach), intent(in) :: head_coach
    character(len=:), allocatable :: description

    if (head_coach%former_player) then
      description = head_coach%name // " (former player)"
    else
      description = head_coach%name
    end if
  end function describe_coach

  ! Task 2
  function create_stats(wins, losses) result(new_stats)
    integer, intent(in) :: wins
    integer, intent(in) :: losses
    type(stats) :: new_stats

    new_stats = stats(wins, losses)
  end function create_stats

  double precision function win_percentage(season)
    type(stats), intent(in) :: season

    win_percentage = 100d0 * season%wins / (season%wins + season%losses)
  end function win_percentage

  ! Task 3
  function create_team(name, head_coach, season) result(new_team)
    character(len=*), intent(in) :: name
    type(coach), intent(in) :: head_coach
    type(stats), intent(in) :: season
    type(team) :: new_team

    new_team = team(name, head_coach, season)
  end function create_team

  function describe_team(club) result(description)
    type(team), intent(in) :: club
    character(len=:), allocatable :: description

    description = club%name // ", coached by " // describe_coach(club%head_coach)
  end function describe_team

  ! Task 4
  subroutine replace_coach(club, new_coach)
    type(team), intent(inout) :: club
    type(coach), intent(in) :: new_coach

    club%head_coach = new_coach
  end subroutine replace_coach

  ! Task 5
  logical function is_same_team(first, second)
    type(team), intent(in) :: first
    type(team), intent(in) :: second

    is_same_team = first%name == second%name &
                   .and. first%head_coach%name == second%head_coach%name &
                   .and. (first%head_coach%former_player .eqv. second%head_coach%former_player) &
                   .and. first%season%wins == second%season%wins &
                   .and. first%season%losses == second%season%losses
  end function is_same_team

  ! Task 6
  logical function root_for_team(club)
    type(team), intent(in) :: club

    root_for_team = club%head_coach%name == "Gregg Popovich" &
                    .or. club%head_coach%former_player &
                    .or. club%name == "Chicago Bulls" &
                    .or. club%season%wins >= 60 &
                    .or. club%season%losses > club%season%wins
  end function root_for_team

end module bandwagoner
