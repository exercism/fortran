# Instructions

In this exercise you are going to write some more code to help you prepare and cook a brilliant lasagna from your favorite cookbook.

You have four tasks.
The first is about how long the preparation will take, and the other three about the ingredients.

A lasagna is made of layers.
In this exercise, the layers are an array of strings, such as `"sauce"`, `"noodles"`, `"meat"` and `"mozzarella"`, which all have the same length.
Lists of ingredients are arrays of strings too.

The file `lasagna_master.f90` already declares one function and three subroutines, with all their arguments.
Replace each placeholder with your own code.

## 1. Estimate the preparation time

You have already planned the layers of your next lasagna, and now you want to know how long it will take to prepare them.

Complete the `preparation_time` function.
It takes the `layers`, an array of strings, and `minutes_per_layer`, an `integer`, the average time to prepare one layer.
It returns the total preparation time in minutes, as an `integer`:

```fortran
preparation_time([character(len=10) :: "sauce", "noodles", "sauce", "meat", "mozzarella", "noodles"], 3)
! => 18
```

## 2. Compute the amounts of noodles and sauce needed

You also want to make sure that you have enough noodles and sauce.
Each noodle layer needs 50 grams of noodles, and each sauce layer needs 0.2 liters of sauce.

Complete the `quantities` subroutine.
It takes the `layers`, and passes back two results:

- `noodles`, an `integer`: the grams of noodles needed;
- `sauce`, a `double precision`: the liters of sauce needed.

```fortran
integer :: noodles
double precision :: sauce

call quantities([character(len=10) :: "sauce", "noodles", "sauce", "meat", "mozzarella", "noodles"], &
                noodles, sauce)
! noodles => 100
! sauce => 0.4d0
```

## 3. Add the secret ingredient

A while ago you visited a friend and ate a lasagna there.
It was amazing, and had something special about it.
Your friend sent you the list of ingredients, and told you that the last item on the list is the "secret ingredient" that made the meal so special.
Now you want to add that secret ingredient to your own recipe.

Complete the `add_secret_ingredient` subroutine.
It takes two arrays of strings: `friends_list`, your friend's list of ingredients, and `my_list`, your own.
The last item of your list is always `"?"`.
Replace it with the last item of your friend's list, and leave the rest of your list as it was.
Your friend's list must not change.

```fortran
character(len=13) :: my_list(5)

my_list = [character(len=13) :: "noodles", "meat", "sauce", "mozzarella", "?"]
call add_secret_ingredient([character(len=13) :: "noodles", "sauce", "mozzarella", "kampot pepper"], &
                           my_list)
! my_list => ["noodles", "meat", "sauce", "mozzarella", "kampot pepper"], each padded to 13 characters
```

## 4. Scale the recipe

The amounts in your cookbook make only enough lasagna for two portions.
Next time you want to cook for more people, so you need the amounts for a different number of portions.

Complete the `scale_recipe` subroutine.
It takes:

- `amounts`, an array of `double precision` amounts for two portions;
- `portions`, an `integer`, the number of portions you want to cook;
- `scaled`, an array of `double precision`, with the same size as `amounts`, to fill with the amounts for that number of portions.

You want to keep the original recipe, so `amounts` must not change.

```fortran
double precision :: scaled(3)

call scale_recipe([1.2d0, 3.6d0, 10.5d0], 4, scaled)
! scaled => [2.4d0, 7.2d0, 21.0d0]
```
