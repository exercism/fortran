program secrets_test_main
  use TesterMain
  use secrets
  implicit none

  ! Task 1: Shift back the bits
  call set_task(1)
  call assert_equal(int(b'0010'), shift_back(int(b'1001'), 2), "1001 shifted back by 2 is 0010")
  call assert_equal(int(b'11011'), shift_back(int(b'11011'), 0), "a shift of 0 changes nothing")
  call assert_equal(int(b'1'), shift_back(int(b'1000000'), 6), "1000000 shifted back by 6 is 1")
  call assert_equal(0, shift_back(int(b'111'), 3), "every bit can be shifted out")
  call assert_equal(int(b'1111'), shift_back(-1, 28), "zeros come in from the left, even for a negative value")

  ! Task 2: Set some bits
  call set_task(2)
  call assert_equal(int(b'0111'), set_bits(int(b'0110'), int(b'0101')), "setting 0101 in 0110 gives 0111")
  call assert_equal(int(b'10101'), set_bits(int(b'10101'), 0), "an empty mask changes nothing")
  call assert_equal(int(b'1111'), set_bits(0, int(b'1111')), "setting bits in 0 gives the mask")
  call assert_equal(int(b'11011'), set_bits(int(b'11011'), int(b'01010')), "setting bits that are already 1 changes nothing")

  ! Task 3: Flip specific bits
  call set_task(3)
  call assert_equal(int(b'1001'), flip_bits(int(b'1100'), int(b'0101')), "flipping 0101 in 1100 gives 1001")
  call assert_equal(int(b'10101'), flip_bits(int(b'10101'), 0), "an empty mask flips nothing")
  call assert_equal(0, flip_bits(int(b'1111'), int(b'1111')), "flipping every 1 gives 0")
  call assert_equal(int(b'1111'), flip_bits(0, int(b'1111')), "flipping bits in 0 gives the mask")

  ! Task 4: Clear specific bits
  call set_task(4)
  call assert_equal(int(b'0010'), clear_bits(int(b'0110'), int(b'0101')), "clearing 0101 in 0110 gives 0010")
  call assert_equal(int(b'10101'), clear_bits(int(b'10101'), 0), "an empty mask clears nothing")
  call assert_equal(0, clear_bits(int(b'1111'), int(b'1111')), "clearing every 1 gives 0")
  call assert_equal(int(b'10001'), clear_bits(int(b'10001'), int(b'01110')), "clearing bits that are already 0 changes nothing")
  call assert_equal(0, clear_bits(int(b'1011'), -1), "a mask of all 1 bits clears everything")

  ! Task 5: Check a single bit
  call set_task(5)
  call assert_equal(.true., is_bit_set(int(b'0110'), 1), "bit 1 of 0110 is set")
  call assert_equal(.false., is_bit_set(int(b'0110'), 0), "bit 0 of 0110 is not set")
  call assert_equal(.true., is_bit_set(int(b'1'), 0), "bit 0 of 1 is set")
  call assert_equal(.true., is_bit_set(int(b'1000000000'), 9), "bit 9 of 1000000000 is set")
  call assert_equal(.false., is_bit_set(0, 5), "no bit of 0 is set")
  call assert_equal(.true., is_bit_set(-1, 31), "bit 31, the leftmost, of a negative value is set")

  ! Task 6: Count the set bits
  call set_task(6)
  call assert_equal(0, count_set_bits(0), "0 has no bits set")
  call assert_equal(1, count_set_bits(int(b'1000')), "1000 has 1 bit set")
  call assert_equal(3, count_set_bits(int(b'1011')), "1011 has 3 bits set")
  call assert_equal(8, count_set_bits(int(b'11111111')), "11111111 has 8 bits set")
  call assert_equal(32, count_set_bits(-1), "-1 has all 32 bits set")

  call test_report()

end program secrets_test_main
