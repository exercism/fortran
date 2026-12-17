# Fortran Track Learning Path Roadmap

This document is the plan for the Fortran track's concepts and concept exercises.
It lists every planned concept in syllabus order, with what it teaches and which exercise teaches it.
It is a working document for maintainers, and is not shown on the Exercism website.

It was planned and built with Claude Code skills: `syllabus-design` writes and updates it, and `add-concept` and `add-concept-exercise` read it.

## Design principles

- **One concept per exercise**: each concept is taught by exactly one concept exercise, and each exercise teaches exactly one concept.
- **Prerequisites form a graph**: every concept except `basics` has one or more prerequisites, and each exercise must be solvable with its own concept plus those up its prerequisite chain.
- **Standard Fortran 2008**: everything must compile with `gfortran -std=f2008`, with no GNU extensions and no libraries.
- **Reuse existing Exercism stories** where they fit, and invent new stories only where none does.
- **Docs-only concepts**: a concept with no suitable exercise can be written without one, as reference docs to link to.
  Its **Concept Exercise** line says "None: docs only".
  No exercise can list it as a prerequisite, since no exercise teaches it, so its **Prerequisites** only suggest a reading order.

## Open questions

- **`conditionals` versus `numbers` (decided, 2026-12-11)**: the syllabus starts in a single line, `basics`, `booleans`, `numbers`, then `conditionals`, so that `cars-assemble` can use real arithmetic.
  The `numbers` exercise cannot use any branching.
- **Derived types in stubs (decided, 2026-12-11)**: the stub of `bandwagoner` contains an empty type for the student to fill in, since a missing type is a compile error, which fails every test.
  Its tests therefore go through the student's procedures, and never read components directly.
- **Stubs for `type-bound-procedures`, `type-extension` and `operator-overloading`**: a test that calls `alien%hit()`, or adds two amounts with `+`, does not compile unless the stub already declares the binding or the operator.
  But writing those declarations is much of what these concepts teach.
  - `type-bound-procedures` (decided, 2026-12-13): the stub declares the type with its `contains` section and every binding, and each procedure with its passed-object `class` argument and intents.
    The student adds the components, `private` ones included, and writes the bodies; the concept's docs teach writing bindings.
  - `type-extension` (decided, 2026-12-13): the stub declares the types with `extends`, the base type's bindings, and any binding with a new name, which the tests need to compile.
    The student writes the overriding bindings and their procedures, which the tests do not need in order to compile: without an override, a test calls the inherited procedure and fails.
    The base type is `abstract`, with a `deferred` binding: the stub gives its `abstract interface` and the overrides that the deferred binding requires, and the concept's introduction explains how to read them, since `abstract interface` belongs to `procedure-arguments`, which is not a prerequisite.
  - `operator-overloading` (decided, 2026-12-14): the stub declares the complete type, every `interface operator(...)` and `interface assignment(=)` block, and each procedure's signature with its intents.
    The student writes the bodies; the concept's docs teach writing the interface blocks.
- **Untested syntax in stubs (decided, 2026-12-15)**: in `elemental-procedures`, `type-bound-procedures` and `operator-overloading`, the stub must declare the new syntax that the tests use, so students hardly wrote any.
  Each exercise now ends with a task that asks for a piece of it from scratch: an elemental function, a binding and an operator.
  The tests call only an ordinary procedure, declared in the stub, which uses that piece, so the stub still compiles.
  The tests cannot check that the new syntax is used, so the instructions say so, and ask for it.
- **`procedure-arguments` (decided, 2026-12-14)**: docs only, without Cheese Club, whose tasks Fortran solves more naturally with array masks than with procedure arguments.
  An exercise could be added later, with a new numerical story; nothing else in the syllabus depends on it.
