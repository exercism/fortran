module bird_watcher
  implicit none

contains

  ! Task 1
  integer function today(birds_per_day)
    integer, intent(in) :: birds_per_day(:)

    today = -1 ! Replace this line with your implementation
  end function today

  ! Task 2
  function increment_todays_count(birds_per_day) result(new_counts)
    integer, intent(in) :: birds_per_day(:)
    integer :: new_counts(size(birds_per_day))

    new_counts = -1 ! Replace this line with your implementation
  end function increment_todays_count

  ! Task 3
  logical function has_day_without_birds(birds_per_day)
    integer, intent(in) :: birds_per_day(:)

    has_day_without_birds = .false. ! Replace this line with your implementation
  end function has_day_without_birds

  ! Task 4
  integer function count_for_first_days(birds_per_day, num_days)
    integer, intent(in) :: birds_per_day(:)
    integer, intent(in) :: num_days

    count_for_first_days = -1 ! Replace this line with your implementation
  end function count_for_first_days

  ! Task 5
  integer function busy_days(birds_per_day)
    integer, intent(in) :: birds_per_day(:)

    busy_days = -1 ! Replace this line with your implementation
  end function busy_days

  ! Task 6
  integer function busiest_day(birds_per_day)
    integer, intent(in) :: birds_per_day(:)

    busiest_day = -1 ! Replace this line with your implementation
  end function busiest_day

  ! Task 7
  function average_per_day(week1, week2) result(averages)
    integer, intent(in) :: week1(:)
    integer, intent(in) :: week2(:)
    double precision :: averages(size(week1))

    averages = -1.0d0 ! Replace this line with your implementation
  end function average_per_day

end module bird_watcher
