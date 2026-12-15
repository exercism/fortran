program squeaky_clean_test_main
  use TesterMain
  use squeaky_clean
  implicit none

  ! Task 1: Replace hyphens with underscores
  call set_task(1)
  call assert_equal("_", transform("-"), &
                    'transform("-")')
  call assert_equal("a", transform("a"), &
                    'transform("a")')
  call assert_equal("_", transform("_"), &
                    'transform("_")')
  call assert_equal("!", transform("!"), &
                    'transform("!")')

  ! Task 2: Remove white space
  call set_task(2)
  call assert_equal(0, len(transform(" ")), &
                    'len(transform(" "))')
  call assert_equal(0, len(transform(achar(9))), &
                    'len(transform(achar(9)))')

  ! Task 3: Convert camelCase to kebab-case
  call set_task(3)
  call assert_equal("-d", transform("D"), &
                    'transform("D")')
  call assert_equal("-a", transform("A"), &
                    'transform("A")')
  call assert_equal("-z", transform("Z"), &
                    'transform("Z")')
  call assert_equal("d", transform("d"), &
                    'transform("d")')

  ! Task 4: Omit digits
  call set_task(4)
  call assert_equal(0, len(transform("7")), &
                    'len(transform("7"))')
  call assert_equal(0, len(transform("0")), &
                    'len(transform("0"))')
  call assert_equal(0, len(transform("9")), &
                    'len(transform("9"))')

  ! Task 5: Clean an identifier
  call set_task(5)
  call assert_equal("ab-cd_x!", clean("  a2b Cd-x!  "), &
                    'clean("  a2b Cd-x!  ")')
  call assert_equal("", clean(""), &
                    'clean("")')
  call assert_equal(0, len(clean("")), &
                    'len(clean(""))')
  call assert_equal("my_id", clean("my-id"), &
                    'clean("my-id")')
  call assert_equal("myid", clean("my   id"), &
                    'clean("my   id")')
  call assert_equal("myid", clean("   my   id  "), &
                    'clean("   my   id  ")')
  call assert_equal(4, len(clean("   my   id  ")), &
                    'len(clean("   my   id  "))')
  call assert_equal("myid", clean("my" // achar(9) // "id"), &
                    'clean("my" // achar(9) // "id")')
  call assert_equal("my-i-d", clean("myID"), &
                    'clean("myID")')
  call assert_equal("c-abc-d", clean("9 cAbcD"), &
                    'clean("9 cAbcD")')

  ! Task 6: Check whether an identifier is clean
  call set_task(6)
  call assert_equal(.true., is_clean("my_id"), 'is_clean("my_id")')
  call assert_equal(.true., is_clean("my-id"), 'is_clean("my-id")')
  call assert_equal(.true., is_clean("abc"), 'is_clean("abc")')
  call assert_equal(.true., is_clean(""), 'is_clean("")')
  call assert_equal(.false., is_clean("myId"), 'is_clean("myId")')
  call assert_equal(.false., is_clean("my id"), 'is_clean("my id")')
  call assert_equal(.false., is_clean("my_id "), 'is_clean("my_id "), with a blank at the end')
  call assert_equal(.false., is_clean("id9"), 'is_clean("id9")')
  call assert_equal(.false., is_clean("what?"), 'is_clean("what?")')

  call test_report()

end program squeaky_clean_test_main
