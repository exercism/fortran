# Instructions

In this exercise you will process lines from a log file.

Each log line is a string in this form:

```text
[<LEVEL>]: <MESSAGE>
```

There are three log levels:

- `INFO`
- `WARNING`
- `ERROR`

All the strings in this exercise use only ASCII characters, and the only white space in them is blanks.

The file `log_levels.f90` already declares all three functions, but each one returns an empty string.
Replace each placeholder with your own code.
Each function takes one argument, `line`, the log line, as a `character(len=*)`, and returns a string exactly as long as it needs to be.

## 1. Get the message from a log line

Complete the `message` function, which returns the message from a log line:

```fortran
message("[ERROR]: Invalid operation")
! => "Invalid operation"
```

Remove any blanks at the start and the end of the message:

```fortran
message("[WARNING]:   Disk almost full  ")
! => "Disk almost full"
```

The message itself may contain a colon.

## 2. Get the log level from a log line

Complete the `log_level` function, which returns the log level from a log line, without its brackets:

```fortran
log_level("[ERROR]: Invalid operation")
! => "ERROR"
```

## 3. Reformat a log line

Complete the `reformat` function, which returns the message, followed by a blank and the log level in parentheses:

```fortran
reformat("[INFO]: Operation completed")
! => "Operation completed (INFO)"
```
