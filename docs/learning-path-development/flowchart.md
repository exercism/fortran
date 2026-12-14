# Concept tree for the Fortran syllabus

Each box is a concept exercise, and each arrow is labelled with the concept that the exercise it points to teaches.
An arrow comes from a prerequisite concept's exercise.
Arrows implied by a longer path are left out: if C needs A and B, and B already needs A, only the arrow from B is drawn.

Green boxes have the concept and its exercise written; white boxes are still planned.

The diagram is generated from `LEARNING_PATH_ROADMAP.md`, which is the source of truth, by the `flowchart` Claude Code skill.
Don't edit it by hand.

Docs-only concepts have no exercise, so they don't appear, and arrows from them are left out: `procedure-arguments`, `file-io`.

```mermaid
graph TD

start(("Start")) --basics--> basics["lasagna"]
style basics fill:#0f0

basics --booleans--> booleans["annalyns-infiltration"]
style booleans fill:#0f0

booleans --numbers--> numbers["currency-exchange"]
style numbers fill:#0f0

numbers --conditionals--> conditionals["cars-assemble"]
style conditionals fill:#0f0

conditionals --loops--> loops["interest-is-interesting"]
style loops fill:#0f0

conditionals --strings--> strings["log-levels"]
style strings fill:#0f0

strings --characters--> characters["squeaky-clean"]
loops --characters--> characters["squeaky-clean"]
style characters fill:#0f0

strings --select-case--> select-case["blackjack"]
style select-case fill:#0f0

strings --string-formatting--> string-formatting["party-robot"]
style string-formatting fill:#0f0

loops --arrays--> arrays["elyses-enchantments"]
style arrays fill:#0f0

arrays --array-operations--> array-operations["bird-watcher"]
style array-operations fill:#0f0

array-operations --array-masks--> array-masks["elyses-analytic-enchantments"]
style array-masks fill:#0f0

array-operations --multi-dimensional-arrays--> multi-dimensional-arrays["exercism-matrix"]
style multi-dimensional-arrays fill:#0f0

multi-dimensional-arrays --linear-algebra--> linear-algebra["robot-revolution"]
style linear-algebra fill:#0f0

array-operations --elemental-procedures--> elemental-procedures["coordinate-transformation"]
style elemental-procedures fill:#0f0

arrays --subroutines--> subroutines["lasagna-master"]
strings --subroutines--> subroutines["lasagna-master"]
style subroutines fill:#0f0

subroutines --optional-arguments--> optional-arguments["lillys-lasagna-leftovers"]
style optional-arguments fill:#0f0

subroutines --allocatable-arrays--> allocatable-arrays["magician-in-training"]
array-operations --allocatable-arrays--> allocatable-arrays["magician-in-training"]
style allocatable-arrays fill:#0f0

subroutines --errors--> errors["factory-sensors"]
style errors fill:#0f0

subroutines --derived-types--> derived-types["bandwagoner"]
style derived-types fill:#0f0

derived-types --type-bound-procedures--> type-bound-procedures["ellens-alien-game"]
style type-bound-procedures fill:#0f0

type-bound-procedures --type-extension--> type-extension["wizards-and-warriors"]
style type-extension fill:#0f0

derived-types --operator-overloading--> operator-overloading["hyperia-forex"]
style operator-overloading fill:#0f0

derived-types --pointers--> pointers["election-day"]
string-formatting --pointers--> pointers["election-day"]
style pointers fill:#0f0

loops --recursion--> recursion["pipers-pie"]
style recursion fill:#0f0

numbers --bitwise-operations--> bitwise-operations["secrets"]
style bitwise-operations fill:#0f0

numbers --complex-numbers--> complex-numbers["tracking-turntable"]
style complex-numbers fill:#0f0

string-formatting --kinds--> kinds["hyperinflation-hits-hyperia"]
style kinds fill:#0f0

arrays --randomness--> randomness["captains-log"]
string-formatting --randomness--> randomness["captains-log"]
style randomness fill:#0f0
```
