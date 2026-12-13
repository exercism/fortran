module bird_watcher
  implicit none

contains

  ! Task 1
  integer function today(birds_per_day)
    integer, intent(in) :: birds_per_day(:)

    today = birds_per_day(size(birds_per_day))
  end function today

  ! Task 2
  function increment_todays_count(birds_per_day) result(new_counts)
    integer, intent(in) :: birds_per_day(:)
    integer :: new_counts(size(birds_per_day))

    new_counts = birds_per_day
    new_counts(size(new_counts)) = new_counts(size(new_counts)) + 1
  end function increment_todays_count

  ! Task 3
  logical function has_day_without_birds(birds_per_day)
    integer, intent(in) :: birds_per_day(:)

    has_day_without_birds = any(birds_per_day == 0)
  end function has_day_without_birds

  ! Task 4
  integer function count_for_first_days(birds_per_day, num_days)
    integer, intent(in) :: birds_per_day(:)
    integer, intent(in) :: num_days

    count_for_first_days = sum(birds_per_day(:num_days))
  end function count_for_first_days

  ! Task 5
  integer function busy_days(birds_per_day)
    integer, intent(in) :: birds_per_day(:)

    busy_days = count(birds_per_day >= 5)
  end function busy_days

  ! Task 6
  integer function busiest_day(birds_per_day)
    integer, intent(in) :: birds_per_day(:)

    busiest_day = maxloc(birds_per_day, dim=1)
  end function busiest_day

  ! Task 7
  function average_per_day(week1, week2) result(averages)
    integer, intent(in) :: week1(:)
    integer, intent(in) :: week2(:)
    double precision :: averages(size(week1))

    averages = (week1 + week2) / 2.0d0
  end function average_per_day

end module bird_watcher
