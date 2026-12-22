! These tests are auto-generated with test data from:
! https://github.com/exercism/problem-specifications/blob/main/exercises/change/canonical-data.json
! File last updated on 2026-12-22T18:13:04+00:00

program change_test_main
  use TesterMain
  use change

  implicit none

  ! Test 1: change for 1 cent
  call assert_equal([1], &
    find_fewest_coins([1, 5, 10, 25], 1), &
    "change for 1 cent")

  ! Test 2: single coin change
  call assert_equal([25], &
    find_fewest_coins([1, 5, 10, 25, 100], 25), &
    "single coin change")

  ! Test 3: multiple coin change
  call assert_equal([5, 10], &
    find_fewest_coins([1, 5, 10, 25, 100], 15), &
    "multiple coin change")

  ! Test 4: change with Lilliputian Coins
  call assert_equal([4, 4, 15], &
    find_fewest_coins([1, 4, 15, 20, 50], 23), &
    "change with Lilliputian Coins")

  ! Test 5: change with Lower Elbonia Coins
  call assert_equal([21, 21, 21], &
    find_fewest_coins([1, 5, 10, 21, 25], 63), &
    "change with Lower Elbonia Coins")

  ! Test 6: large target values
  call assert_equal([2, 2, 5, 20, 20, 50, 100, 100, 100, 100, 100, 100, 100, 100, 100], &
    find_fewest_coins([1, 2, 5, 10, 20, 50, 100], 999), &
    "large target values")

  ! Test 7: possible change without unit coins available
  call assert_equal([2, 2, 2, 5, 10], &
    find_fewest_coins([2, 5, 10, 20, 50], 21), &
    "possible change without unit coins available")

  ! Test 8: another possible change without unit coins available
  call assert_equal([4, 4, 4, 5, 5, 5], &
    find_fewest_coins([4, 5], 27), &
    "another possible change without unit coins available")

  ! Test 9: a greedy approach is not optimal
  call assert_equal([10, 10], &
    find_fewest_coins([1, 10, 11], 20), &
    "a greedy approach is not optimal")

  ! Test 10: no coins make 0 change
  call assert_equal([integer ::], &
    find_fewest_coins([1, 5, 10, 21, 25], 0), &
    "no coins make 0 change")

  ! Test 11: error testing for change smaller than the smallest of coins
  call assert_equal([-1], &
    find_fewest_coins([5, 10], 3), &
    "error testing for change smaller than the smallest of coins")

  ! Test 12: error if no combination can add up to target
  call assert_equal([-1], &
    find_fewest_coins([5, 10], 94), &
    "error if no combination can add up to target")

  ! Test 13: cannot find negative change values
  call assert_equal([-1], &
    find_fewest_coins([1, 2, 5], -5), &
    "cannot find negative change values")

  call test_report()

end program
