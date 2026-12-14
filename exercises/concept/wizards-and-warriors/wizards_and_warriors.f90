module wizards_and_warriors
  implicit none

  type, abstract :: fighter
    ! Task 1: add a component for the type of character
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
    ! Task 3: add a component for the spell
  contains
    procedure :: prepare_spell
    procedure :: damage_points => wizard_damage_points
    ! Task 3: override vulnerable
  end type wizard

contains

  ! Task 1
  function new_warrior() result(created)
    type(warrior) :: created

    created = warrior() ! Replace this line with your implementation
  end function new_warrior

  function new_wizard() result(created)
    type(wizard) :: created

    created = wizard() ! Replace this line with your implementation
  end function new_wizard

  function describe(self) result(description)
    class(fighter), intent(in) :: self
    character(len=:), allocatable :: description

    description = "#" ! Replace this line with your implementation
  end function describe

  ! Task 2
  logical function vulnerable(self)
    class(fighter), intent(in) :: self

    vulnerable = .true. ! Replace this line with your implementation
  end function vulnerable

  ! Task 3
  subroutine prepare_spell(self)
    class(wizard), intent(inout) :: self

    ! Replace this comment with your implementation
  end subroutine prepare_spell

  ! Task 4
  integer function wizard_damage_points(self, opponent)
    class(wizard), intent(in) :: self
    class(fighter), intent(in) :: opponent

    wizard_damage_points = -1 ! Replace this line with your implementation
  end function wizard_damage_points

  ! Task 5
  integer function warrior_damage_points(self, opponent)
    class(warrior), intent(in) :: self
    class(fighter), intent(in) :: opponent

    warrior_damage_points = -1 ! Replace this line with your implementation
  end function warrior_damage_points

end module wizards_and_warriors
