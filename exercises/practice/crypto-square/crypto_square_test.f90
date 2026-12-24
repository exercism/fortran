! These tests are auto-generated with test data from:
! https://github.com/exercism/problem-specifications/blob/main/exercises/crypto-square/canonical-data.json
! File last updated on 2026-12-24T15:39:44+00:00

program crypto_square_test_main
  use TesterMain
  use crypto_square

  implicit none

  ! Test 1: empty plaintext results in an empty ciphertext
  call assert_equal("", &
    ciphertext(""), &
    "empty plaintext results in an empty ciphertext")

  ! Test 2: normalization results in empty plaintext
  call assert_equal("", &
    ciphertext("... --- ..."), &
    "normalization results in empty plaintext")

  ! Test 3: Lowercase
  call assert_equal("a", &
    ciphertext("A"), &
    "Lowercase")

  ! Test 4: Remove spaces
  call assert_equal("b", &
    ciphertext("  b "), &
    "Remove spaces")

  ! Test 5: Remove punctuation
  call assert_equal("1", &
    ciphertext("@1,%!"), &
    "Remove punctuation")

  ! Test 6: 9 character plaintext results in 3 chunks of 3 characters
  call assert_equal("tsf hiu isn", &
    ciphertext("This is fun!"), &
    "9 character plaintext results in 3 chunks of 3 characters")

  ! Test 7: 8 character plaintext results in 3 chunks, the last one with a trailing space
  call assert_equal("clu hlt io ", &
    ciphertext("Chill out."), &
    "8 character plaintext results in 3 chunks, the last one with a trailing space")

  ! Test 8: 54 character plaintext results in 8 chunks, the last two with trailing spaces
  call assert_equal("imtgdvs fearwer mayoogo anouuio ntnnlvt wttddes aohghn  sseoau ", &
    ciphertext("If man was meant to stay on the ground, god would have given us roots."), &
    "54 character plaintext results in 8 chunks, the last two with trailing spaces")

  call test_report()

end program
