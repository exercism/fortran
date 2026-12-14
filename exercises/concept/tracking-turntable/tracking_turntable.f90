module tracking_turntable
  implicit none

contains

  ! Task 1
  complex(kind(1d0)) function from_cartesian(x, y)
    double precision, intent(in) :: x
    double precision, intent(in) :: y

    from_cartesian = (-99d0, -99d0) ! Replace this line with your implementation
  end function from_cartesian

  ! Task 2
  complex(kind(1d0)) function from_polar(r, theta)
    double precision, intent(in) :: r
    double precision, intent(in) :: theta

    from_polar = (-99d0, -99d0) ! Replace this line with your implementation
  end function from_polar

  ! Task 3
  complex(kind(1d0)) function rotate(position, theta)
    complex(kind(1d0)), intent(in) :: position
    double precision, intent(in) :: theta

    rotate = (-99d0, -99d0) ! Replace this line with your implementation
  end function rotate

  ! Task 4
  complex(kind(1d0)) function displace_radially(position, distance)
    complex(kind(1d0)), intent(in) :: position
    double precision, intent(in) :: distance

    displace_radially = (-99d0, -99d0) ! Replace this line with your implementation
  end function displace_radially

  ! Task 5
  complex(kind(1d0)) function find_song(position, distance, theta)
    complex(kind(1d0)), intent(in) :: position
    double precision, intent(in) :: distance
    double precision, intent(in) :: theta

    find_song = (-99d0, -99d0) ! Replace this line with your implementation
  end function find_song

end module tracking_turntable
