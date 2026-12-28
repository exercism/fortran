! These tests are auto-generated with test data from:
! https://github.com/exercism/problem-specifications/blob/main/exercises/simple-cipher/canonical-data.json
! File last updated on 2026-12-28T16:45:56+00:00

program simple_cipher_test_main
  use TesterMain
  use simple_cipher

  implicit none

  character(len=:), allocatable :: key
  character(len=10) :: key_start ! As long as the plaintext in the random key tests

  key = random_key()
  key_start = key

  ! Test 1: Random key cipher: Can encode
  call assert_equal(key_start, &
    encode("aaaaaaaaaa", key), &
    "Random key cipher: Can encode")

  ! Test 2: Random key cipher: Can decode
  call assert_equal("aaaaaaaaaa", &
    decode(key_start, key), &
    "Random key cipher: Can decode")

  ! Test 3: Random key cipher: Is reversible
  call assert_equal("abcdefghij", &
    decode(encode("abcdefghij", key), key), &
    "Random key cipher: Is reversible")

  ! Test 4: Random key cipher: Key is made only of lowercase letters
  call assert_equal(.true., &
    len(key) > 0 .and. verify(key, "abcdefghijklmnopqrstuvwxyz") == 0, &
    "Random key cipher: Key is made only of lowercase letters")

  ! Test 5: Substitution cipher: Can encode
  call assert_equal("abcdefghij", &
    encode("aaaaaaaaaa", "abcdefghij"), &
    "Substitution cipher: Can encode")

  ! Test 6: Substitution cipher: Can decode
  call assert_equal("aaaaaaaaaa", &
    decode("abcdefghij", "abcdefghij"), &
    "Substitution cipher: Can decode")

  ! Test 7: Substitution cipher: Is reversible
  call assert_equal("abcdefghij", &
    decode(encode("abcdefghij", "abcdefghij"), "abcdefghij"), &
    "Substitution cipher: Is reversible")

  ! Test 8: Substitution cipher: Can double shift encode
  call assert_equal("qayaeaagaciai", &
    encode("iamapandabear", "iamapandabear"), &
    "Substitution cipher: Can double shift encode")

  ! Test 9: Substitution cipher: Can wrap on encode
  call assert_equal("zabcdefghi", &
    encode("zzzzzzzzzz", "abcdefghij"), &
    "Substitution cipher: Can wrap on encode")

  ! Test 10: Substitution cipher: Can wrap on decode
  call assert_equal("zzzzzzzzzz", &
    decode("zabcdefghi", "abcdefghij"), &
    "Substitution cipher: Can wrap on decode")

  ! Test 11: Substitution cipher: Can encode messages longer than the key
  call assert_equal("iboaqcnecbfcr", &
    encode("iamapandabear", "abc"), &
    "Substitution cipher: Can encode messages longer than the key")

  ! Test 12: Substitution cipher: Can decode messages longer than the key
  call assert_equal("iamapandabear", &
    decode("iboaqcnecbfcr", "abc"), &
    "Substitution cipher: Can decode messages longer than the key")

  ! Test 13: Random key cipher: Key has at least 100 letters
  call assert_equal(.true., &
    len(key) >= 100, &
    "Random key cipher: Key has at least 100 letters")

  call test_report()

end program
