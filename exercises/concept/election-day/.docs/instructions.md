# Instructions

A local school near you has a very active students' association.
The association is run by a president, and every two years the students elect a new one.

For this year's election, the school wants a new digital system to count the votes, and it needs your help to build it.
The system keeps track of votes through pointers, so that different parts of it can share the same counts.

The file `election_day.f90` already declares the procedures, and a type for the results:

```fortran
type :: election_result
  character(len=:), allocatable :: name
  integer :: votes
end type election_result
```

## 1. Create a vote counter

A vote counter keeps track of the votes of one candidate.

Complete the `new_vote_counter` function, which takes an `integer`, `initial_votes`, and returns a pointer to a new `integer` that holds that number of votes.
Each call must create a new counter, with a target of its own.

```fortran
integer, pointer :: counter => null()

counter => new_vote_counter(2)
counter
! => 2
```

## 2. Get the number of votes from a counter

Complete the `vote_count` function, which takes a counter, `counter`, an `integer` pointer, and returns the number of votes in the counter, an `integer`.
A counter that does not refer to anything has no votes, so the function returns `0` for it.

```fortran
integer, target :: votes
integer, pointer :: counter => null()

vote_count(counter)
! => 0
votes = 3
counter => votes
vote_count(counter)
! => 3
```

## 3. Increment the votes of a counter

It is finally time to count the votes.

Complete the `increment_vote_count` subroutine, which takes a counter, `counter`, an `integer` pointer, and an `integer`, `increment`, and adds `increment` to the votes in the counter.
The counter always refers to something.

```fortran
votes = 3
counter => votes
call increment_vote_count(counter, 2)
votes
! => 5
```

## 4. Create an election result

With all the votes counted, each candidate's name needs to go with their votes.

Complete the `new_election_result` function, which takes a string, `name`, and an `integer`, `votes`, and returns a pointer to a new `election_result` with that name and those votes.

```fortran
type(election_result), pointer :: election => null()

election => new_election_result("Peter", 3)
election%name
! => "Peter"
election%votes
! => 3
```

## 5. Announce the results

The new president is announced on the school's digital message boards.
The message shows the name of the candidate and their votes, in the format `<name> (<votes>)`, such as `"Peter (51)"`.

Complete the `display_result` function, which takes a pointer to an `election_result`, `election`, and returns the message, a string with no blanks at the end.

```fortran
election => new_election_result("Peter", 51)
display_result(election)
! => "Peter (51)"
```

## 6. Swap the counters

During the recount, it turns out that two counters were mixed up: the counter labelled with one candidate's name refers to the other candidate's votes.

Complete the `swap_counters` subroutine, which takes two counters, `first` and `second`, both `integer` pointers, and swaps what they refer to.
The votes themselves must not change: only the counters move.
Either counter may refer to nothing.

```fortran
integer, target :: votes_for_mary, votes_for_john
integer, pointer :: mary => null(), john => null()

votes_for_mary = 10
votes_for_john = 51
mary => votes_for_john
john => votes_for_mary
call swap_counters(mary, john)
mary
! => 10
associated(mary, votes_for_mary)
! => .true.
```
