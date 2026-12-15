program captains_log_test_main
  use TesterMain
  use captains_log
  implicit none

  ! The results are random, so these tests check their properties over many samples.
  ! Each limit is so far from the expected value that a correct solution
  ! fails by chance far less often than once in a billion runs.

  integer, parameter :: test_samples = 100000
  integer, parameter :: test_many_samples = 1000000
  integer, parameter :: test_end_samples = 10000000
  character(len=10), parameter :: test_classes = "DHJKLMNRTY"
  character(len=8), parameter :: test_fleet(10) = [ &
    "NCC-1701", "NCC-1864", "NCC-2010", "NCC-2544", "NCC-3045", &
    "NCC-4598", "NCC-5011", "NCC-6573", "NCC-7039", "NCC-8492"]

  character(len=1) :: test_planet
  character(len=8) :: test_registry
  character(len=8) :: test_picked(4)
  character(len=8) :: test_all_picked(10)
  double precision :: test_date
  double precision :: test_dates(test_samples)
  integer :: test_counts(10)
  integer :: test_thirds(3)
  integer :: test_number
  integer :: test_fractional
  integer :: test_last_first
  integer :: test_i, test_j, test_k
  logical :: test_ok, test_low_seen, test_high_seen

  ! Task 1: Generate a random planet
  call set_task(1)
  test_ok = .true.
  test_counts = 0
  do test_i = 1, test_samples
    test_planet = random_planet()
    test_j = index(test_classes, test_planet)
    if (test_planet == " " .or. test_j == 0) then
      test_ok = .false.
    else
      test_counts(test_j) = test_counts(test_j) + 1
    end if
  end do
  call assert_equal(.true., test_ok, "every planet is one of the classes DHJKLMNRTY")
  test_ok = .true.
  do test_j = 1, 10
    if (test_counts(test_j) == 0) test_ok = .false.
  end do
  call assert_equal(.true., test_ok, "every class of planet comes up")
  test_ok = .true.
  do test_j = 1, 10
    if (test_counts(test_j) < 9000 .or. test_counts(test_j) > 11000) test_ok = .false.
  end do
  call assert_equal(.true., test_ok, "each class comes up about a tenth of the time")

  ! Task 2: Generate a random starship registry number
  call set_task(2)
  test_ok = .true.
  test_low_seen = .false.
  test_high_seen = .false.
  do test_i = 1, test_many_samples
    test_registry = random_ship_registry_number()
    if (test_registry(1:4) /= "NCC-" .or. len_trim(test_registry) /= 8) then
      test_ok = .false.
      exit
    end if
    do test_k = 5, 8
      if (test_registry(test_k:test_k) < "0" .or. test_registry(test_k:test_k) > "9") test_ok = .false.
    end do
    if (.not. test_ok) exit
    read(test_registry(5:8), '(i4)') test_number
    if (test_number < 1000) test_ok = .false.
    if (test_number == 1000) test_low_seen = .true.
    if (test_number == 9999) test_high_seen = .true.
  end do
  call assert_equal(.true., test_ok, 'every number is "NCC-" and a number from 1000 to 9999')
  call assert_equal(.true., test_low_seen, "NCC-1000 comes up")
  call assert_equal(.true., test_high_seen, "NCC-9999 comes up")

  ! Task 3: Generate a random stardate
  call set_task(3)
  test_ok = .true.
  test_thirds = 0
  test_fractional = 0
  do test_i = 1, test_samples
    test_date = random_stardate()
    if (test_date < 41000.0d0 .or. test_date >= 42000.0d0) then
      test_ok = .false.
    else
      test_j = 1 + floor(3 * (test_date - 41000.0d0) / 1000.0d0)
      test_thirds(test_j) = test_thirds(test_j) + 1
    end if
    if (test_date - floor(test_date) > 0.0d0) test_fractional = test_fractional + 1
  end do
  call assert_equal(.true., test_ok, "every stardate is from 41000.0 up to 42000.0")
  call assert_equal(.true., minval(test_thirds) > 30000 .and. maxval(test_thirds) < 36667, &
    "each third of the range gets about a third of the stardates")
  call assert_equal(.true., test_fractional > 90000, "stardates are not whole numbers")

  ! Task 4: Generate a rounded stardate
  call set_task(4)
  test_ok = .true.
  test_low_seen = .false.
  test_high_seen = .false.
  test_thirds = 0
  test_fractional = 0
  do test_i = 1, test_many_samples
    test_date = random_stardate_v2()
    if (test_date < 41000.0d0 .or. test_date > 42000.0d0) then
      test_ok = .false.
      exit
    end if
    if (abs(10 * test_date - nint(10 * test_date)) > 1.0d-6) then
      test_ok = .false.
      exit
    end if
    if (nint(10 * test_date) == 410000) test_low_seen = .true.
    if (nint(10 * test_date) == 420000) test_high_seen = .true.
    if (mod(nint(10 * test_date), 10) /= 0) test_fractional = test_fractional + 1
    test_j = min(3, 1 + floor(3 * (test_date - 41000.0d0) / 1000.0d0))
    test_thirds(test_j) = test_thirds(test_j) + 1
  end do
  call assert_equal(.true., test_ok, "every stardate is from 41000.0 to 42000.0, with one decimal place")
  call assert_equal(.true., test_low_seen, "41000.0 comes up")
  call assert_equal(.true., test_high_seen, "42000.0 comes up")
  call assert_equal(.true., minval(test_thirds) > 300000 .and. maxval(test_thirds) < 366667, &
    "each third of the range gets about a third of the stardates")
  call assert_equal(.true., test_fractional > 800000, "most stardates are not whole numbers")
  ! The two ends should come up 2000 times in all, but rounding a random stardate gives only 1000
  test_number = 0
  do test_i = 1, test_end_samples
    test_j = nint(10 * random_stardate_v2())
    if (test_j == 410000 .or. test_j == 420000) test_number = test_number + 1
  end do
  call assert_equal(.true., test_number > 1500, "41000.0 and 42000.0 come up as often as the other stardates")

  ! Task 5: Generate several stardates
  call set_task(5)
  call assert_equal(5, size(random_stardates(5)), "random_stardates(5) has 5 stardates")
  call assert_equal(0, size(random_stardates(0)), "random_stardates(0) has no stardates")
  test_dates = random_stardates(test_samples)
  test_ok = .true.
  test_thirds = 0
  test_fractional = 0
  do test_i = 1, test_samples
    if (test_dates(test_i) < 41000.0d0 .or. test_dates(test_i) >= 42000.0d0) then
      test_ok = .false.
    else
      test_j = 1 + floor(3 * (test_dates(test_i) - 41000.0d0) / 1000.0d0)
      test_thirds(test_j) = test_thirds(test_j) + 1
    end if
    if (test_dates(test_i) - floor(test_dates(test_i)) > 0.0d0) test_fractional = test_fractional + 1
  end do
  call assert_equal(.true., test_ok, "every stardate is from 41000.0 up to 42000.0")
  call assert_equal(.true., minval(test_thirds) > 30000 .and. maxval(test_thirds) < 36667, &
    "each third of the range gets about a third of the stardates")
  call assert_equal(.true., test_fractional > 90000, "stardates are not whole numbers")

  ! Task 6: Pick some random starships from a list
  call set_task(6)
  call assert_equal(4, size(pick_starships(test_fleet, 4)), "picking 4 starships gives 4")
  call assert_equal(0, size(pick_starships(test_fleet, 0)), "picking no starships gives none")
  test_all_picked = pick_starships(test_fleet, 10)
  test_ok = .true.
  do test_j = 1, 10
    test_number = 0
    do test_k = 1, 10
      if (test_all_picked(test_k) == test_fleet(test_j)) test_number = test_number + 1
    end do
    if (test_number /= 1) test_ok = .false.
  end do
  call assert_equal(.true., test_ok, "picking all 10 starships gives each one once")
  test_ok = .true.
  test_counts = 0
  test_last_first = 0
  do test_i = 1, test_samples
    test_picked = pick_starships(test_fleet, 4)
    do test_k = 1, 4
      test_number = 0
      do test_j = 1, 10
        if (test_picked(test_k) == test_fleet(test_j)) then
          test_number = test_j
          test_counts(test_j) = test_counts(test_j) + 1
        end if
      end do
      if (test_number == 0) test_ok = .false.
      do test_j = 1, test_k - 1
        if (test_picked(test_j) == test_picked(test_k)) test_ok = .false.
      end do
    end do
    if (test_picked(1) == test_fleet(10)) test_last_first = test_last_first + 1
  end do
  call assert_equal(.true., test_ok, "4 starships picked are all different, and all from the list")
  call assert_equal(.true., minval(test_counts) > 35000 .and. maxval(test_counts) < 45000, &
    "each starship is picked about 4 times in 10")
  call assert_equal(.true., test_last_first > 8000 .and. test_last_first < 12000, &
    "the last starship in the list comes first about 1 time in 10")

  call test_report()

end program captains_log_test_main
