program coordinate_transformation_test_main
  use TesterMain
  use coordinate_transformation
  implicit none

  ! Task 1: Scale a coordinate
  call set_task(1)
  call assert_equal(5.0d0, scale_coordinate(10d0, 0.5d0), &
                    'scale_coordinate(10, 0.5)')
  call assert_equal(.true., test_close([1.5d0, 4.5d0], &
                    scale_coordinate([0.5d0, 1.5d0], 3.0d0)), &
                    'scale_coordinate of (0.5, 1.5) by 3')
  call assert_equal(.true., test_close([0.75d0, 3.0d0], &
                    scale_coordinate([0.5d0, 1.5d0], [1.5d0, 2.0d0])), &
                    'scale_coordinate of (0.5, 1.5) by (1.5, 2)')
  call assert_equal(.true., test_close([5.0d0, 4.0d0], &
                    scale_coordinate([10.0d0, 5.0d0], [0.5d0, 0.8d0])), &
                    'scale_coordinate of (10, 5) by (0.5, 0.8)')
  call assert_equal(.true., test_close([1.0d0, -6.0d0, -4.0d0], &
                    scale_coordinate([2.0d0, -3.0d0, 4.0d0], [0.5d0, 2.0d0, -1.0d0])), &
                    'scale_coordinate of (2, -3, 4) by (0.5, 2, -1)')

  ! Task 2: Translate a coordinate
  call set_task(2)
  call assert_equal(2.5d0, translate_coordinate(2d0, 0.5d0), &
                    'translate_coordinate(2, 0.5)')
  call assert_equal(.true., test_close([4.5d0, 4.0d0], &
                    translate_coordinate([4.0d0, 3.0d0], [0.5d0, 1.0d0])), &
                    'translate_coordinate of (4, 3) by (0.5, 1)')
  call assert_equal(.true., test_close([10.3d0, 0.8d0], &
                    translate_coordinate([11.0d0, -2.3d0], [-0.7d0, 3.1d0])), &
                    'translate_coordinate of (11, -2.3) by (-0.7, 3.1)')
  call assert_equal(.true., test_close([4.5d0, 4.0d0, 6.5d0], &
                    translate_coordinate([4.0d0, 3.0d0, 5.0d0], [0.5d0, 1.0d0, 1.5d0])), &
                    'translate_coordinate of (4, 3, 5) by (0.5, 1, 1.5)')
  call assert_equal(.true., test_close([10.3d0, 0.8d0, -5.8d0], &
                    translate_coordinate([11.0d0, -2.3d0, -4.2d0], [-0.7d0, 3.1d0, -1.6d0])), &
                    'translate_coordinate of (11, -2.3, -4.2) by (-0.7, 3.1, -1.6)')
  call assert_equal(.true., test_close([11.0d0, 12.0d0, 13.0d0], &
                    translate_coordinate([1.0d0, 2.0d0, 3.0d0], 10.0d0)), &
                    'translate_coordinate of (1, 2, 3) by 10')

  ! Task 3: Transform a coordinate
  call set_task(3)
  call assert_equal(5.0d0, transform_coordinate(2d0, 0.5d0, 2d0), &
                    'transform_coordinate(2, 0.5, 2)')
  call assert_equal(.true., test_close([5.0d0, 7.2d0], &
                    transform_coordinate([2.0d0, 3.0d0], [0.5d0, 0.6d0], 2.0d0)), &
                    'transform (2, 3) by (0.5, 0.6), scaled by 2')
  call assert_equal(.true., test_close([4.1d0, 3.1d0], &
                    transform_coordinate([4.0d0, 3.0d0], [0.1d0, 0.1d0], 1.0d0)), &
                    'transform (4, 3) by (0.1, 0.1), scaled by 1')
  call assert_equal(.true., test_close([10.0d0, 7.0d0], &
                    transform_coordinate([4.0d0, 3.0d0], [1.0d0, 0.5d0], 2.0d0)), &
                    'transform (4, 3) by (1, 0.5), scaled by 2')
  call assert_equal(.true., test_close([4.1d0, 3.1d0, 1.1d0], &
                    transform_coordinate([4.0d0, 3.0d0, 1.0d0], 0.1d0, 1.0d0)), &
                    'transform (4, 3, 1) by 0.1, scaled by 1')
  call assert_equal(.true., test_close([6.75d0, 6.0d0, 4.5d0], &
                    transform_coordinate([4.0d0, 3.0d0, 1.0d0], [0.5d0, 1.0d0, 2.0d0], 1.5d0)), &
                    'transform (4, 3, 1) by (0.5, 1, 2), scaled by 1.5')
  call assert_equal(.true., test_close([1.25d0, 2.16d0, 3.29d0], &
                    transform_coordinate([2.0d0, 3.0d0, 4.0d0], [0.5d0, 0.6d0, 0.7d0], [0.5d0, 0.6d0, 0.7d0])), &
                    'transform (2, 3, 4) by (0.5, 0.6, 0.7), scaled by (0.5, 0.6, 0.7)')

  ! Task 4: Measure the distance between two points
  call set_task(4)
  call assert_equal(5.0d0, distance([0.0d0, 0.0d0], [3.0d0, 4.0d0]), &
                    'distance from (0, 0) to (3, 4)')
  call assert_equal(5.0d0, distance([-1.0d0, -1.0d0], [2.0d0, 3.0d0]), &
                    'distance from (-1, -1) to (2, 3)')
  call assert_equal(13.0d0, distance([1.0d0, 2.0d0, 3.0d0], [4.0d0, 6.0d0, 15.0d0]), &
                    'distance from (1, 2, 3) to (4, 6, 15)')
  call assert_equal(0.0d0, distance([2.5d0, -1.0d0], [2.5d0, -1.0d0]), &
                    'distance from (2.5, -1) to (2.5, -1)')
  call assert_equal(1.7320508075688772d0, distance([0.0d0, 0.0d0, 0.0d0], [1.0d0, 1.0d0, 1.0d0]), &
                    'distance from (0, 0, 0) to (1, 1, 1)')
  call assert_equal(5.0d0, distance([2.0d0], [-3.0d0]), &
                    'distance between two points with one coordinate')

  ! Task 5: Wrap longitudes
  call set_task(5)
  call assert_equal(.true., test_close([170.0d0, -170.0d0, 0.0d0], &
                    wrap_longitudes([170.0d0, 190.0d0, 0.0d0])), &
                    'wrap_longitudes of (170, 190, 0)')
  call assert_equal(.true., test_close([175.0d0, -90.0d0], &
                    wrap_longitudes([-185.0d0, -90.0d0])), &
                    'wrap_longitudes of (-185, -90)')
  call assert_equal(.true., test_close([-180.0d0, 180.0d0], &
                    wrap_longitudes([-180.0d0, 180.0d0])), &
                    'wrap_longitudes of (-180, 180), which do not change')
  call assert_equal(.true., test_close([-179.5d0, 179.5d0, 0.0d0, 0.0d0], &
                    wrap_longitudes([180.5d0, -180.5d0, 360.0d0, -360.0d0])), &
                    'wrap_longitudes of (180.5, -180.5, 360, -360)')
  call assert_equal(.true., test_close([-130.0d0], wrap_longitudes([230.0d0])), &
                    'wrap_longitudes of a single longitude, 230')

  call test_report()

contains

  ! .true. if the arrays have the same size and every element is within 1d-9.
  logical function test_close(expected, actual)
    double precision, intent(in) :: expected(:), actual(:)

    test_close = size(expected) == size(actual)
    if (test_close) test_close = all(abs(expected - actual) < 1d-9)
  end function test_close

end program coordinate_transformation_test_main
