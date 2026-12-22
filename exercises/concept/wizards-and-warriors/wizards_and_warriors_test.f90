program wizards_and_warriors_test_main
  use TesterMain
  use wizards_and_warriors
  implicit none

  type(warrior) :: test_warrior
  type(wizard) :: test_wizard
  type(wizard) :: test_other_wizard
  class(fighter), allocatable :: test_fighter

  ! Task 1: Describe a character
  call set_task(1)
  test_warrior = new_warrior()
  test_wizard = new_wizard()
  call assert_equal("Character is a Warrior", test_warrior%describe(), "describe a warrior")
  call assert_equal("Character is a Wizard", test_wizard%describe(), "describe a wizard")
  call assert_equal(21, len(test_wizard%describe()), "the description has no blanks at the end")
  test_fighter = new_wizard()
  call assert_equal("Character is a Wizard", test_fighter%describe(), &
                    "describe a wizard in a class(fighter) variable")

  ! Task 2: Make characters not vulnerable by default
  call set_task(2)
  test_warrior = new_warrior()
  call assert_equal(.false., test_warrior%vulnerable(), "a warrior is never vulnerable")
  test_fighter = new_warrior()
  call assert_equal(.false., test_fighter%vulnerable(), &
                    "a warrior in a class(fighter) variable is not vulnerable")

  ! Task 3: Let wizards prepare a spell
  call set_task(3)
  test_wizard = new_wizard()
  call assert_equal(.true., test_wizard%vulnerable(), "a wizard without a spell is vulnerable")
  call test_wizard%prepare_spell()
  call assert_equal(.false., test_wizard%vulnerable(), "a wizard with a spell is not vulnerable")
  call test_wizard%prepare_spell()
  call assert_equal(.false., test_wizard%vulnerable(), "preparing a spell twice keeps the wizard safe")
  test_other_wizard = new_wizard()
  call assert_equal(.true., test_other_wizard%vulnerable(), "one wizard's spell does not protect another")
  ! Deallocate first: gfortran does not make room for a wizard where there was a warrior
  deallocate(test_fighter)
  test_fighter = test_wizard
  call assert_equal(.false., test_fighter%vulnerable(), &
                    "a wizard with a spell in a class(fighter) variable")
  test_fighter = new_wizard()
  call assert_equal(.true., test_fighter%vulnerable(), &
                    "a wizard without a spell in a class(fighter) variable")

  ! Task 4: Calculate the damage points of a wizard
  call set_task(4)
  test_wizard = new_wizard()
  test_warrior = new_warrior()
  call assert_equal(3, test_wizard%damage_points(test_warrior), "a wizard without a spell attacks a warrior")
  test_other_wizard = new_wizard()
  call assert_equal(3, test_wizard%damage_points(test_other_wizard), "a wizard without a spell attacks a wizard")
  call test_wizard%prepare_spell()
  call assert_equal(12, test_wizard%damage_points(test_warrior), "a wizard with a spell attacks a warrior")
  call assert_equal(12, test_wizard%damage_points(test_other_wizard), "a wizard with a spell attacks a wizard")

  ! Task 5: Calculate the damage points of a warrior
  call set_task(5)
  test_warrior = new_warrior()
  test_wizard = new_wizard()
  call assert_equal(10, test_warrior%damage_points(test_wizard), "a warrior attacks a wizard without a spell")
  call test_wizard%prepare_spell()
  call assert_equal(6, test_warrior%damage_points(test_wizard), "a warrior attacks a wizard with a spell")
  call assert_equal(6, test_warrior%damage_points(new_warrior()), "a warrior attacks another warrior")
  test_fighter = new_warrior()
  call assert_equal(10, test_fighter%damage_points(new_wizard()), &
                    "a warrior in a class(fighter) variable attacks a wizard")

  call test_report()

end program wizards_and_warriors_test_main
