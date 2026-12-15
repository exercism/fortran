program ellens_alien_game_test_main
  use TesterMain
  use ellens_alien_game
  implicit none

  type(alien) :: test_alien
  type(alien) :: test_other
  type(alien) :: test_third
  type(alien) :: test_fleet(3)
  type(alien) :: test_small_fleet(1)

  ! Task 1: Create an alien
  call set_task(1)
  test_alien = new_alien(2, -1)
  call assert_equal([2, -1], test_alien%get_coordinates(), "a new alien has the coordinates it was given")
  test_alien = new_alien(0, 0)
  call assert_equal([0, 0], test_alien%get_coordinates(), "a new alien can start at the origin")
  test_alien = new_alien(22, 0)
  call assert_equal(3, test_alien%get_health(), "a new alien starts with a health of 3")
  test_other = new_alien(0, 22)
  call assert_equal([22, 0], test_alien%get_coordinates(), "a second alien does not move the first")
  call assert_equal([0, 22], test_other%get_coordinates(), "a second alien has its own coordinates")

  ! Task 2: Hit an alien
  call set_task(2)
  test_alien = new_alien(6, 7)
  call test_alien%hit()
  call assert_equal(2, test_alien%get_health(), "one hit leaves a health of 2")
  call test_alien%hit()
  call assert_equal(1, test_alien%get_health(), "two hits leave a health of 1")
  call test_alien%hit()
  call assert_equal(0, test_alien%get_health(), "three hits leave a health of 0")
  call test_alien%hit()
  call assert_equal(0, test_alien%get_health(), "health does not drop below 0")
  test_alien = new_alien(1, 1)
  test_other = new_alien(2, 2)
  call test_alien%hit()
  call assert_equal(3, test_other%get_health(), "hitting one alien does not hurt another")

  ! Task 3: Check if an alien is alive
  call set_task(3)
  test_alien = new_alien(2, 54)
  call assert_equal(.true., test_alien%is_alive(), "a new alien is alive")
  call test_alien%hit()
  call test_alien%hit()
  call assert_equal(.true., test_alien%is_alive(), "an alien with a health of 1 is alive")
  call test_alien%hit()
  call assert_equal(.false., test_alien%is_alive(), "an alien with a health of 0 is not alive")
  call test_alien%hit()
  call assert_equal(.false., test_alien%is_alive(), "an alien stays dead when hit again")

  ! Task 4: Teleport an alien
  call set_task(4)
  test_alien = new_alien(2, -54)
  call test_alien%teleport(99, 8)
  call assert_equal([99, 8], test_alien%get_coordinates(), "teleport to new coordinates")
  call test_alien%teleport(-3, -12)
  call assert_equal([-3, -12], test_alien%get_coordinates(), "teleport to negative coordinates")
  call test_alien%teleport(-3, -12)
  call assert_equal([-3, -12], test_alien%get_coordinates(), "teleport to the same coordinates")
  test_alien = new_alien(5, 5)
  call test_alien%hit()
  call test_alien%teleport(0, 0)
  call assert_equal(2, test_alien%get_health(), "teleporting does not change health")

  ! Task 5: Detect a collision
  call set_task(5)
  test_alien = new_alien(22, 0)
  test_other = new_alien(0, 22)
  test_third = new_alien(22, 0)
  call assert_equal(.false., test_alien%collision_detection(test_other), "aliens at different coordinates")
  call assert_equal(.true., test_alien%collision_detection(test_third), "aliens at the same coordinates")
  call assert_equal(.true., test_third%collision_detection(test_alien), "collision works both ways")
  call assert_equal(.true., test_alien%collision_detection(test_alien), "an alien collides with itself")
  call assert_equal(.false., test_alien%collision_detection(new_alien(22, 1)), "same x but a different y")
  call assert_equal(.false., test_alien%collision_detection(new_alien(21, 0)), "same y but a different x")
  test_third = new_alien(-4, -9)
  call assert_equal(.true., test_third%collision_detection(new_alien(-4, -9)), "aliens at the same negative coordinates")
  call test_other%teleport(22, 0)
  call assert_equal(.true., test_other%collision_detection(test_alien), "an alien collides after teleporting")

  ! Task 6: Move a fleet
  call set_task(6)
  test_fleet = [new_alien(0, 0), new_alien(4, 7), new_alien(-5, -1)]
  call move_fleet(test_fleet, 2, -3)
  call assert_equal([2, -3], test_fleet(1)%get_coordinates(), "move_fleet by 2 and -3: the first alien")
  call assert_equal([6, 4], test_fleet(2)%get_coordinates(), "move_fleet by 2 and -3: the second alien")
  call assert_equal([-3, -4], test_fleet(3)%get_coordinates(), "move_fleet by 2 and -3: the last alien")
  call move_fleet(test_fleet, 1, 10)
  call assert_equal([7, 14], test_fleet(2)%get_coordinates(), "a second move starts from the new coordinates")
  test_small_fleet = [new_alien(8, 9)]
  call test_small_fleet(1)%hit()
  call move_fleet(test_small_fleet, -1, 0)
  call assert_equal([7, 9], test_small_fleet(1)%get_coordinates(), "a fleet of one alien moves")
  call assert_equal(2, test_small_fleet(1)%get_health(), "moving does not change health")

  call test_report()

end program ellens_alien_game_test_main
