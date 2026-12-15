module wizards_and_warriors
  implicit none

  type, abstract :: fighter
    character(len=:), allocatable :: character_type
  contains
    procedure :: describe
    procedure :: vulnerable
    procedure(damage_points_interface), deferred :: damage_points
  end type fighter

  abstract interface
    integer function damage_points_interface(self, opponent)
      import :: fighter
      class(fighter), intent(in) :: self
      class(fighter), intent(in) :: opponent
    end function damage_points_interface
  end interface

  type, extends(fighter) :: warrior
  contains
    procedure :: damage_points => warrior_damage_points
  end type warrior

  type, extends(fighter) :: wizard
    logical :: spell_prepared = .false.
  contains
    procedure :: prepare_spell
    procedure :: damage_points => wizard_damage_points
    procedure :: vulnerable => wizard_vulnerable
  end type wizard

contains

  ! Task 1
  function new_warrior() result(created)
    type(warrior) :: created

    created%character_type = "Warrior"
  end function new_warrior

  function new_wizard() result(created)
    type(wizard) :: created

    created%character_type = "Wizard"
  end function new_wizard

  function describe(self) result(description)
    class(fighter), intent(in) :: self
    character(len=:), allocatable :: description

    description = "Character is a " // self%character_type
  end function describe

  ! Task 2
  logical function vulnerable(self)
    class(fighter), intent(in) :: self

    vulnerable = .false.
  end function vulnerable

  ! Task 3
  subroutine prepare_spell(self)
    class(wizard), intent(inout) :: self

    self%spell_prepared = .true.
  end subroutine prepare_spell

  logical function wizard_vulnerable(self)
    class(wizard), intent(in) :: self

    wizard_vulnerable = .not. self%spell_prepared
  end function wizard_vulnerable

  ! Task 4
  integer function wizard_damage_points(self, opponent)
    class(wizard), intent(in) :: self
    class(fighter), intent(in) :: opponent

    if (self%spell_prepared) then
      wizard_damage_points = 12
    else
      wizard_damage_points = 3
    end if
  end function wizard_damage_points

  ! Task 5
  integer function warrior_damage_points(self, opponent)
    class(warrior), intent(in) :: self
    class(fighter), intent(in) :: opponent

    if (opponent%vulnerable()) then
      warrior_damage_points = 10
    else
      warrior_damage_points = 6
    end if
  end function warrior_damage_points

end module wizards_and_warriors
