# Instructions

Once there was an eccentric programmer living in a strange house with barred windows.
One day they accepted a job from an online job board to build a party robot.
The robot is supposed to greet people and help them to their seats.
The first edition was very technical and showed the programmer's lack of human interaction.
Some of that also made it into the next edition.

The file `party_robot.f90` already declares all four functions, but each one returns an empty string or `-1`.
Replace each placeholder with your own code.

All the names and directions in this exercise use only ASCII characters, and have no blanks at either end.
Every message the robot returns must have no blanks at the end either.

## 1. Welcome a new guest to the party

Complete the `welcome` function.
It takes a `character(len=*)` argument, `name`, and returns a welcome message:

```fortran
welcome("Christiane")
! => "Welcome to my party, Christiane!"
```

## 2. Welcome a new guest whose birthday is today

Complete the `happy_birthday` function.
It takes the guest's `name`, a `character(len=*)`, and their `age`, an `integer`, and returns a birthday message.
Unfortunately the programmer is a bit of a show-off, so the robot has to demonstrate its knowledge of every guest's birthday.

```fortran
happy_birthday("Frank", 58)
! => "Happy birthday Frank! You are now 58 years old!"
```

## 3. Give directions

Complete the `assign_table` function, which gives a guest directions to their seat.
It takes five arguments:

- `name`, a `character(len=*)`: the name of the new guest;
- `table`, an `integer`: the table number, from `1` to `999`;
- `neighbor`, a `character(len=*)`: the name of the guest who will sit next to them;
- `direction`, a `character(len=*)`: where to find the table;
- `distance`, a `double precision`: the distance to the table in meters, at least `1.0d0`.

It returns three sentences, which are shown here on three lines, but which the function joins into one line, separated by single blanks:

```text
Welcome to my party, <name>!
You have been assigned to table <table>. Your table is <direction>, exactly <distance> meters from here.
You will be sitting next to <neighbor>.
```

The first sentence is the welcome message from task 1.
The table number always has 3 digits, and the distance is rounded to 1 digit after the decimal point.

```fortran
assign_table("Christiane", 27, "Frank", "on the left", 23.7834298d0)
! => "Welcome to my party, Christiane! You have been assigned to table 027. Your table is on the left, exactly 23.8 meters from here. You will be sitting next to Frank."
```

A table number with fewer than 3 digits gets zeros at the start: table `3` is `003`.

## 4. Read the table number from an invitation

Some guests bring an invitation card, with their table number written on it.
The robot reads the card as a string, which may have blanks around the number, and may start with zeros, such as `" 7"` or `"027"`.

Complete the `table_number` function.
It takes the text of the card, `card`, a `character(len=*)`, and returns the table number as an `integer`:

```fortran
table_number("027")
! => 27
```
