! These tests are auto-generated with test data from:
! https://github.com/exercism/problem-specifications/blob/main/exercises/matching-brackets/canonical-data.json
! File last updated on 2026-12-28T17:50:23+00:00

program matching_brackets_test_main
  use TesterMain
  use matching_brackets

  implicit none

  ! Test 1: paired square brackets
  call assert_equal(.true., &
    isPaired("[]"), &
    "paired square brackets")

  ! Test 2: empty string
  call assert_equal(.true., &
    isPaired(""), &
    "empty string")

  ! Test 3: unpaired brackets
  call assert_equal(.false., &
    isPaired("[["), &
    "unpaired brackets")

  ! Test 4: wrong ordered brackets
  call assert_equal(.false., &
    isPaired("}{"), &
    "wrong ordered brackets")

  ! Test 5: wrong closing bracket
  call assert_equal(.false., &
    isPaired("{]"), &
    "wrong closing bracket")

  ! Test 6: paired with whitespace
  call assert_equal(.true., &
    isPaired("{ }"), &
    "paired with whitespace")

  ! Test 7: partially paired brackets
  call assert_equal(.false., &
    isPaired("{[])"), &
    "partially paired brackets")

  ! Test 8: simple nested brackets
  call assert_equal(.true., &
    isPaired("{[]}"), &
    "simple nested brackets")

  ! Test 9: several paired brackets
  call assert_equal(.true., &
    isPaired("{}[]"), &
    "several paired brackets")

  ! Test 10: paired and nested brackets
  call assert_equal(.true., &
    isPaired("([{}({}[])])"), &
    "paired and nested brackets")

  ! Test 11: unopened closing brackets
  call assert_equal(.false., &
    isPaired("{[)][]}"), &
    "unopened closing brackets")

  ! Test 12: unpaired and nested brackets
  call assert_equal(.false., &
    isPaired("([{])"), &
    "unpaired and nested brackets")

  ! Test 13: paired and wrong nested brackets
  call assert_equal(.false., &
    isPaired("[({]})"), &
    "paired and wrong nested brackets")

  ! Test 14: paired and wrong nested brackets but innermost are correct
  call assert_equal(.false., &
    isPaired("[({}])"), &
    "paired and wrong nested brackets but innermost are correct")

  ! Test 15: paired and incomplete brackets
  call assert_equal(.false., &
    isPaired("{}["), &
    "paired and incomplete brackets")

  ! Test 16: too many closing brackets
  call assert_equal(.false., &
    isPaired("[]]"), &
    "too many closing brackets")

  ! Test 17: early unexpected brackets
  call assert_equal(.false., &
    isPaired(")()"), &
    "early unexpected brackets")

  ! Test 18: early mismatched brackets
  call assert_equal(.false., &
    isPaired("{)()"), &
    "early mismatched brackets")

  ! Test 19: math expression
  call assert_equal(.true., &
    isPaired("(((185 + 223.85) * 15) - 543)/2"), &
    "math expression")

  ! Test 20: complex latex expression
  call assert_equal(.true., &
    isPaired("\left(\begin{array}{cc} \frac{1}{3} & x\\ \mathrm{e}^{x} &... x^2 \end{array}\right)"), &
    "complex latex expression")

  call test_report()

end program
