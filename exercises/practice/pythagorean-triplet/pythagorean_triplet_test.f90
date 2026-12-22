! These tests are auto-generated with test data from:
! https://github.com/exercism/problem-specifications/blob/main/exercises/pythagorean-triplet/canonical-data.json
! File last updated on 2026-12-22T18:23:11+00:00

program pythagorean_triplet_test_main
  use TesterMain
  use pythagorean_triplet

  implicit none

  ! Test 1: triplets whose sum is 12
  call assert_equal( &
    reshape([3, 4, 5], [1, 3], order=[2, 1]), &
    triplets_with_sum(12), &
    "triplets whose sum is 12")

  ! Test 2: triplets whose sum is 108
  call assert_equal( &
    reshape([27, 36, 45], [1, 3], order=[2, 1]), &
    triplets_with_sum(108), &
    "triplets whose sum is 108")

  ! Test 3: triplets whose sum is 1000
  call assert_equal( &
    reshape([200, 375, 425], [1, 3], order=[2, 1]), &
    triplets_with_sum(1000), &
    "triplets whose sum is 1000")

  ! Test 4: no matching triplets for 1001
  call assert_equal( &
    reshape([integer ::], [0, 3]), &
    triplets_with_sum(1001), &
    "no matching triplets for 1001")

  ! Test 5: returns all matching triplets
  call assert_equal( &
    reshape([9, 40, 41, 15, 36, 39], [2, 3], order=[2, 1]), &
    triplets_with_sum(90), &
    "returns all matching triplets")

  ! Test 6: several matching triplets
  call assert_equal( &
    reshape([&
      40, 399, 401, &
      56, 390, 394, &
      105, 360, 375, &
      120, 350, 370, &
      140, 336, 364, &
      168, 315, 357, &
      210, 280, 350, &
      240, 252, 348], [8, 3], order=[2, 1]), &
    triplets_with_sum(840), &
    "several matching triplets")

  ! Test 7: triplets for large number
  call assert_equal( &
    reshape([&
      1200, 14375, 14425, &
      1875, 14000, 14125, &
      5000, 12000, 13000, &
      6000, 11250, 12750, &
      7500, 10000, 12500], [5, 3], order=[2, 1]), &
    triplets_with_sum(30000), &
    "triplets for large number")

  call test_report()

end program
