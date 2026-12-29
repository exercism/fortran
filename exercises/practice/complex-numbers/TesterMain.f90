!------------------------------------------------------------------
!
! USAGE:
!
! This is a custom-module built for testing of exercism.io Fortran track exercises.
!
! It should be used in test-code with
!
!   call assert_equal(input, expected, message)
!
! where input/expected may be one of: string(len=80), logical, integer, integer(int64) array or double precision.
!
! When used like below, the number of failed test is counted and summarized in 'test_report' routine.
!
!------------------------------------------------------------------
!   EXAMPLE from exercise bob
!------------------------------------------------------------------
!program bob_test_main
!  use TesterMain
!  use bob
!  implicit none
!
!  ! Test 1: stating something
!  call assert_equal("Whatever.", heyBob("Tom-ay-to, tom-aaaah-to."), "stating something")
!
!... more tests ...
!
!  call test_report()
!
!end program
!
!------------------------------------------------------------------
!   CONCEPT EXERCISES
!------------------------------------------------------------------
! The tests of a concept exercise are grouped by task. Call set_task
! before the tests of each task, and leave the task number out of the
! descriptions:
!
!  call set_task(2)
!  call assert_equal(2, preparation_time(1), "preparation time for one layer")
!
! The JSON output then gives each test a "task_id", so the website shows
! it under its task, and uses version 3 of the test runner interface.
!

!------------------------------------------------------------------
module TesterMain
!------------------------------------------------------------------

  use, intrinsic :: iso_fortran_env, only: int64
  implicit none
  save
  public

  integer :: TESTS_RUN = 0
  integer :: TESTS_FAILED = 0

  ! The task that the following tests belong to, set by set_task.
  ! 0 means no task, as in practice exercises.
  integer :: CURRENT_TASK = 0
  ! Whether set_task has been called, which makes the JSON output version 3
  logical :: TASKS_USED = .false.
  ! Whether a failure in the current task has printed the task's heading
  logical :: TASK_HEADING_SHOWN = .false.
  integer, parameter :: MAX_STRING_LEN = 80
  integer, parameter :: MAX_RESULT_STRING_LEN = 27 ! to fit into expected_msg
  double precision, parameter :: TOL = 1.0D-8

  ! output file for fortran-test-runner
  ! only write if ENV variable
  ! EXERCISM_FORTRAN_JSON=1
  character(len=*), parameter :: TEST_JSON_FILE = "results.json"
  integer, parameter :: TEST_JSON_FILE_UNIT = 12

  interface assert_equal
    module procedure assert_equal_str
    module procedure assert_equal_str_arr
    module procedure assert_equal_str_mat
    module procedure assert_equal_int
    module procedure assert_equal_int_arr
    module procedure assert_equal_int_mat
    module procedure assert_equal_int64
    module procedure assert_equal_int64_arr
    module procedure assert_equal_int64_mat
    module procedure assert_equal_dble
    module procedure assert_equal_real
    module procedure assert_equal_bool
  end interface

