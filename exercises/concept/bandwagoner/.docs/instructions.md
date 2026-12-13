# Instructions

In this exercise, you are a big sports fan, and you have just discovered a passion for NBA basketball.
Being new to NBA basketball, you are doing a deep dive into NBA history, keeping track of teams, their coaches, and their wins and losses.

As you do not yet have a favorite team, you will also write an algorithm to decide whether to root for a particular team.

The file `bandwagoner.f90` declares three empty types, `coach`, `stats` and `team`, and the procedures that use them.
Once a type has components, the placeholder in its `create_` function, such as `coach()`, no longer compiles.
So add the components of each type in its own task, and replace that placeholder at the same time.

## 1. Define the coach

Add two components to the `coach` type:

- `name`, the coach's name, a string;
- `former_player`, whether the coach was a player, a `logical`.

Then complete two functions:

- `create_coach` takes the `name`, a string, and `former_player`, a `logical`, and returns a `coach`;
- `describe_coach` takes a `coach`, and returns a string: the coach's name, followed by `" (former player)"` if the coach was a player.

The description must not have any blanks at the end.

```fortran
describe_coach(create_coach("Larry Bird", .true.))
! => "Larry Bird (former player)"

describe_coach(create_coach("Erik Spoelstra", .false.))
! => "Erik Spoelstra"
```

## 2. Define the stats

Add two components to the `stats` type:

- `wins`, the number of games won, an `integer`;
- `losses`, the number of games lost, an `integer`.

Then complete two functions:

- `create_stats` takes the number of `wins` and the number of `losses`, both `integer`, and returns a `stats`;
- `win_percentage` takes a `stats`, and returns the percentage of the games that the team won, a `double precision` value.

Every team has played at least one game.

```fortran
win_percentage(create_stats(60, 20))
! => 75.0d0
```

## 3. Define the team

Add three components to the `team` type:

- `name`, the team's name, a string;
- `head_coach`, the team's coach, a `coach`;
- `season`, the team's stats, a `stats`.

Then complete two functions:

- `create_team` takes the `name`, a string, the `head_coach`, a `coach`, and the `season`, a `stats`, and returns a `team`;
- `describe_team` takes a `team`, and returns a string: the team's name, then `", coached by "`, then the description of its coach from task 1.

```fortran
describe_team(create_team("Indiana Pacers", create_coach("Larry Bird", .true.), create_stats(58, 24)))
! => "Indiana Pacers, coached by Larry Bird (former player)"
```

## 4. Replace the coach

NBA owners are impatient, and you have found that bad results often lead to the coach being replaced.

Complete the `replace_coach` subroutine.
It takes a `team`, `club`, and a `coach`, `new_coach`, and changes the team's coach to the new coach.
The team's name and stats do not change.

```fortran
type(team) :: club

club = create_team("Indiana Pacers", create_coach("Larry Bird", .true.), create_stats(58, 24))
call replace_coach(club, create_coach("Isiah Thomas", .true.))

describe_team(club)
! => "Indiana Pacers, coached by Isiah Thomas (former player)"
```

## 5. Check for the same team

While digging into the stats, you keep lists of teams, and sometimes the same team appears twice.

Complete the `is_same_team` function.
It takes two `team` values, `first` and `second`, and returns `.true.` if every component of the two is the same, including those of their coaches and stats, and `.false.` otherwise.

```fortran
type(team) :: pacers, lakers

pacers = create_team("Indiana Pacers", create_coach("Larry Bird", .true.), create_stats(58, 24))
lakers = create_team("LA Lakers", create_coach("Del Harris", .false.), create_stats(61, 21))

is_same_team(pacers, lakers)
! => .false.
```

## 6. Check if you should root for a team

Having looked at many teams and games, you have come up with an algorithm.
You root for a team if any of these is true:

- the coach's name is `"Gregg Popovich"`;
- the coach was a former player;
- the team's name is `"Chicago Bulls"`;
- the team has won 60 or more games;
- the team has lost more games than it has won.

Complete the `root_for_team` function.
It takes a `team`, `club`, and returns `.true.` if you should root for it, and `.false.` otherwise.

```fortran
root_for_team(create_team("San Antonio Spurs", create_coach("Gregg Popovich", .false.), create_stats(56, 26)))
! => .true.
```
