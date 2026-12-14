module tracking_turntable
  implicit none

contains

  ! Task 1
  complex(kind(1d0)) function from_cartesian(x, y)
    double precision, intent(in) :: x
    double precision, intent(in) :: y

    from_cartesian = cmplx(x, y, kind(1d0))
  end function from_cartesian

  ! Task 2
  complex(kind(1d0)) function from_polar(r, theta)
    double precision, intent(in) :: r
    double precision, intent(in) :: theta

    from_polar = r * exp(cmplx(0d0, theta, kind(1d0)))
  end function from_polar

  ! Task 3
  complex(kind(1d0)) function rotate(position, theta)
    complex(kind(1d0)), intent(in) :: position
    double precision, intent(in) :: theta

    rotate = position * exp(cmplx(0d0, theta, kind(1d0)))
  end function rotate

  ! Task 4
  complex(kind(1d0)) function displace_radially(position, distance)
    complex(kind(1d0)), intent(in) :: position
    double precision, intent(in) :: distance

    displace_radially = position * (abs(position) + distance) / abs(position)
  end function displace_radially

  ! Task 5
  complex(kind(1d0)) function find_song(position, distance, theta)
    complex(kind(1d0)), intent(in) :: position
    double precision, intent(in) :: distance
    double precision, intent(in) :: theta

    find_song = rotate(displace_radially(position, distance), theta)
  end function find_song

end module tracking_turntable
