program log_levels_test_main
  use TesterMain
  use log_levels
  implicit none

  ! Task 1: Get the message from a log line
  call set_task(1)
  call assert_equal("Invalid operation", message("[ERROR]: Invalid operation"), &
                    'message("[ERROR]: Invalid operation")')
  call assert_equal("Disk almost full", message("[WARNING]:   Disk almost full  "), &
                    'message("[WARNING]:   Disk almost full  ")')
  call assert_equal("Stack overflow", message("[ERROR]: Stack overflow"), &
                    'message("[ERROR]: Stack overflow")')
  call assert_equal("Disk almost full", message("[WARNING]: Disk almost full"), &
                    'message("[WARNING]: Disk almost full")')
  call assert_equal("File moved", message("[INFO]: File moved"), &
                    'message("[INFO]: File moved")')
  call assert_equal("Time taken: 3 seconds", message("[INFO]: Time taken: 3 seconds"), &
                    'message("[INFO]: Time taken: 3 seconds")')
  call assert_equal("Timezone not set", message("[WARNING]:   Timezone not set  "), &
                    'message("[WARNING]:   Timezone not set  ")')
  call assert_equal(14, len(message("[ERROR]: Stack overflow")), &
                    'len(message("[ERROR]: Stack overflow"))')
  call assert_equal(16, len(message("[WARNING]:   Timezone not set  ")), &
                    'len(message("[WARNING]:   Timezone not set  "))')

  ! Task 2: Get the log level from a log line
  call set_task(2)
  call assert_equal("ERROR", log_level("[ERROR]: Invalid operation"), &
                    'log_level("[ERROR]: Invalid operation")')
  call assert_equal("ERROR", log_level("[ERROR]: Disk full"), &
                    'log_level("[ERROR]: Disk full")')
  call assert_equal("WARNING", log_level("[WARNING]: Unsafe password"), &
                    'log_level("[WARNING]: Unsafe password")')
  call assert_equal("INFO", log_level("[INFO]: Timezone changed"), &
                    'log_level("[INFO]: Timezone changed")')
  call assert_equal(4, len(log_level("[INFO]: Timezone changed")), &
                    'len(log_level("[INFO]: Timezone changed"))')

  ! Task 3: Reformat a log line
  call set_task(3)
  call assert_equal("Operation completed (INFO)", reformat("[INFO]: Operation completed"), &
                    'reformat("[INFO]: Operation completed")')
  call assert_equal("Decreased performance (WARNING)", reformat("[WARNING]: Decreased performance"), &
                    'reformat("[WARNING]: Decreased performance")')
  call assert_equal("Disk defragmented (INFO)", reformat("[INFO]: Disk defragmented"), &
                    'reformat("[INFO]: Disk defragmented")')
  call assert_equal("Corrupt disk (ERROR)", reformat("[ERROR]:   Corrupt disk   "), &
                    'reformat("[ERROR]:   Corrupt disk   ")')
  call assert_equal(20, len(reformat("[ERROR]:   Corrupt disk   ")), &
                    'len(reformat("[ERROR]:   Corrupt disk   "))')

  call test_report()

end program log_levels_test_main
