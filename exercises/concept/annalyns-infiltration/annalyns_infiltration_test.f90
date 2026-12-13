program annalyns_infiltration_test_main
  use TesterMain
  use annalyns_infiltration
  implicit none

  ! Task 1: Check if the fast attack option should be shown
  call set_task(1)
  call assert_equal(.false., can_do_fast_attack(.true.), "fast attack: knight awake")
  call assert_equal(.true., can_do_fast_attack(.false.), "fast attack: knight asleep")

  ! Task 2: Check if the spy option should be shown
  call set_task(2)
  call assert_equal(.false., can_spy(.false., .false., .false.), &
                   "spy: knight asleep, archer asleep, prisoner asleep")
  call assert_equal(.true., can_spy(.false., .false., .true.), &
                   "spy: knight asleep, archer asleep, prisoner awake")
  call assert_equal(.true., can_spy(.false., .true., .false.), &
                   "spy: knight asleep, archer awake, prisoner asleep")
  call assert_equal(.true., can_spy(.false., .true., .true.), &
                   "spy: knight asleep, archer awake, prisoner awake")
  call assert_equal(.true., can_spy(.true., .false., .false.), &
                   "spy: knight awake, archer asleep, prisoner asleep")
  call assert_equal(.true., can_spy(.true., .false., .true.), &
                   "spy: knight awake, archer asleep, prisoner awake")
  call assert_equal(.true., can_spy(.true., .true., .false.), &
                   "spy: knight awake, archer awake, prisoner asleep")
  call assert_equal(.true., can_spy(.true., .true., .true.), &
                   "spy: knight awake, archer awake, prisoner awake")

  ! Task 3: Check if the signal prisoner option should be shown
  call set_task(3)
  call assert_equal(.false., can_signal_prisoner(.false., .false.), &
                   "signal: archer asleep, prisoner asleep")
  call assert_equal(.true., can_signal_prisoner(.false., .true.), &
                   "signal: archer asleep, prisoner awake")
  call assert_equal(.false., can_signal_prisoner(.true., .false.), &
                   "signal: archer awake, prisoner asleep")
  call assert_equal(.false., can_signal_prisoner(.true., .true.), &
                   "signal: archer awake, prisoner awake")

  ! Task 4: Check if the free prisoner option should be shown
  call set_task(4)
  call assert_equal(.false., can_free_prisoner(.false., .false., .false., .false.), &
                   "free: knight asleep, archer asleep, prisoner asleep, no dog")
  call assert_equal(.true., can_free_prisoner(.false., .false., .false., .true.), &
                   "free: knight asleep, archer asleep, prisoner asleep, dog")
  call assert_equal(.true., can_free_prisoner(.false., .false., .true., .false.), &
                   "free: knight asleep, archer asleep, prisoner awake, no dog")
  call assert_equal(.true., can_free_prisoner(.false., .false., .true., .true.), &
                   "free: knight asleep, archer asleep, prisoner awake, dog")
  call assert_equal(.false., can_free_prisoner(.false., .true., .false., .false.), &
                   "free: knight asleep, archer awake, prisoner asleep, no dog")
  call assert_equal(.false., can_free_prisoner(.false., .true., .false., .true.), &
                   "free: knight asleep, archer awake, prisoner asleep, dog")
  call assert_equal(.false., can_free_prisoner(.false., .true., .true., .false.), &
                   "free: knight asleep, archer awake, prisoner awake, no dog")
  call assert_equal(.false., can_free_prisoner(.false., .true., .true., .true.), &
                   "free: knight asleep, archer awake, prisoner awake, dog")
  call assert_equal(.false., can_free_prisoner(.true., .false., .false., .false.), &
                   "free: knight awake, archer asleep, prisoner asleep, no dog")
  call assert_equal(.true., can_free_prisoner(.true., .false., .false., .true.), &
                   "free: knight awake, archer asleep, prisoner asleep, dog")
  call assert_equal(.false., can_free_prisoner(.true., .false., .true., .false.), &
                   "free: knight awake, archer asleep, prisoner awake, no dog")
  call assert_equal(.true., can_free_prisoner(.true., .false., .true., .true.), &
                   "free: knight awake, archer asleep, prisoner awake, dog")
  call assert_equal(.false., can_free_prisoner(.true., .true., .false., .false.), &
                   "free: knight awake, archer awake, prisoner asleep, no dog")
  call assert_equal(.false., can_free_prisoner(.true., .true., .false., .true.), &
                   "free: knight awake, archer awake, prisoner asleep, dog")
  call assert_equal(.false., can_free_prisoner(.true., .true., .true., .false.), &
                   "free: knight awake, archer awake, prisoner awake, no dog")
  call assert_equal(.false., can_free_prisoner(.true., .true., .true., .true.), &
                   "free: knight awake, archer awake, prisoner awake, dog")

  call test_report()

end program annalyns_infiltration_test_main
