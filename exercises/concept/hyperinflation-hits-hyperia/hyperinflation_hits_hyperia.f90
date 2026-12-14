module hyperinflation_hits_hyperia
  use, intrinsic :: iso_fortran_env, only: int64, real32
  implicit none

  ! Task 3
  integer, parameter :: salary_kind = kind(1.0) ! Replace kind(1.0) with your choice of kind

contains

  ! Task 1
  function display_denomination(base, multiplier) result(display)
    integer(int64), intent(in) :: base
    integer(int64), intent(in) :: multiplier
    character(len=:), allocatable :: display

    display = "" ! Replace this line with your implementation
  end function display_denomination

  ! Task 2
  function display_gdp(base, multiplier) result(display)
    real(real32), intent(in) :: base
    real(real32), intent(in) :: multiplier
    character(len=:), allocatable :: display

    display = "" ! Replace this line with your implementation
  end function display_gdp

  ! Task 4
  function display_chief_economist_salary(salary, multiplier) result(display)
    real(salary_kind), intent(in) :: salary
    real(salary_kind), intent(in) :: multiplier
    character(len=:), allocatable :: display

    display = "" ! Replace this line with your implementation
  end function display_chief_economist_salary

end module hyperinflation_hits_hyperia
