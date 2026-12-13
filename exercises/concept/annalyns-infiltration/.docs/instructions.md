# Instructions

In this exercise, you will write some logic for a video game that a friend is developing.
The game's main character is Annalyn, a brave girl with a fierce and loyal pet dog.
Unfortunately, disaster strikes: her best friend is kidnapped while searching for berries in the forest.
Annalyn will try to find and free her friend, and may take her dog with her on this quest.

Annalyn eventually finds the camp where her friend is imprisoned, and it turns out that there are two kidnappers: a mighty knight and a cunning archer.

The player is offered some options for what to do next.
For each of the four options, you will complete a function that tells the game whether to show that option.
Each function takes `logical` arguments, saying who is awake, and returns a `logical` result: `.true.` to show the option, and `.false.` to hide it.

The file `annalyns_infiltration.f90` already declares all four functions, but each one returns `.false.`.
Replace each placeholder with your own code.

## 1. Check if the fast attack option should be shown

If the knight is asleep, Annalyn can make a quick attack on the camp before he can wake up properly and put his armor on.

Complete the `can_do_fast_attack` function, which takes one argument: whether the knight is awake.
It returns `.true.` if a fast attack is possible, and `.false.` otherwise.

```fortran
can_do_fast_attack(.true.)
! => .false.

can_do_fast_attack(.false.)
! => .true.
```

## 2. Check if the spy option should be shown

The group can be spied on if at least one of them is awake.
Otherwise, spying is a waste of time.

Complete the `can_spy` function, which takes three arguments: whether the knight, the archer and the prisoner, in that order, are awake.
It returns `.true.` if spying is possible, and `.false.` otherwise.

```fortran
can_spy(.false., .true., .false.)
! => .true.
```

## 3. Check if the signal prisoner option should be shown

The prisoner can be signaled with bird sounds if she is awake and the archer is asleep.
If the archer is awake, she cannot safely be signaled, because the archer is also trained in bird signaling.

Complete the `can_signal_prisoner` function, which takes two arguments: whether the archer and the prisoner, in that order, are awake.
It returns `.true.` if signaling the prisoner is possible, and `.false.` otherwise.

```fortran
can_signal_prisoner(.false., .true.)
! => .true.
```

## 4. Check if the free prisoner option should be shown

Annalyn can try sneaking into the camp to free her friend.
This is risky, and can succeed in only two ways:

- If Annalyn has her dog with her, she can rescue the prisoner if the archer is asleep.
  The knight is scared of the dog, and the archer will not have time to get ready before Annalyn and her friend escape.
- If Annalyn does not have her dog, then she and the prisoner must be very sneaky!
  Annalyn can free the prisoner if the prisoner is awake and the knight and the archer are both asleep.
  A sleeping prisoner cannot be rescued: she would be startled by Annalyn's sudden appearance, and wake up the knight and the archer.

Complete the `can_free_prisoner` function, which takes four arguments.
The first three say whether the knight, the archer and the prisoner, in that order, are awake.
The fourth says whether Annalyn's dog is with her.
It returns `.true.` if freeing the prisoner is possible, and `.false.` otherwise.

```fortran
can_free_prisoner(.false., .true., .false., .false.)
! => .false.

can_free_prisoner(.true., .false., .false., .true.)
! => .true.
```
