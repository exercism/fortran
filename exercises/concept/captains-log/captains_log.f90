module captains_log
  implicit none

contains

  ! Task 1
  function random_planet() result(planet)
    character(len=1) :: planet

    planet = " " ! Replace this line with your implementation
  end function random_planet

  ! Task 2
  function random_ship_registry_number() result(registry_number)
    character(len=8) :: registry_number

    registry_number = "" ! Replace this line with your implementation
  end function random_ship_registry_number

  ! Task 3
  function random_stardate() result(stardate)
    double precision :: stardate

    stardate = -1.0d0 ! Replace this line with your implementation
  end function random_stardate

  ! Task 4
  function random_stardate_v2() result(stardate)
    double precision :: stardate

    stardate = -1.0d0 ! Replace this line with your implementation
  end function random_stardate_v2

  ! Task 5
  function random_stardates(n) result(stardates)
    integer, intent(in) :: n
    double precision :: stardates(n)

    stardates = -1.0d0 ! Replace this line with your implementation
  end function random_stardates

  ! Task 6
  function pick_starships(starships, number_needed) result(picked)
    character(len=8), intent(in) :: starships(:)
    integer, intent(in) :: number_needed
    character(len=8) :: picked(number_needed)

    picked = "" ! Replace this line with your implementation
  end function pick_starships

end module captains_log
