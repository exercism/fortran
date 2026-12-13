program lasagna_master_test_main
  use TesterMain
  use lasagna_master
  implicit none

  integer :: test_noodles
  double precision :: test_sauce
  character(len=13) :: test_list(5)
  character(len=13) :: test_short_list(1)
  double precision :: test_scaled(3)
  double precision :: test_one_scaled(1)

  ! Task 1: Estimate the preparation time
  call set_task(1)
  call assert_equal(18, preparation_time([character(len=10) :: "sauce", "noodles", "sauce", &
                                          "meat", "mozzarella", "noodles"], 3), &
                    "six layers, 3 minutes each")
  call assert_equal(12, preparation_time([character(len=10) :: "sauce", "noodles", "sauce", &
                                          "meat", "mozzarella", "noodles"], 2), &
                    "six layers, 2 minutes each")
  call assert_equal(4, preparation_time([character(len=10) :: "noodles"], 4), &
                    "one layer, 4 minutes")
  call assert_equal(0, preparation_time([character(len=10) ::], 3), "no layers")

  ! Task 2: Compute the amounts of noodles and sauce needed
  call set_task(2)
  call quantities([character(len=10) :: "sauce", "noodles", "sauce", "meat", "mozzarella", "noodles"], &
                  test_noodles, test_sauce)
  call assert_equal(100, test_noodles, "noodles for two noodle layers")
  call assert_equal(0.4d0, test_sauce, "sauce for two sauce layers")

  call quantities([character(len=10) :: "noodles", "meat", "noodles", "noodles", "mozzarella"], &
                  test_noodles, test_sauce)
  call assert_equal(150, test_noodles, "noodles for three noodle layers")
  call assert_equal(0d0, test_sauce, "no sauce without sauce layers")

  call quantities([character(len=10) :: "sauce", "meat", "sauce", "sauce"], test_noodles, test_sauce)
  call assert_equal(0, test_noodles, "no noodles without noodle layers")
  call assert_equal(0.6d0, test_sauce, "sauce for three sauce layers")

  call quantities([character(len=10) ::], test_noodles, test_sauce)
  call assert_equal(0, test_noodles, "no noodles without any layers")
  call assert_equal(0d0, test_sauce, "no sauce without any layers")

  ! Task 3: Add the secret ingredient
  call set_task(3)
  test_list = [character(len=13) :: "noodles", "meat", "sauce", "mozzarella", "?"]
  call add_secret_ingredient([character(len=13) :: "noodles", "sauce", "mozzarella", "kampot pepper"], &
                             test_list)
  call assert_equal([character(len=13) :: "noodles", "meat", "sauce", "mozzarella", "kampot pepper"], &
                    test_list, "the friend's last ingredient replaces the ?")

  test_list = [character(len=13) :: "noodles", "meat", "sauce", "mozzarella", "?"]
  call add_secret_ingredient([character(len=8) :: "nutmeg"], test_list)
  call assert_equal([character(len=13) :: "noodles", "meat", "sauce", "mozzarella", "nutmeg"], &
                    test_list, "a friend's list of one ingredient")

  test_short_list = ["?"]
  call add_secret_ingredient([character(len=13) :: "sauce", "basil"], test_short_list)
  call assert_equal([character(len=13) :: "basil"], test_short_list, "a list of only ?")

  ! Task 4: Scale the recipe
  call set_task(4)
  call scale_recipe([1.2d0, 3.6d0, 10.5d0], 4, test_scaled)
  call assert_equal(.true., test_close([2.4d0, 7.2d0, 21.0d0], test_scaled), &
                    "scale_recipe([1.2d0, 3.6d0, 10.5d0], 4, scaled)")

  call scale_recipe([1.2d0, 3.6d0, 10.5d0], 2, test_scaled)
  call assert_equal(.true., test_close([1.2d0, 3.6d0, 10.5d0], test_scaled), &
                    "scale_recipe([1.2d0, 3.6d0, 10.5d0], 2, scaled)")

  call scale_recipe([1.2d0, 3.6d0, 10.5d0], 1, test_scaled)
  call assert_equal(.true., test_close([0.6d0, 1.8d0, 5.25d0], test_scaled), &
                    "scale_recipe([1.2d0, 3.6d0, 10.5d0], 1, scaled)")

  call scale_recipe([0.5d0, 2.0d0, 0.3d0], 3, test_scaled)
  call assert_equal(.true., test_close([0.75d0, 3.0d0, 0.45d0], test_scaled), &
                    "scale_recipe([0.5d0, 2.0d0, 0.3d0], 3, scaled)")
  call assert_equal(0.75d0, test_scaled(1), "the first amount for 3 portions")

  call scale_recipe([400.0d0], 5, test_one_scaled)
  call assert_equal(.true., test_close([1000.0d0], test_one_scaled), &
                    "scale_recipe([400.0d0], 5, scaled)")

  call test_report()

contains

  ! .true. if the arrays have the same size and every element is within 1d-9.
  logical function test_close(expected, actual)
    double precision, intent(in) :: expected(:), actual(:)

    test_close = size(expected) == size(actual)
    if (test_close) test_close = all(abs(expected - actual) < 1d-9)
  end function test_close

end program lasagna_master_test_main
