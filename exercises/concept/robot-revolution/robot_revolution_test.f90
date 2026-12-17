program robot_revolution_test_main
  use TesterMain
  use robot_revolution
  implicit none

  ! Task 1: Orient the robot
  call set_task(1)
  call assert_equal(.true., test_close(reshape([ &
                      -0.7071067811865475d0, 1.0d0, -0.7071067811865475d0, &
                      0.7071067811865475d0, 0.0d0, -0.7071067811865475d0], &
                      [2, 3], order=[2, 1]), &
                    orient_robot(reshape([-1.0d0, 1.0d0, 1.0d0, 0.0d0, -1.0d0, -1.0d0], [2, 3]))), &
                    'orient_robot of (-1, 1), (1, 0) and (-1, -1)')
  call assert_equal(.true., test_close(reshape([ &
                      -0.31622776601683794d0, 0.0d0, 0.31622776601683794d0, &
                      -0.9486832980505138d0, 1.0d0, -0.9486832980505138d0], &
                      [2, 3], order=[2, 1]), &
                    orient_robot(reshape([-1.0d0, -3.0d0, 0.0d0, 5.0d0, 1.0d0, -3.0d0], [2, 3]))), &
                    'orient_robot of (-1, -3), (0, 5) and (1, -3)')
  call assert_equal(.true., test_close(reshape([ &
                      1.0d0, 0.0d0, 0.0d0, &
                      0.0d0, 1.0d0, -1.0d0], &
                      [2, 3], order=[2, 1]), &
                    orient_robot(reshape([1.0d0, 0.0d0, 0.0d0, 1.0d0, 0.0d0, -1.0d0], [2, 3]))), &
                    'orient_robot of directions that already have length 1')
  call assert_equal(.true., test_close(reshape([ &
                      0.6d0, 0.0d0, -0.6d0, &
                      0.8d0, -1.0d0, 0.8d0], &
                      [2, 3], order=[2, 1]), &
                    orient_robot(reshape([3.0d0, 4.0d0, 0.0d0, -2.0d0, -6.0d0, 8.0d0], [2, 3]))), &
                    'orient_robot of (3, 4), (0, -2) and (-6, 8)')

  ! Task 2: Rotate the robot
  call set_task(2)
  call assert_equal(.true., test_close(reshape([ &
                      -0.7071067811865475d0, 0.0d0, 0.7071067811865475d0, &
                      -0.7071067811865475d0, 1.0d0, -0.7071067811865475d0], &
                      [2, 3], order=[2, 1]), &
                    rotate_robot(test_orientation(), acos(-1d0) / 2)), &
                    'rotate_robot by a quarter turn')
  call assert_equal(.true., test_close(reshape([ &
                      0.7071067811865474d0, -1.0d0, 0.7071067811865476d0, &
                      -0.7071067811865476d0, 0.0d0, 0.7071067811865474d0], &
                      [2, 3], order=[2, 1]), &
                    rotate_robot(test_orientation(), acos(-1d0))), &
                    'rotate_robot by a half turn')
  call assert_equal(.true., test_close(reshape([ &
                      -0.7071067811865472d0, 1.0d0, -0.7071067811865477d0, &
                      0.7071067811865477d0, 0.0d0, -0.7071067811865472d0], &
                      [2, 3], order=[2, 1]), &
                    rotate_robot(test_orientation(), 2 * acos(-1d0))), &
                    'rotate_robot by a full turn')
  call assert_equal(.true., test_close(reshape([ &
                      -0.9434005735109351d0, 0.4325691034619363d0, 0.3316554807314943d0, &
                      -0.3316554807314943d0, 0.9016007823477843d0, -0.9434005735109351d0], &
                      [2, 3], order=[2, 1]), &
                    rotate_robot(test_orientation(), 1.123456d0)), &
                    'rotate_robot by 1.123456 radians')
  call assert_equal(.true., test_close(reshape([ &
                      0.7071067811865475d0, 0.0d0, -0.7071067811865475d0, &
                      0.7071067811865475d0, -1.0d0, 0.7071067811865475d0], &
                      [2, 3], order=[2, 1]), &
                    rotate_robot(test_orientation(), -acos(-1d0) / 2)), &
                    'rotate_robot by a quarter turn clockwise')

  ! Task 3: Check for correct orientation
  call set_task(3)
  call assert_equal(.true., robot_oriented(test_orientation(), [5d0, 0d0]), &
                    'robot_oriented: facing (5, 0)')
  call assert_equal(.true., robot_oriented(test_orientation(), [0.5d0, 0d0]), &
                    'robot_oriented: facing (0.5, 0)')
  call assert_equal(.false., robot_oriented(test_orientation(), [0d0, 3d0]), &
                    'robot_oriented: not facing (0, 3)')
  call assert_equal(.false., robot_oriented(test_orientation(), [1d0, 1d0]), &
                    'robot_oriented: not facing (1, 1)')
  call assert_equal(.false., robot_oriented(test_orientation(), [-2d0, 0d0]), &
                    'robot_oriented: not facing (-2, 0)')
  call assert_equal(.true., robot_oriented(test_facing(1d0), 3 * [cos(1d0), sin(1d0)]), &
                    'robot_oriented: facing an angle of 1 radian, with a direction at 1 radian')
  call assert_equal(.false., robot_oriented(test_facing(1d0), 3 * [cos(1.01d0), sin(1.01d0)]), &
                    'robot_oriented: facing an angle of 1 radian, with a direction at 1.01 radians')

  ! Task 4: Find the robot's body coordinates
  call set_task(4)
  call assert_equal(.true., test_close(reshape([ &
                      4.292893218813452d0, 6.0d0, 4.292893218813452d0, &
                      0.7071067811865475d0, 0.0d0, -0.7071067811865475d0], &
                      [2, 3], order=[2, 1]), &
                    body_location(test_orientation(), [5.0d0, 0.0d0])), &
                    'body_location at (5, 0)')
  call assert_equal(.true., test_close(reshape([ &
                      -0.7071067811865475d0, 1.0d0, -0.7071067811865475d0, &
                      3.7071067811865475d0, 3.0d0, 2.2928932188134525d0], &
                      [2, 3], order=[2, 1]), &
                    body_location(test_orientation(), [0.0d0, 3.0d0])), &
                    'body_location at (0, 3)')
  call assert_equal(.true., test_close(reshape([ &
                      4.292893218813452d0, 6.0d0, 4.292893218813452d0, &
                      3.7071067811865475d0, 3.0d0, 2.2928932188134525d0], &
                      [2, 3], order=[2, 1]), &
                    body_location(test_orientation(), [5.0d0, 3.0d0])), &
                    'body_location at (5, 3)')
  call assert_equal(.true., test_close(reshape([ &
                      -3.2071067811865475d0, -1.5d0, -3.2071067811865475d0, &
                      -0.29289321881345254d0, -1.0d0, -1.7071067811865475d0], &
                      [2, 3], order=[2, 1]), &
                    body_location(test_orientation(), [-2.5d0, -1.0d0])), &
                    'body_location at (-2.5, -1)')

  call test_report()

contains

  ! The orientation of the robot from the example in the instructions.
  function test_orientation() result(orientation)
    double precision :: orientation(2, 3)

    orientation = reshape([ &
      -0.7071067811865475d0, 1.0d0, -0.7071067811865475d0, &
      0.7071067811865475d0, 0.0d0, -0.7071067811865475d0], &
      [2, 3], order=[2, 1])
  end function test_orientation

  ! The orientation of a robot that faces at the angle given, in radians.
  function test_facing(angle) result(orientation)
    double precision, intent(in) :: angle
    double precision :: orientation(2, 3)

    orientation = reshape([ &
      cos(angle + acos(-1d0) / 2), sin(angle + acos(-1d0) / 2), &
      cos(angle), sin(angle), &
      cos(angle - acos(-1d0) / 2), sin(angle - acos(-1d0) / 2)], &
      [2, 3])
  end function test_facing

  ! .true. if the matrices have the same shape and every element is within 1d-9.
  logical function test_close(expected, actual)
    double precision, intent(in) :: expected(:, :), actual(:, :)

    test_close = all(shape(expected) == shape(actual))
    if (test_close) test_close = all(abs(expected - actual) < 1d-9)
  end function test_close

end program robot_revolution_test_main
