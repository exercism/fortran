module annalyns_infiltration
  implicit none

contains

  ! Task 1
  logical function can_do_fast_attack(knight_awake)
    logical, intent(in) :: knight_awake

    can_do_fast_attack = .not. knight_awake
  end function can_do_fast_attack

  ! Task 2
  logical function can_spy(knight_awake, archer_awake, prisoner_awake)
    logical, intent(in) :: knight_awake
    logical, intent(in) :: archer_awake
    logical, intent(in) :: prisoner_awake

    can_spy = knight_awake .or. archer_awake .or. prisoner_awake
  end function can_spy

  ! Task 3
  logical function can_signal_prisoner(archer_awake, prisoner_awake)
    logical, intent(in) :: archer_awake
    logical, intent(in) :: prisoner_awake

    can_signal_prisoner = prisoner_awake .and. .not. archer_awake
  end function can_signal_prisoner

  ! Task 4
  logical function can_free_prisoner(knight_awake, archer_awake, prisoner_awake, dog_present)
    logical, intent(in) :: knight_awake
    logical, intent(in) :: archer_awake
    logical, intent(in) :: prisoner_awake
    logical, intent(in) :: dog_present

    can_free_prisoner = (dog_present .and. .not. archer_awake) &
                        .or. (prisoner_awake .and. .not. knight_awake .and. .not. archer_awake)
  end function can_free_prisoner

end module annalyns_infiltration
