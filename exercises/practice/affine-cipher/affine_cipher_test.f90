! These tests are auto-generated with test data from:
! https://github.com/exercism/problem-specifications/blob/main/exercises/affine-cipher/canonical-data.json
! File last updated on 2026-12-22T18:02:43+00:00

program affine_cipher_test_main
  use TesterMain
  use affine_cipher

  implicit none

  ! Test 1: encode yes
  call assert_equal("xbt", &
    encode("yes", 5, 7), &
    "encode yes")

  ! Test 2: encode no
  call assert_equal("fu", &
    encode("no", 15, 18), &
    "encode no")

  ! Test 3: encode OMG
  call assert_equal("lvz", &
    encode("OMG", 21, 3), &
    "encode OMG")

  ! Test 4: encode O M G
  call assert_equal("hjp", &
    encode("O M G", 25, 47), &
    "encode O M G")

  ! Test 5: encode mindblowingly
  call assert_equal("rzcwa gnxzc dgt", &
    encode("mindblowingly", 11, 15), &
    "encode mindblowingly")

  ! Test 6: encode numbers
  call assert_equal("jqgjc rw123 jqgjc rw", &
    encode("Testing,1 2 3, testing.", 3, 4), &
    "encode numbers")

  ! Test 7: encode deep thought
  call assert_equal("iynia fdqfb ifje", &
    encode("Truth is fiction.", 5, 17), &
    "encode deep thought")

  ! Test 8: encode all the letters
  call assert_equal("swxtj npvyk lruol iejdc blaxk swxmh qzglf", &
    encode("The quick brown fox jumps over the lazy dog.", 17, 33), &
    "encode all the letters")

  ! Test 9: encode with a not coprime to m
  call assert_equal("a and m must be coprime.", &
    encode("This is a test.", 6, 17), &
    "encode with a not coprime to m")

  ! Test 10: decode exercism
  call assert_equal("exercism", &
    decode("tytgn fjr", 3, 7), &
    "decode exercism")

  ! Test 11: decode a sentence
  call assert_equal("anobstacleisoftenasteppingstone", &
    decode("qdwju nqcro muwhn odqun oppmd aunwd o", 19, 16), &
    "decode a sentence")

  ! Test 12: decode numbers
  call assert_equal("testing123testing", &
    decode("odpoz ub123 odpoz ub", 25, 7), &
    "decode numbers")

  ! Test 13: decode all the letters
  call assert_equal("thequickbrownfoxjumpsoverthelazydog", &
    decode("swxtj npvyk lruol iejdc blaxk swxmh qzglf", 17, 33), &
    "decode all the letters")

  ! Test 14: decode with no spaces in input
  call assert_equal("thequickbrownfoxjumpsoverthelazydog", &
    decode("swxtjnpvyklruoliejdcblaxkswxmhqzglf", 17, 33), &
    "decode with no spaces in input")

  ! Test 15: decode with too many spaces
  call assert_equal("jollygreengiant", &
    decode("vszzm    cly   yd cg    qdp", 15, 16), &
    "decode with too many spaces")

  ! Test 16: decode with a not coprime to m
  call assert_equal("a and m must be coprime.", &
    decode("Test", 13, 5), &
    "decode with a not coprime to m")

  call test_report()

end program
