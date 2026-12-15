module hyperinflation_hits_hyperia
  use, intrinsic :: iso_fortran_env, only: int64, real32
  implicit none

  ! Task 3
  integer, parameter :: salary_kind = selected_real_kind(15, 307)

contains

  ! Task 1
  function display_denomination(base, multiplier) result(display)
    integer(int64), intent(in) :: base
    integer(int64), intent(in) :: multiplier
    character(len=:), allocatable :: display
    character(len=40) :: buffer

    if (base > huge(base) / multiplier) then
      display = "*** Too Big ***"
    else
      write(buffer, '(i0)') base * multiplier
      display = trim(buffer)
    end if
  end function display_denomination

  ! Task 2
  function display_gdp(base, multiplier) result(display)
    real(real32), intent(in) :: base
    real(real32), intent(in) :: multiplier
    character(len=:), allocatable :: display
    character(len=60) :: buffer

    if (base > huge(base) / multiplier) then
      display = "*** Too Big ***"
    else
      write(buffer, '(f0.2)') base * multiplier
      display = trim(buffer)
    end if
  end function display_gdp

  ! Task 4
  function display_chief_economist_salary(salary, multiplier) result(display)
    real(salary_kind), intent(in) :: salary
    real(salary_kind), intent(in) :: multiplier
    character(len=:), allocatable :: display
    character(len=320) :: buffer

    if (salary > huge(salary) / multiplier) then
      display = "*** Much Too Big ***"
    else
      write(buffer, '(f0.2)') salary * multiplier
      display = trim(buffer)
    end if
  end function display_chief_economist_salary

end module hyperinflation_hits_hyperia
