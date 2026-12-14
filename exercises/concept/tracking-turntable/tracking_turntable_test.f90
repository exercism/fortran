program tracking_turntable_test_main
  use TesterMain
  use tracking_turntable
  implicit none

  ! Task 1: Construct a complex number from Cartesian coordinates
  call set_task(1)
  call assert_equal(1.0d0, real(from_cartesian(1d0, 1d0)), &
    "(1, 1): real part")
  call assert_equal(1.0d0, aimag(from_cartesian(1d0, 1d0)), &
    "(1, 1): imaginary part")
  call assert_equal(4.5d0, real(from_cartesian(4.5d0, -7.3d0)), &
    "(4.5, -7.3): real part")
  call assert_equal(-7.3d0, aimag(from_cartesian(4.5d0, -7.3d0)), &
    "(4.5, -7.3): imaginary part")
  call assert_equal(-acos(-1d0), real(from_cartesian(-acos(-1d0), 42.24d0)), &
    "(-pi, 42.24): real part")
  call assert_equal(42.24d0, aimag(from_cartesian(-acos(-1d0), 42.24d0)), &
    "(-pi, 42.24): imaginary part")
  call assert_equal(123456.789d0, real(from_cartesian(123456.789d0, -9876.54321d0)), &
    "(123456.789, -9876.54321) keeps double precision: real part")
  call assert_equal(-9876.54321d0, aimag(from_cartesian(123456.789d0, -9876.54321d0)), &
    "(123456.789, -9876.54321) keeps double precision: imaginary part")

  ! Task 2: Construct a complex number from polar coordinates
  call set_task(2)
  call assert_equal(-1.0d0, real(from_polar(1d0, acos(-1d0))), &
    "r 1, theta pi: real part")
  call assert_equal(0.0d0, aimag(from_polar(1d0, acos(-1d0))), &
    "r 1, theta pi: imaginary part")
  call assert_equal(0.0d0, real(from_polar(3d0, acos(-1d0) / 2)), &
    "r 3, theta pi/2: real part")
  call assert_equal(3.0d0, aimag(from_polar(3d0, acos(-1d0) / 2)), &
    "r 3, theta pi/2: imaginary part")
  call assert_equal(sqrt(2d0), real(from_polar(2d0, -acos(-1d0) / 4)), &
    "r 2, theta -pi/4: real part")
  call assert_equal(-sqrt(2d0), aimag(from_polar(2d0, -acos(-1d0) / 4)), &
    "r 2, theta -pi/4: imaginary part")
  call assert_equal(-1.25d0, real(from_polar(2.5d0, -4 * acos(-1d0) / 3)), &
    "r 2.5, theta -4pi/3: real part")
  call assert_equal(2.1650635094610964d0, aimag(from_polar(2.5d0, -4 * acos(-1d0) / 3)), &
    "r 2.5, theta -4pi/3: imaginary part")
  call assert_equal(0.0d0, real(from_polar(0d0, 1d0)), &
    "r 0 is the origin, whatever the angle: real part")
  call assert_equal(0.0d0, aimag(from_polar(0d0, 1d0)), &
    "r 0 is the origin, whatever the angle: imaginary part")

  ! Task 3: Rotate a point
  call set_task(3)
  call assert_equal(0.0d0, real(rotate((1d0, 0d0), acos(-1d0) / 2)), &
    "(1, 0) by pi/2: real part")
  call assert_equal(1.0d0, aimag(rotate((1d0, 0d0), acos(-1d0) / 2)), &
    "(1, 0) by pi/2: imaginary part")
  call assert_equal(0.0d0, real(rotate((1d0, 0d0), -acos(-1d0) / 2)), &
    "(1, 0) by -pi/2: real part")
  call assert_equal(-1.0d0, aimag(rotate((1d0, 0d0), -acos(-1d0) / 2)), &
    "(1, 0) by -pi/2: imaginary part")
  call assert_equal(-1.0d0, real(rotate((1d0, 1d0), acos(-1d0))), &
    "(1, 1) by pi: real part")
  call assert_equal(-1.0d0, aimag(rotate((1d0, 1d0), acos(-1d0))), &
    "(1, 1) by pi: imaginary part")
  call assert_equal(2.732050807568877d0, real(rotate((2d0, 2d0), -acos(-1d0) / 3)), &
    "(2, 2) by -pi/3: real part")
  call assert_equal(-0.7320508075688772d0, aimag(rotate((2d0, 2d0), -acos(-1d0) / 3)), &
    "(2, 2) by -pi/3: imaginary part")
  call assert_equal(3.0d0, real(rotate((3d0, -4d0), 0d0)), &
    "(3, -4) by 0 does not move: real part")
  call assert_equal(-4.0d0, aimag(rotate((3d0, -4d0), 0d0)), &
    "(3, -4) by 0 does not move: imaginary part")

  ! Task 4: Displace a point along its radius
  call set_task(4)
  call assert_equal(0.0d0, real(displace_radially((0d0, 1d0), 1d0)), &
    "(0, 1) by 1: real part")
  call assert_equal(2.0d0, aimag(displace_radially((0d0, 1d0), 1d0)), &
    "(0, 1) by 1: imaginary part")
  call assert_equal(1.0d0, real(displace_radially((2d0, 0d0), -1d0)), &
    "(2, 0) by -1 moves inwards: real part")
  call assert_equal(0.0d0, aimag(displace_radially((2d0, 0d0), -1d0)), &
    "(2, 0) by -1 moves inwards: imaginary part")
  call assert_equal(2.0d0, real(displace_radially((1d0, 1d0), sqrt(2d0))), &
    "(1, 1) by sqrt(2): real part")
  call assert_equal(2.0d0, aimag(displace_radially((1d0, 1d0), sqrt(2d0))), &
    "(1, 1) by sqrt(2): imaginary part")
  call assert_equal(-2.5953667260282005d0, real(displace_radially((-2d0, 3.5d0), 1.2d0)), &
    "(-2, 3.5) by 1.2: real part")
  call assert_equal(4.541891770549351d0, aimag(displace_radially((-2d0, 3.5d0), 1.2d0)), &
    "(-2, 3.5) by 1.2: imaginary part")
  call assert_equal(3.0d0, real(displace_radially((3d0, 4d0), 0d0)), &
    "(3, 4) by 0 does not move: real part")
  call assert_equal(4.0d0, aimag(displace_radially((3d0, 4d0), 0d0)), &
    "(3, 4) by 0 does not move: imaginary part")

  ! Task 5: Find the song
  call set_task(5)
  call assert_equal(4.0d0, real(find_song((0d0, 1d0), 3d0, -acos(-1d0) / 2)), &
    "(0, 1), r 3, theta -pi/2: real part")
  call assert_equal(0.0d0, aimag(find_song((0d0, 1d0), 3d0, -acos(-1d0) / 2)), &
    "(0, 1), r 3, theta -pi/2: imaginary part")
  call assert_equal(-2.0d0, real(find_song(cmplx(sqrt(2d0), sqrt(2d0), kind(1d0)), 0d0, 3 * acos(-1d0) / 4)), &
    "(sqrt(2), sqrt(2)), r 0, theta 3pi/4: real part")
  call assert_equal(0.0d0, aimag(find_song(cmplx(sqrt(2d0), sqrt(2d0), kind(1d0)), 0d0, 3 * acos(-1d0) / 4)), &
    "(sqrt(2), sqrt(2)), r 0, theta 3pi/4: imaginary part")
  call assert_equal(-5.0d0, real(find_song(cmplx(sqrt(2d0), sqrt(2d0), kind(1d0)), 3d0, 3 * acos(-1d0) / 4)), &
    "(sqrt(2), sqrt(2)), r 3, theta 3pi/4: real part")
  call assert_equal(0.0d0, aimag(find_song(cmplx(sqrt(2d0), sqrt(2d0), kind(1d0)), 3d0, 3 * acos(-1d0) / 4)), &
    "(sqrt(2), sqrt(2)), r 3, theta 3pi/4: imaginary part")
  call assert_equal(-0.7764571353075622d0, real(find_song(cmplx(1 / sqrt(2d0), 1 / sqrt(2d0), kind(1d0)), 2d0, acos(-1d0) / 3)), &
    "(1/sqrt(2), 1/sqrt(2)), r 2, theta pi/3: real part")
  call assert_equal(2.8977774788672046d0, aimag(find_song(cmplx(1 / sqrt(2d0), 1 / sqrt(2d0), kind(1d0)), 2d0, acos(-1d0) / 3)), &
    "(1/sqrt(2), 1/sqrt(2)), r 2, theta pi/3: imaginary part")

  call test_report()

end program tracking_turntable_test_main