contains

  !------------------------------------------------------------------
  subroutine set_task(task_id)
    ! Start the tests of task task_id of a concept exercise
    ! -------------------------------
    integer, intent(in) :: task_id
    ! -------------------------------
    CURRENT_TASK = task_id
    TASKS_USED = .true.
    TASK_HEADING_SHOWN = .false.
  end subroutine

  !------------------------------------------------------------------
  subroutine write_json_success( test_description )
    ! -------------------------------
    character(len=*), intent(in) :: test_description
    ! -------------------------------
    call write_json_test(test_description)
  end subroutine

  !------------------------------------------------------------------
  subroutine write_json_fail( test_description, msg )
    ! -------------------------------
    character(len=*), intent(in) :: test_description
    character(len=*), intent(in) :: msg
    ! -------------------------------
    call write_json_test(test_description, msg)
  end subroutine

  !------------------------------------------------------------------
  subroutine write_json_test( test_description, msg )
    ! Write one test's result: a failure if msg is present, else a pass.
    ! In a task, the website numbers the tests itself, so the name is the
    ! description alone; otherwise it starts with "Test N: ".
    ! -------------------------------
    character(len=*), intent(in) :: test_description
    character(len=*), intent(in), optional :: msg
    ! -------------------------------
    character(len=:), allocatable :: test_info
    character(len=:), allocatable :: task_line
    character(len=1) :: comma

    if (.not. exercism_fortran_json_env_is_set() ) then
      return
    end if

    call open_and_write_json_test_header()

    if (CURRENT_TASK > 0) then
      test_info = json_escape(trim(test_description))
      comma = ','
      task_line = '      "task_id"  : '//trim(adjustl(i_to_s(CURRENT_TASK)))
    else
      test_info = json_escape('Test '//trim(adjustl(i_to_s(TESTS_RUN)))//': '//trim(test_description))
      comma = ' '
      task_line = ''
    end if

    write(TEST_JSON_FILE_UNIT,*)   '    {'
    write(TEST_JSON_FILE_UNIT,*)   '      "name"     : "'//test_info//'",'
    write(TEST_JSON_FILE_UNIT,*)   '      "test_code": "'//test_info//'",'
    if (present(msg)) then
      write(TEST_JSON_FILE_UNIT,*) '      "status"   : "fail",'
      write(TEST_JSON_FILE_UNIT,*) '      "message"  : "'//json_escape(trim(msg))//'"'//trim(comma)
    else
      write(TEST_JSON_FILE_UNIT,*) '      "status"   : "pass"'//trim(comma)
    end if
    if (CURRENT_TASK > 0) then
      write(TEST_JSON_FILE_UNIT,*) task_line
    end if
    write(TEST_JSON_FILE_UNIT,*)   '    }'

  end subroutine

  !------------------------------------------------------------------
  function json_escape(s) result(escaped)
    ! s as the contents of a JSON string: with quotes, backslashes and
    ! control characters escaped
    ! -------------------------------
    character(len=*), intent(in) :: s
    character(len=:), allocatable :: escaped
    ! -------------------------------
    character(len=6) :: hex
    integer :: i

    escaped = ''
    do i = 1, len(s)
      select case (iachar(s(i:i)))
      case (34)
        escaped = escaped//'\"'
      case (92)
        escaped = escaped//'\\'
      case (9)
        escaped = escaped//'\t'
      case (10)
        escaped = escaped//'\n'
      case (13)
        escaped = escaped//'\r'
      case (0:8, 11:12, 14:31)
        write(hex, '("\u",z4.4)') iachar(s(i:i))
        escaped = escaped//hex
      case default
        escaped = escaped//s(i:i)
      end select
    end do
  end function


  !------------------------------------------------------------------
  subroutine open_and_write_json_test_header()
    ! -------------------------------
    logical :: exist
    ! -------------------------------

    if (.not. exercism_fortran_json_env_is_set() ) then
      return
    end if
    inquire(file=TEST_JSON_FILE, exist=exist)
    if (exist) then
      open(unit=TEST_JSON_FILE_UNIT, file=TEST_JSON_FILE, status="old", position="append", action="write")
    else
      open(unit=TEST_JSON_FILE_UNIT, file=TEST_JSON_FILE, status="new", action="write")
      ! write header
      write(TEST_JSON_FILE_UNIT,*) '{'
      write(TEST_JSON_FILE_UNIT,*) '  "tests": ['
    end if
    if (TESTS_RUN>1) then
      write(TEST_JSON_FILE_UNIT,*) '    ,'
    end if
  end subroutine

  !------------------------------------------------------------------
  subroutine close_and_write_json_footer()

    if ( .not. exercism_fortran_json_env_is_set() ) then
      return
    end if

    open(unit=TEST_JSON_FILE_UNIT, file=TEST_JSON_FILE, status="old", position="append", action="write")
    write(TEST_JSON_FILE_UNIT,*)   '  ],'
    ! Version 3 of the interface adds task_id, which only concept exercises have
    if (TASKS_USED) then
      write(TEST_JSON_FILE_UNIT,*) '  "version": 3,'
    else
      write(TEST_JSON_FILE_UNIT,*) '  "version": 2,'
    end if
    if (TESTS_FAILED==0) then
      write(TEST_JSON_FILE_UNIT,*) '  "status" : "pass"'
    else
      write(TEST_JSON_FILE_UNIT,*) '  "status" : "fail",'
      ! only write message on fail:
      write(TEST_JSON_FILE_UNIT,*) '  "message": "Test summary: '// &
      & trim(adjustl(i_to_s(TESTS_FAILED)))//' of '//trim(adjustl(i_to_s(TESTS_RUN)))//' tests failed"'
    end if
    write(TEST_JSON_FILE_UNIT,*)   '}'
    close(TEST_JSON_FILE_UNIT)

  end subroutine

  !------------------------------------------------------------------
  logical function exercism_fortran_json_env_is_set()
    character(len=MAX_STRING_LEN) :: exercism_fortran_json
    exercism_fortran_json_env_is_set = .false.
    call get_environment_variable("EXERCISM_FORTRAN_JSON", exercism_fortran_json)
    if (trim(exercism_fortran_json) == '1') then
      exercism_fortran_json_env_is_set = .true.
    end if
  end function

  !------------------------------------------------------------------
  subroutine test_report()

    call logger('Test summary: '//trim(adjustl(i_to_s(TESTS_FAILED)))//' of '//trim(adjustl(i_to_s(TESTS_RUN)))//' tests failed')
    call close_and_write_json_footer()
    if (TESTS_FAILED==0) then
      STOP 0
    else
      STOP 1
    endif
  end subroutine

  !------------------------------------------------------------------
  subroutine assert_equal_bool(e_bool,i_bool,test_description)
    ! -------------------------------
    logical, intent(in) :: e_bool, i_bool
    character(len=*), intent(in) :: test_description
    ! -------------------------------
    logical :: assert_test
    character(len=MAX_STRING_LEN) :: expected_msg

    TESTS_RUN=TESTS_RUN+1
    assert_test = i_bool .eqv. e_bool
    if (.not. assert_test) then
      call test_fail_msg(test_description)
      expected_msg = get_expected_msg( b_to_s(e_bool), b_to_s(i_bool))
      call elogger(expected_msg)
      call write_json_fail( test_description, expected_msg)
    else
      call write_json_success( test_description)
    endif
  end subroutine

  !------------------------------------------------------------------
  subroutine assert_equal_str(estr,istr,test_description)
    ! -------------------------------
    character(len=*), intent(in) :: estr,istr
    character(len=*), intent(in) :: test_description
    ! -------------------------------
    logical :: assert_test
    character(len=MAX_STRING_LEN) :: expected_msg

    TESTS_RUN=TESTS_RUN+1
    assert_test = istr == estr
    if (.not. assert_test) then
      call test_fail_msg(test_description)
      expected_msg = get_expected_msg(estr, istr)
      call elogger(expected_msg)
      call write_json_fail( test_description, expected_msg)
    else
      call write_json_success( test_description)
    endif
  end subroutine

  !------------------------------------------------------------------
  subroutine assert_equal_str_arr(estrarr,istrarr,test_description)
    ! -------------------------------
    character(len=*), dimension(:), intent(in) :: estrarr, istrarr
    character(len=*), intent(in) :: test_description
    ! -------------------------------
    logical :: assert_test
    character(len=MAX_STRING_LEN) :: expected_msg
    integer :: i

    TESTS_RUN = TESTS_RUN + 1

    assert_test = size(istrarr) == size(estrarr)
    if (assert_test) then
      do i = 1, size(istrarr)
        if (istrarr(i) /= estrarr(i)) then
          assert_test = .false.
          exit
        end if
      end do
    end if 

    if (.not. assert_test) then
      call test_fail_msg(test_description)
      expected_msg = get_expected_msg(sa_to_s(estrarr), sa_to_s(istrarr))
      call elogger(expected_msg)
      call write_json_fail(test_description, expected_msg)
    else
      call write_json_success(test_description)
    endif
  end subroutine

  !------------------------------------------------------------------
  subroutine assert_equal_str_mat(estrmat, istrmat, test_description)
    ! -------------------------------
    character(len=*), dimension(:,:), intent(in) :: estrmat, istrmat
    character(len=*), intent(in) :: test_description
    ! -------------------------------
    logical :: assert_test
    character(len=MAX_STRING_LEN) :: expected_msg

    TESTS_RUN = TESTS_RUN + 1

    assert_test = all(shape(estrmat) == shape(istrmat))

    if (.not. assert_test) then
      call test_fail_msg(test_description)
      call elogger('Matrices are not the same shape!')
      expected_msg = get_expected_msg(adjustl(ia_to_s(shape(estrmat))), adjustl(ia_to_s(shape(istrmat))))
      call elogger(expected_msg)
      call write_json_fail(test_description, expected_msg)
      return
    endif

    assert_test = all(istrmat == estrmat)

    if (.not. assert_test) then
      call test_fail_msg(test_description)
      expected_msg = get_expected_msg(sm_to_s(estrmat), sm_to_s(istrmat))
      call elogger(expected_msg)
      call write_json_fail(test_description, expected_msg)
    else
      call write_json_success(test_description)
    endif
  end subroutine

  !------------------------------------------------------------------
  subroutine assert_equal_int(e_int,i_int,test_description)
    ! -------------------------------
    integer, intent(in) :: e_int,i_int
    character(len=*), intent(in) :: test_description
    ! -------------------------------
    logical :: assert_test
    character(len=MAX_STRING_LEN) :: expected_msg

    TESTS_RUN=TESTS_RUN+1
    assert_test = i_int == e_int
    if (.not. assert_test) then
      call test_fail_msg(test_description)
      expected_msg = get_expected_msg(adjustl(i_to_s(e_int)),adjustl(i_to_s(i_int)))
      call elogger(expected_msg)
      call write_json_fail( test_description, expected_msg)
    else
      call write_json_success( test_description)
    endif
  end subroutine

  !------------------------------------------------------------------
  subroutine assert_equal_int_arr(e_int_arr, i_int_arr, test_description)
    ! -------------------------------
    integer, dimension(:), intent(in) :: e_int_arr, i_int_arr
    character(len=*), intent(in) :: test_description
    ! -------------------------------
    logical :: assert_test
    character(len=MAX_STRING_LEN) :: expected_msg

    TESTS_RUN=TESTS_RUN+1

    assert_test = size(e_int_arr) == size(i_int_arr)

    if (.not. assert_test) then
      call test_fail_msg(test_description)
      call elogger('Arrays are not the same size!')
      expected_msg = get_expected_msg(adjustl(ia_to_s(e_int_arr)), adjustl(ia_to_s(i_int_arr)))
      call elogger(expected_msg)
      call write_json_fail(test_description, expected_msg)
      return
    endif

    assert_test = all(i_int_arr == e_int_arr)

    if (.not. assert_test) then
      call test_fail_msg(test_description)
      expected_msg = get_expected_msg(adjustl(ia_to_s(e_int_arr)), adjustl(ia_to_s(i_int_arr)))
      call elogger(expected_msg)
      call write_json_fail(test_description, expected_msg)
    else
      call write_json_success(test_description)
    endif
  end subroutine

  !------------------------------------------------------------------
  subroutine assert_equal_int_mat(e_int_mat, i_int_mat, test_description)
    ! -------------------------------
    integer, dimension(:,:), intent(in) :: e_int_mat, i_int_mat
    character(len=*), intent(in) :: test_description
    ! -------------------------------
    logical :: assert_test
    character(len=MAX_STRING_LEN) :: expected_msg

    TESTS_RUN = TESTS_RUN + 1

    assert_test = all(shape(e_int_mat) == shape(i_int_mat))

    if (.not. assert_test) then
      call test_fail_msg(test_description)
      call elogger('Matrices are not the same shape!')
      expected_msg = get_expected_msg(adjustl(ia_to_s(shape(e_int_mat))), adjustl(ia_to_s(shape(i_int_mat))))
      call elogger(expected_msg)
      call write_json_fail(test_description, expected_msg)
      return
    endif

    assert_test = all(i_int_mat == e_int_mat)

    if (.not. assert_test) then
      call test_fail_msg(test_description)
      expected_msg = get_expected_msg(im_to_s(e_int_mat), im_to_s(i_int_mat))
      call elogger(expected_msg)
      call write_json_fail(test_description, expected_msg)
    else
      call write_json_success(test_description)
    endif
  end subroutine

  !------------------------------------------------------------------
  subroutine assert_equal_int64(e_int,i_int,test_description)
    ! -------------------------------
    integer(int64), intent(in) :: e_int,i_int
    character(len=*), intent(in) :: test_description
    ! -------------------------------
    logical :: assert_test
    character(len=MAX_STRING_LEN) :: expected_msg

    TESTS_RUN=TESTS_RUN+1
    assert_test = i_int == e_int
    if (.not. assert_test) then
      call test_fail_msg(test_description)
      expected_msg = get_expected_msg(adjustl(i64_to_s(e_int)),adjustl(i64_to_s(i_int)))
      call elogger(expected_msg)
      call write_json_fail( test_description, expected_msg)
    else
      call write_json_success( test_description)
    endif
  end subroutine

  !------------------------------------------------------------------
  subroutine assert_equal_int64_arr(e_int_arr, i_int_arr, test_description)
    ! -------------------------------
    integer(int64), dimension(:), intent(in) :: e_int_arr, i_int_arr
    character(len=*), intent(in) :: test_description
    ! -------------------------------
    logical :: assert_test
    character(len=MAX_STRING_LEN) :: expected_msg

    TESTS_RUN=TESTS_RUN+1

    assert_test = size(e_int_arr) == size(i_int_arr)

    if (.not. assert_test) then
      call test_fail_msg(test_description)
      call elogger('Arrays are not the same size!')
      expected_msg = get_expected_msg(adjustl(ia64_to_s(e_int_arr)), adjustl(ia64_to_s(i_int_arr)))
      call elogger(expected_msg)
      call write_json_fail(test_description, expected_msg)
      return
    endif

    assert_test = all(i_int_arr == e_int_arr)

    if (.not. assert_test) then
      call test_fail_msg(test_description)
      expected_msg = get_expected_msg(adjustl(ia64_to_s(e_int_arr)), adjustl(ia64_to_s(i_int_arr)))
      call elogger(expected_msg)
      call write_json_fail(test_description, expected_msg)
    else
      call write_json_success(test_description)
    endif
  end subroutine

  !------------------------------------------------------------------
  subroutine assert_equal_int64_mat(e_int_mat, i_int_mat, test_description)
    ! -------------------------------
    integer(int64), dimension(:,:), intent(in) :: e_int_mat, i_int_mat
    character(len=*), intent(in) :: test_description
    ! -------------------------------
    logical :: assert_test
    character(len=MAX_STRING_LEN) :: expected_msg

    TESTS_RUN = TESTS_RUN + 1

    assert_test = all(shape(e_int_mat) == shape(i_int_mat))

    if (.not. assert_test) then
      call test_fail_msg(test_description)
      call elogger('Matrices are not the same shape!')
      expected_msg = get_expected_msg(adjustl(ia_to_s(shape(e_int_mat))), adjustl(ia_to_s(shape(i_int_mat))))
      call elogger(expected_msg)
      call write_json_fail(test_description, expected_msg)
      return
    endif

    assert_test = all(i_int_mat == e_int_mat)

    if (.not. assert_test) then
      call test_fail_msg(test_description)
      expected_msg = get_expected_msg(im64_to_s(e_int_mat), im64_to_s(i_int_mat))
      call elogger(expected_msg)
      call write_json_fail(test_description, expected_msg)
    else
      call write_json_success(test_description)
    endif
  end subroutine

  !------------------------------------------------------------------
  subroutine assert_equal_dble(e_dble,i_dble,test_description)
    ! -------------------------------
    double precision, intent(in) :: e_dble,i_dble
    character(len=*), intent(in) :: test_description
    ! -------------------------------
    logical :: assert_test
    character(len=MAX_STRING_LEN) :: expected_msg

    TESTS_RUN=TESTS_RUN+1
    assert_test = dabs(i_dble - e_dble) < TOL
    if (.not. assert_test) then
      call test_fail_msg(test_description)
      expected_msg  = get_expected_msg( adjustl(d_to_s(e_dble)), adjustl(d_to_s(i_dble)))
      call elogger(expected_msg)
      call write_json_fail( test_description, expected_msg)
    else
      call write_json_success( test_description)
    endif

  end subroutine

  !------------------------------------------------------------------
  subroutine assert_equal_real(e_real,i_real,test_description)
    ! -------------------------------
    real, intent(in) :: e_real,i_real
    character(len=*), intent(in) :: test_description
    ! -------------------------------
    logical :: assert_test
    character(len=MAX_STRING_LEN) :: expected_msg

    TESTS_RUN=TESTS_RUN+1
    assert_test = abs(i_real - e_real) < TOL
    if (.not. assert_test) then
      call test_fail_msg(test_description)
      expected_msg = get_expected_msg(adjustl(r_to_s(e_real)), adjustl(r_to_s(i_real)))
      call elogger(expected_msg)
      call write_json_fail( test_description, expected_msg)
    else
      call write_json_success( test_description)
    endif

  end subroutine


!------------------------------------------------------------------
! utilities
!------------------------------------------------------------------
  function get_expected_msg(expected, but_got)
    character(len=MAX_STRING_LEN) :: get_expected_msg
    character(len=*) :: expected
    character(len=*) :: but_got
    get_expected_msg  = 'Expected < ' // trim(expected) // &
      ' > but got < ' // trim(but_got) // ' >'
  end function

! Integer to string
  function i_to_s(i)
    integer, intent(in) :: i
    character(len=MAX_RESULT_STRING_LEN) :: i_to_s
    write(i_to_s, *) i
  end function

! 64-bit integer to string
  function i64_to_s(i)
    integer(int64), intent(in) :: i
    character(len=MAX_RESULT_STRING_LEN) :: i64_to_s
    write(i64_to_s, *) i
  end function

! String array to string
  function sa_to_s(sa) result(s)
    character(len=*), intent(in) :: sa(:)
    character(len=MAX_RESULT_STRING_LEN) :: s
    integer :: i, status

    if (size(sa) == 0) then
      s = ''
      return
    end if

    write(s, '(*("""",a,"""":","))', iostat=status) (trim(sa(i)), i=1,size(sa))
    if (status /= 0) then
      call truncate_array_string(s, '",')
    end if
  end function sa_to_s

! String matrix to string, one quoted string per row (trailing blanks kept)
  function sm_to_s(sm) result(s)
    character(len=*), intent(in) :: sm(:,:)
    character(len=MAX_RESULT_STRING_LEN) :: s
    character(len=len(sm)*size(sm, 2)) :: rows(size(sm, 1))
    integer :: r, c, status

    if (size(sm, 1) == 0) then
      s = ''
      return
    end if

    do r = 1, size(sm, 1)
      do c = 1, size(sm, 2)
        rows(r)((c-1)*len(sm)+1:c*len(sm)) = sm(r, c)
      end do
    end do

    write(s, '(*("""",a,"""":","))', iostat=status) rows
    if (status /= 0) then
      call truncate_array_string(s, '",')
    end if
  end function sm_to_s

! Integer array to string
  function ia_to_s(i) result(s)
    integer, intent(in) :: i(:)
    character(len=MAX_RESULT_STRING_LEN) :: s
    integer :: status

    write(s, '(*(i0:","))', iostat=status) i
    if (status /= 0) then
      call truncate_array_string(s, ',')
    end if
  end function ia_to_s

! Integer matrix to string, row by row, rows separated by "/"
  function im_to_s(im) result(s)
    integer, intent(in) :: im(:,:)
    character(len=MAX_RESULT_STRING_LEN) :: s
    character(len=:), allocatable :: buf
    integer :: r

    buf = ''
    do r = 1, size(im, 1)
      if (r > 1) buf = buf // '/'
      buf = buf // trim(ia_to_s(im(r, :)))
    end do

    s = buf
    if (len(buf) > len(s)) then
      call truncate_array_string(s, ',')
    end if
  end function im_to_s

! 64-bit integer array to string
  function ia64_to_s(i) result(s)
    integer(int64), intent(in) :: i(:)
    character(len=MAX_RESULT_STRING_LEN) :: s
    integer :: status

    write(s, '(*(i0:","))', iostat=status) i
    if (status /= 0) then
      call truncate_array_string(s, ',')
    end if
  end function ia64_to_s

! 64-bit integer matrix to string, row by row, rows separated by "/"
  function im64_to_s(im) result(s)
    integer(int64), intent(in) :: im(:,:)
    character(len=MAX_RESULT_STRING_LEN) :: s
    character(len=:), allocatable :: buf
    integer :: r

    buf = ''
    do r = 1, size(im, 1)
      if (r > 1) buf = buf // '/'
      buf = buf // trim(ia64_to_s(im(r, :)))
    end do

    s = buf
    if (len(buf) > len(s)) then
      call truncate_array_string(s, ',')
    end if
  end function im64_to_s

! Double precision to string
  function d_to_s(d)
    double precision, intent(in) :: d
    character(len=MAX_RESULT_STRING_LEN) :: d_to_s
    write(d_to_s, *) d
  end function

! Real to string
  function r_to_s(d)
    real, intent(in) :: d
    character(len=MAX_RESULT_STRING_LEN) :: r_to_s
    write(r_to_s, *) d
  end function

! Logical/boolean to string
  function b_to_s(b)
    logical, intent(in) :: b
    character(len=5) :: b_to_s
    if (b) then
      b_to_s='True'
    else
      b_to_s='False'
    endif
  end function

  ! Truncate string representation of an array
  subroutine truncate_array_string(s, delim)
    character(len=MAX_RESULT_STRING_LEN), intent(inout) :: s
    character(len=*), intent(in), optional :: delim
    character(len=3) :: ellipsis
    integer :: max_length, new_length, delim_loc

    ellipsis = '…'
    max_length = len(s) - len_trim(ellipsis)

    if (present(delim)) then
      delim_loc = index(s(:max_length), delim, back=.true.)
    else
      delim_loc = 0
    end if

    if (delim_loc /= 0) then
      new_length = delim_loc + len(delim) - 1
    else
      new_length = max_length
    end if

    s = s(:new_length) // ellipsis
  end subroutine

!------------------------------------------------------------------
! Logger
!------------------------------------------------------------------
! logger routine, in case other than stdout is needed
  subroutine logger(msg)
    character(len=*) :: msg
    write(*,*) trim(msg)
  end subroutine

! Error logger
  subroutine elogger(msg)
    character(len=*) :: msg
    call logger('ERROR: '//trim(msg))
  end subroutine

! Fail message and incrementing the module global TESTS_FAILED
  subroutine test_fail_msg(msg)
    character(len=*) :: msg
    TESTS_FAILED=TESTS_FAILED+1
    if (CURRENT_TASK > 0 .and. .not. TASK_HEADING_SHOWN) then
      call logger('Task '//trim(adjustl(i_to_s(CURRENT_TASK)))//':')
      TASK_HEADING_SHOWN = .true.
    end if
    call elogger('Test '//trim(adjustl(i_to_s(TESTS_RUN)))//': '//msg)
  end subroutine


end module