- **Features from outside a concept's prerequisite chain (decided, 2026-12-14)**: when a concept or its exercise needs only a little of a concept that is not a prerequisite, its introduction explains that part in a sentence or two, rather than adding a prerequisite.
  Examples: `kind(1d0)` in `complex-numbers` (which comes before `kinds`), `use, intrinsic` in `kinds` (only Basics' `about.md` teaches `use`), and reading an `abstract interface` in `type-extension`.
  An exercise that needs much more of a concept gets it as a prerequisite instead, as `file-io` got `loops`.

Sorting, sets, dictionaries, dates and regular expressions are left out, since Fortran has little or no built-in support for them.

## Concepts

A ✅ marks a concept whose docs and exercise both exist, or whose docs exist for a docs-only concept.

### `basics` ✅

- **Prerequisites**: None
- **Teaches**: Modules with `contains`, functions with their dummy arguments, `intent(in)` and result, `implicit none`, declaring `integer` variables and `parameter` constants, assignment, `+`, `-` and `*` on integers, calling a function, naming conventions, and `!` comments.
- **Concept Exercise**: *Lasagna* (`lasagna`, existing story, from `julia/lasagna`): compute preparation, remaining and total cooking times with simple functions.
- **Note**: The stub declares every function, since a missing one is a compile error.

### `booleans` ✅

- **Prerequisites**: `basics`
- **Teaches**: The `logical` type, `.true.` and `.false.`, and `.and.`, `.or.`, `.not.`, `.eqv.` and `.neqv.`, with their precedence.
- **Concept Exercise**: *Annalyn's Infiltration* (`annalyns-infiltration`, existing story, from `julia/annalyns-infiltration`): decide which rescue actions are possible from logical flags.
- **Note**: Any placeholder passes some of the tests, since there are only two values.

### `numbers` ✅

- **Prerequisites**: `booleans`
- **Teaches**: `integer`, `real` and `double precision`, and literals such as `1.5d0`; mixed arithmetic and integer division; `**`; `mod` and `modulo`; conversion with `int`, `nint`, `floor`, `ceiling`, `real` and `dble`; `abs`, `min`, `max` and `sqrt`.
- **Concept Exercise**: *Currency Exchange* (`currency-exchange`, existing story, from `julia/currency-exchange`): work out exchanged values, numbers of bills and leftovers.
- **Note**: The exercise must not need `if`, since `conditionals` comes later. Use `double precision`, which the test harness compares sensibly. Other kinds are left to `kinds`.

### `conditionals` ✅

- **Prerequisites**: `numbers`
- **Teaches**: Comparison operators (`==`, `/=`, `<`, `<=`, `>`, `>=`), and `if` as a block with `else if` and `else`, and as a one-line statement.
- **Concept Exercise**: *Cars, Assemble!* (`cars-assemble`, existing story, from `julia/cars-assemble`): compute success rates and production by speed band.

### `strings` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: `character` variables with fixed, assumed (`len=*`) and deferred (`len=:`, `allocatable`) length, blank padding and truncation, `//`, substrings, `len`, `len_trim`, `trim`, `adjustl` and `index`.
- **Concept Exercise**: *Log Levels* (`log-levels`, existing story, from `julia/log-levels`): extract and reformat parts of log lines.
- **Note**: Fortran has no function to change case, so the log level is returned unchanged. `assert_equal` ignores trailing blanks, so test `len` where trimming matters.

### `loops` ✅

- **Prerequisites**: `strings`
- **Teaches**: Counted `do` loops with a step, `do while`, endless `do`, `exit` and `cycle`, and named loops.
- **Concept Exercise**: *Interest is Interesting* (`interest-is-interesting`, existing story, from `csharp/interest-is-interesting`): compute interest, the balance after some years, and the years needed to reach a balance.
- **Note**: Chosen over `julia/mixed-juices`, which needs arrays.

### `characters` ✅

- **Prerequisites**: `loops`
- **Teaches**: Looping over the characters of a string, `iachar` and `achar`, comparing characters, changing case by arithmetic, and `scan` and `verify`.
- **Concept Exercise**: *Squeaky Clean* (`squeaky-clean`, existing story, from `julia/squeaky-clean`): clean up identifiers character by character, and check with `verify` whether one is clean.
- **Note**: Drop the Greek letters, which are outside ASCII.

### `select-case` ✅

- **Prerequisites**: `loops`
- **Teaches**: `select case` on integers, characters and logicals, with lists and ranges of values and `case default`.
- **Concept Exercise**: *Blackjack* (`blackjack`, existing story, from `r/blackjack`): find card values and choose the first move.

### `arrays` ✅

- **Prerequisites**: `loops`
- **Teaches**: Array constructors, 1-based indexing, declaring explicit-shape and assumed-shape arrays, `size`, sections such as `a(2:4)`, looping over an array, functions that return an array, and arrays of strings.
- **Concept Exercise**: *Elyse's Enchantments* (`elyses-enchantments`, existing story, from `julia/elyses-enchantments`): manage a fixed-size stack of cards, returning a changed copy where the Scheme version changes the stack in place.
- **Note**: Follow the Scheme track's adaptation, `scheme/elyses-enchantments`, for fixed-length vectors; inserting and removing cards is left to `allocatable-arrays`.

### `subroutines` ✅

- **Prerequisites**: `arrays`, `select-case`
- **Teaches**: `subroutine` and `call`, `intent(in)`, `intent(out)` and `intent(inout)`, returning several results, changing an argument in place, and when to prefer a function.
- **Concept Exercise**: *Lasagna Master* (`lasagna-master`, existing story, from `go/lasagna-master`): compute quantities, add an ingredient and scale a recipe.
- **Note**: Task 1 is a function, to contrast with three subroutines; Go's default of 2 minutes is left to `optional-arguments`. Task 4 fills an `intent(out)` array that the caller declares, rather than returning a new one.

### `optional-arguments` ✅

- **Prerequisites**: `subroutines`
- **Teaches**: `optional` arguments, `present`, default values, and keyword arguments in calls.
- **Concept Exercise**: *Lilly's Lasagna Leftovers* (`lillys-lasagna-leftovers`, existing story, from `common-lisp/lillys-lasagna-leftovers`): cooking times with optional settings.
- **Note**: The Common Lisp tasks that use rest arguments, or tell `nil` from an absent argument, do not fit Fortran: task 1 gets an optional time per layer instead, and the keyword-or-number task is dropped. Task 4, `share_leftovers`, is new, for an optional `intent(out)` argument.

### `array-operations` ✅

- **Prerequisites**: `subroutines`
- **Teaches**: Whole-array arithmetic and comparison, and `sum`, `product`, `maxval`, `minval`, `maxloc`, `minloc`, `any`, `all` and `count`.
- **Concept Exercise**: *Bird Watcher* (`bird-watcher`, existing story, from `julia/bird-watcher`): summarize daily bird counts without loops, and find the busiest day.
- **Note**: Incrementing today's count returns a new array, although `subroutines` now comes earlier, to practise whole-array arithmetic in a function.

### `allocatable-arrays` ✅

- **Prerequisites**: `array-operations`
- **Teaches**: `allocatable`, `allocate` and `deallocate`, `allocated`, allocatable arguments, reallocation on assignment, growing an array with a constructor such as `[a, x]`, and `move_alloc`.
- **Concept Exercise**: *Magician in Training* (`magician-in-training`, existing story, from `swift/magician-in-training`): insert and remove cards.
- **Note**: Positions are 1-based. Swift's get and set tasks are already in `elyses-enchantments`, so they are dropped; the subroutines change the stack in place; `high_cards` (an allocatable result) and `clear_stack` (`allocated` and `deallocate`) are new. `move_alloc` is in `about.md` only.

### `array-masks` ✅

- **Prerequisites**: `allocatable-arrays`
- **Teaches**: Logical masks, `pack`, `merge`, `where`, `findloc`, and the `mask` argument of `sum`, `count` and others.
- **Concept Exercise**: *Elyse's Analytic Enchantments* (`elyses-analytic-enchantments`, existing story, from `r/elyses-analytic-enchantments`): search, filter, add up and change a stack of cards.

### `multi-dimensional-arrays` ✅

- **Prerequisites**: `allocatable-arrays`
- **Teaches**: Matrices, `reshape`, column-major order, `shape` and `size` with `dim`, row and column sections, reductions along a dimension, `transpose`, and `spread`.
- **Concept Exercise**: *Exercism Matrix* (`exercism-matrix`, existing story, from `julia/exercism-matrix`): build and transform a pixel logo; rendering it as a string is replaced by `transpose`.

### `linear-algebra` ✅

- **Prerequisites**: `multi-dimensional-arrays`
- **Teaches**: `dot_product`, `matmul`, `norm2`, rotation matrices with `sin` and `cos`, and comparing with a tolerance; `transpose` with `matmul` is in `about.md` only.
- **Concept Exercise**: *Robot Revolution* (`robot-revolution`, existing story, from `julia/robot-revolution`): orient and rotate a robot.
- **Note**: The test harness cannot compare real arrays, so the tests compare within a tolerance and pass a logical.

### `elemental-procedures` ✅

- **Prerequisites**: `allocatable-arrays`
- **Teaches**: `pure` and `elemental` functions, what they may not do, and calling them on scalars and on whole arrays.
- **Concept Exercise**: *Coordinate Transformation* (`coordinate-transformation`, existing story, from `r/coordinate-transformation`): scale and translate coordinates.
- **Note**: R's tasks 3 and 4 return closures, which Fortran lacks: task 3 is an elemental function that translates and then scales, and task 4 is a pure `distance` function. In task 5, `wrap_longitudes`, the student writes an elemental function from scratch (see **Open questions**). Avoid the name `scale`, which is an intrinsic function.

### `string-formatting` ✅

- **Prerequisites**: `allocatable-arrays`
- **Teaches**: Writing to a string (an internal `write`), format strings with `a`, `i`, `f` and `x` descriptors, leading zeros (`i3.3`), minimum width (`i0`, `f0.1`), and reading numbers from a string.
- **Concept Exercise**: *Party Robot* (`party-robot`, existing story, from `go/party-robot`): format greetings and directions, and read a table number.

### `errors` ✅

- **Prerequisites**: `string-formatting`
- **Teaches**: Reporting errors through status and message arguments, `stat`, `errmsg` and `iostat`, named constants for error codes, and `error stop`.
- **Concept Exercise**: *Factory Sensors* (`factory-sensors`, existing story, from `julia/factory-sensors`): check sensors and report problems.
- **Note**: Fortran has no exceptions, and tests cannot check for `error stop`, so that is in `about.md` only, as are `stat`, `errmsg` and `iostat`, to keep the exercise on status arguments. Julia's exceptions become named status codes; a broken sensor reports a temperature below -273; task 3 is a `status_message` function instead of a custom exception type.

### `procedure-arguments` ✅

- **Prerequisites**: `subroutines`, `multi-dimensional-arrays`, `array-masks`
- **Teaches**: Passing procedures as arguments, `interface` blocks, abstract interfaces and the `procedure` declaration.
- **Concept Exercise**: None: docs only
- **Note**: Docs only (decided, 2026-12-14). `julia/cheese-club` was considered, but each of its tasks is a one-line whole-array expression in Fortran (`all`, `merge`, `pack`), so a port would teach `array-masks` again, and forcing procedure arguments on it would be artificial. No other track's exercise fits better: `go/expenses` needs closures. A future exercise would suit a new numerical story, such as integrating or finding a root of any function, as in `about.md`. No other concept lists it as a prerequisite.

### `derived-types` ✅

- **Prerequisites**: `string-formatting`
- **Teaches**: Defining a `type`, components and default values, structure constructors, `%` access, nested types, and types as arguments and results.
- **Concept Exercise**: *Bandwagoner* (`bandwagoner`, existing story, from `fsharp/bandwagoner`): model basketball teams and coaches.
- **Note**: The stub contains empty types, and the tests use only the student's procedures (see **Open questions**). So each of tasks 1 to 3 defines one type, with a `create_` function and a function that reads it (`describe_coach`, `win_percentage`, `describe_team`); `replace_coach` is a subroutine with an `intent(inout)` team, and `is_same_team` compares every component, since `==` does not work on derived types.

### `type-bound-procedures` ✅

- **Prerequisites**: `derived-types`
- **Teaches**: Procedures bound to a type, the passed-object argument with `class`, calling with `%`, and `private` components.
- **Concept Exercise**: *Ellen's Alien Game* (`ellens-alien-game`, existing story, from `cpp/ellens-alien-game`): model aliens that can be hit and teleported.
- **Note**: The stub declares the bindings and the passed objects (see **Open questions**); the tests read the private coordinates through `get_coordinates`. In task 6, `move_fleet`, the student writes a binding from scratch.

### `type-extension` ✅

- **Prerequisites**: `type-bound-procedures`
- **Teaches**: `extends`, overriding type-bound procedures, abstract types and `deferred` bindings, polymorphic `class` variables, and `select type`.
- **Concept Exercise**: *Wizards and Warriors* (`wizards-and-warriors`, existing story, from `csharp/wizards-and-warriors`): model two kinds of character.
- **Note**: The stub declares the types, the deferred binding and its overrides (see **Open questions**); the student writes the wizard's override of `vulnerable`. Polymorphic variables and `select type` are in `about.md` only.

### `operator-overloading` ✅

- **Prerequisites**: `derived-types`
- **Teaches**: `interface operator` for existing and new operators, `interface assignment`, and generic interfaces.
- **Concept Exercise**: *Hyperia Forex* (`hyperia-forex`, existing story, from `csharp/hyperia-forex`): compare, add and scale currency amounts.
- **Note**: The stub declares the type, every interface block and every procedure's arguments for tasks 1 to 6 (see **Open questions**); the student writes the bodies, and in task 7, `can_afford`, the whole operator `<=`. Division, which is in the C# version, is left out. Amounts are integer cents in a `character(len=3)` currency (GFortran 13 loses a deferred-length component copied in a structure constructor). Errors for mismatched currencies are dropped: comparisons return `.false.`. Task 5 is a defined assignment to `double precision`; task 6, the new operator `.in.`, exchanges currencies at a fixed rate. Named generic interfaces are in the docs only.

### `pointers` ✅

- **Prerequisites**: `derived-types`
- **Teaches**: `pointer` and `target`, `=>` versus `=`, `associated`, `null()`, and allocating a pointer.
- **Concept Exercise**: *Election Day* (`election-day`, existing story, from `go/election-day`): count votes through pointers.
- **Note**: Go's map task is replaced by `swap_counters`, which swaps two `intent(inout)` pointers with `=>`. `deallocate`, `nullify`, pointers to arrays, pointer components and polymorphic pointers are in `about.md` only. The tests read results through helpers that check `associated`, so the stub's disassociated results fail cleanly.

### `recursion` ✅

- **Prerequisites**: `loops`
- **Teaches**: The `recursive` keyword, the `result` clause, base cases, and recursion versus loops.
- **Concept Exercise**: *Piper's Pie* (`pipers-pie`, existing story, from `elm/pipers-pie`): factorials and a series for pi.
- **Note**: Drop the demand for tail recursion, which Fortran does not guarantee to optimize (GFortran 13 keeps every call even at `-O2`). Default integers overflow above `12!` and `19!!`, so the tests stop there, and `pipers_pi` goes up to a limit of 9. The stub leaves out `recursive` and `result`, for the student to add. The tests cannot check that a solution recurses.

### `bitwise-operations` ✅

- **Prerequisites**: `numbers`
- **Teaches**: `iand`, `ior`, `ieor`, `not`, `shiftl`, `shiftr`, `ibset`, `ibclr`, `btest` and `popcnt`.
- **Concept Exercise**: *Secrets* (`secrets`, existing story, from `julia/secrets`): decode a message by manipulating bits.
- **Note**: Julia's four tasks plus two new ones, for `btest` and `popcnt`. Values are written `int(b'1001')`, since Fortran 2008 allows a bare BOZ literal only in a few places. `shiftl`, `ibset` and `ibclr` are taught but not practised.

### `complex-numbers` ✅

- **Prerequisites**: `numbers`
- **Teaches**: The `complex` type, `cmplx` and its kind, `real` and `aimag`, `abs`, `conjg`, `atan2`, polar form, and arithmetic.
- **Concept Exercise**: *Tracking Turntable* (`tracking-turntable`, existing story, from `julia/tracking-turntable`): rotate and move a point in the plane.
- **Note**: The test harness cannot compare complex values, so the tests compare real and imaginary parts, with expected values to full precision. Functions after task 1 take and return a complex number, where Julia's take and return a pair. A task 1 test with large parts fails if `cmplx` is called without a kind. The concept comes before `kinds`, so its introduction teaches only `kind(1d0)`; `double complex` is a GNU extension, rejected with `-std=f2008`, and is not used. The functions use a type prefix, `complex(kind(1d0)) function`, since the `result` clause, first taught in `strings`, is not on the prerequisite chain.

### `kinds` ✅

- **Prerequisites**: `string-formatting`
- **Teaches**: Kind parameters, `iso_fortran_env` kinds such as `int64` and `real64`, literals with a kind suffix, `selected_int_kind` and `selected_real_kind`, `huge`, `tiny` and `epsilon`, and overflow.
- **Concept Exercise**: *Hyperinflation Hits Hyperia* (`hyperinflation-hits-hyperia`, existing story, from `csharp/hyperinflation-hits-hyperia`): show very large amounts, and detect when they are too big.
- **Note**: Integer overflow is not detected in Fortran, so solutions must check against `huge` before multiplying. C#'s `decimal` has no counterpart, so the student sets a named constant `salary_kind` with `selected_real_kind` in a new task 3, and task 4 formats the salary in that kind, returning `"*** Much Too Big ***"` past its `huge` (decided, 2026-12-14). Real results are written with `f0.2`. The introduction explains `use, intrinsic :: iso_fortran_env, only: ...` itself, since no introduction on the prerequisite chain teaches `use`.

### `randomness` ✅

- **Prerequisites**: `string-formatting`
- **Teaches**: `random_number` on scalars and arrays, scaling to a range, random integers and choices, and `random_seed`.
- **Concept Exercise**: *Captain's Log* (`captains-log`, existing story, from `julia/captains-log`): generate random planets, ships and stardates.
- **Note**: Tests check properties of many samples, with limits far enough out that a correct solution never fails by chance; tests that each end of a range comes up catch off-by-one mistakes. A new task 5 practises `random_number` on an array. `random_seed` is taught but not tested, since sequences depend on the compiler.

### `file-io` ✅

- **Prerequisites**: `string-formatting`, `loops`
- **Teaches**: `open` and `close` with `newunit`, `read` and `write` on files, `iostat` and end of file, and `inquire`.
- **Concept Exercise**: None: docs only
- **Note**: Docs only, since Exercism's test runners run each solution in a short-lived Docker container that deliberately gives student code no access to the file system or network. `loops` was added as a prerequisite (2026-12-14), since reading a file to its end needs a loop. The introduction uses `is_iostat_end` rather than `iostat_end`, so that it needs no `use` of `iso_fortran_env`.
