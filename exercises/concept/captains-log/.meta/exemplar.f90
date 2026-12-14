module captains_log
  implicit none

contains

  ! Task 1
  function random_planet() result(planet)
    character(len=1) :: planet
    character(len=10), parameter :: classes = "DHJKLMNRTY"
    double precision :: x
    integer :: i

    call random_number(x)
    i = 1 + floor(len(classes) * x)
    planet = classes(i:i)
  end function random_planet

  ! Task 2
  function random_ship_registry_number() result(registry_number)
    character(len=8) :: registry_number
    double precision :: x

    call random_number(x)
    write(registry_number, '("NCC-", i0)') 1000 + floor(9000 * x)
  end function random_ship_registry_number

  ! Task 3
  function random_stardate() result(stardate)
    double precision :: stardate

    call random_number(stardate)
    stardate = 41000.0d0 + 1000.0d0 * stardate
  end function random_stardate

  ! Task 4
  function random_stardate_v2() result(stardate)
    double precision :: stardate
    double precision :: x

    call random_number(x)
    stardate = (410000 + floor(10001 * x)) / 10.0d0
  end function random_stardate_v2

  ! Task 5
  function random_stardates(n) result(stardates)
    integer, intent(in) :: n
    double precision :: stardates(n)
    integer :: i

    call random_number(stardates)
    do i = 1, n
      stardates(i) = 41000.0d0 + 1000.0d0 * stardates(i)
    end do
  end function random_stardates

  ! Task 6
  function pick_starships(starships, number_needed) result(picked)
    character(len=8), intent(in) :: starships(:)
    integer, intent(in) :: number_needed
    character(len=8) :: picked(number_needed)
    character(len=8) :: shuffled(size(starships))
    character(len=8) :: temp
    double precision :: x
    integer :: i, j

    shuffled = starships
    do i = size(shuffled), 2, -1
      call random_number(x)
      j = 1 + floor(i * x)
      temp = shuffled(i)
      shuffled(i) = shuffled(j)
      shuffled(j) = temp
    end do
    picked = shuffled(:number_needed)
  end function pick_starships

end module captains_log
