# Lesson 11: Functions and Variable Scope

## 1. Introduction

Functions give a Bash script named, reusable units of work. They help an administrator separate checks, reporting, and error handling into components that are easier to read and test. A function can receive arguments, use local variables, print data, and return a numeric status.

## 2. Learning objectives

By the end of this lesson, you can:

- Define and call functions using all three Bash declaration forms, and identify the POSIX spelling.
- Organize a script into reusable components and explain execution order.
- Pass arguments to functions and explain function positional parameters.
- Use `$1`, `$2`, `$#`, `"$@"`, `"$*"`, `$0`, and `${FUNCNAME[0]}` correctly.
- Explain global, local, shadowed, and dynamically scoped variables.
- Use `local` for function-internal data and intentionally modify global state when needed.
- Explain explicit and implicit function statuses and the difference between `return`, `exit`, and printed output.
- Capture function stdout with command substitution, preserve diagnostics on stderr, and check the function status.
- Validate function arguments, handle failures, and propagate statuses to callers.
- Build reusable, read-only Linux administration checks.

## 3. Why this matters to a Linux System Administrator

Administrative scripts often perform several distinct checks before an operation is safe. Functions let an administrator isolate argument validation, account lookup, archive verification, reporting, and error handling. A failure in one check can then prevent later work without obscuring which prerequisite failed.

## 4. Real-world scenario

An infrastructure operations team needs a report for a fictional maintenance request. The script must validate the request, check prerequisites, and print a readiness summary. Reusable functions allow the team to run each check consistently for many requests. The examples use fictional data and read-only checks; they do not carry out maintenance.

## 5. Detailed technical explanation

### Function definition, invocation, and execution order

The recommended Bash function form is:

```bash
example() {
    commands
}
```

These two forms are also valid in Bash:

```bash
function example {
    printf '%s\n' 'Example'
}
```

```bash
function example() {
    commands
}
```

The first form, `name() { ...; }`, is the portable shell spelling and works in Bash as well as POSIX-style shells. Both forms using the `function` keyword are valid Bash syntax, including `function name() { ...; }`, but are not POSIX function-declaration syntax. Recommend `name() { ...; }` for portability and consistency. Portable declaration syntax does not make the function body POSIX-compatible: Bash-only constructs such as `local`, `[[ ... ]]`, arrays, and `${FUNCNAME[0]}` remain Bash-specific.

All three declarations are valid in Bash. Only `name() { ...; }` is the POSIX declaration form; the two `function` keyword forms are Bash-specific. Defining a function makes its name available; it does not run its body. A call runs the body:

```bash
print_report() {
    printf '%s\n' 'Fictional report'
}

print_report
```

Bash reads and defines functions as it encounters them. Define a function before the first call in a normal script. Top-level commands run in order; a function body runs only when that function is called. Calling a function twice runs its body twice. One function may call another function; make sure both definitions are available before the call path runs. Function names should describe an action or result and use a consistent naming style such as `validate_config_file`.

### Function arguments and positional parameters

When a function is called with arguments, Bash temporarily uses those values as the function's positional parameters:

| Parameter | Meaning while the function is running |
|---|---|
| `$1` | The first argument passed to this function |
| `$2` | The second argument passed to this function |
| `$#` | Number of arguments passed to this function |
| `"$@"` | Each positional argument as a separate quoted word |
| `"$*"` | All positional arguments joined into one quoted word, using the first character of `IFS` between them |
| `$0` | The name/path used to invoke the script or shell; it does **not** become the function name |
| `${FUNCNAME[0]}` | Bash array value containing the current function name |

Always quote argument expansions. `"$@"` preserves argument boundaries, including spaces, and is the normal choice when forwarding all arguments:

```bash
next_check "$@"
```

### Global variables, local variables, and shadowing

A variable assigned outside a function is global to the current shell unless it is declared local in an active function. A function can read and modify a global variable:

```bash
maintenance_status='scheduled'
update_status() {
    maintenance_status='under review'
}
```

Changing global state can be intentional, but it creates hidden input/output between script components. Prefer passing values as arguments and returning results through a status or stdout.

The Bash `local` builtin declares a variable whose visibility is limited to the currently running function and its dynamically nested calls:

```bash
format_report() {
    local report_label='Readiness'
    printf '%s\n' "$report_label"
}
```

The local variable stops being available when its declaring function returns. `local` can only be used while a function is running; using it at the top level produces an error because no function-local scope exists there.

If a local variable has the same name as a global or a caller's local variable, it shadows that outer value for the duration of its local scope. The outer value becomes visible again when the inner function returns. This reduces accidental changes, but reuse descriptive names and keep functions small so shadowing remains understandable.

### Bash dynamic variable scope

Bash uses **dynamic scope** for local variables: while a function runs, it can read a local variable declared by a function that called it, unless it declares a same-named local variable of its own.

```bash
show_site() {
    printf '%s\n' "$site_name"
}

report_site() {
    local site_name='edge-west'
    show_site
}
```

Here `show_site` can see `report_site`'s local `site_name` because `report_site` is active on the call stack. If `show_site` declares `local site_name='temporary'`, that local value shadows the caller's value inside `show_site`. After `show_site` returns, `report_site` sees `edge-west` again. Dynamic scope can make values appear without being passed explicitly, so use explicit function arguments for ordinary data flow; use dynamic lookup only when its behavior is deliberate and clearly documented.

### Function status: `return`, implicit status, and `$?`

Bash functions communicate success or failure through a numeric status, following the same convention as commands: status `0` conventionally means success, and nonzero means a failure or other documented outcome. `return STATUS` ends the current function and supplies its status to the caller. `return 0` reports success; `return 1` is a common general-failure status. A function may use another small documented nonzero value to distinguish an outcome.

If execution reaches the end of a function without an explicit `return`, the function's status is the status of the last command executed in its body. Thus a final successful `printf` can hide an earlier failed command unless the function checks or propagates that failure. `$?` contains the status of the most recently completed command; save it immediately if another command would overwrite it.

Statuses are numeric, conventionally in the observable range 0–255. A function does not return an arbitrary string with `return`; print data to stdout instead. Avoid `return` with no argument unless the function's final command is intentionally the status to report.

### `return` versus `exit`

`return` ends the current function and resumes its caller. It can also be used in a sourced script to stop the sourced file and return a status to the shell that sourced it. `return STATUS` is not valid at ordinary script top level. `exit STATUS` ends the current shell process or script. Calling `exit` inside a function can terminate the entire script before the caller can handle the failure, so reusable functions should normally return a status and let the top-level script decide whether to exit.

The `return` and `exit` examples run in child Bash processes or the script itself, never by asking a student to terminate an interactive shell. `bash -c 'COMMANDS'` starts a child Bash to run the quoted command string; the parent can safely observe the child's status after it ends. An explicit `exit` in that child does not close the student's terminal.

### Function output and command substitution

Use stdout for data that a caller may want to display or capture; use stderr for diagnostics. Command substitution runs a command and substitutes its stdout into the surrounding command:

```bash
summary=$(build_summary)
```

The form `$(...)` is preferred to legacy backticks because it is easier to nest and read. Bash removes all trailing newline characters from command substitution output; newlines inside the output remain. If the function prints a diagnostic to stdout, that text becomes part of the captured data. Send diagnostic messages to file descriptor 2 with `>&2`.

Check a function's status while capturing its output:

```bash
if summary=$(build_summary); then
    printf '%s\n' "$summary"
else
    function_status=$?
    printf 'ERROR: summary failed with status %s\n' "$function_status" >&2
fi
```

Command substitution runs in a subshell environment. Variable assignments made by the function normally do not persist in the caller, even though its printed output is captured. Call a function directly when you intend its global variable changes to affect the caller. Prefer stdout for data and statuses for success/failure rather than relying on side effects.

### Argument validation and failure propagation

Validate the expected number of arguments before using them. Check for empty values when they are not valid input. Quote each argument expansion so spaces and wildcard characters remain part of the original value. A function can return a documented failure status; callers should check it directly in an `if` or propagate it:

```bash
if validate_config "$config_path"; then
    printf '%s\n' 'Configuration check passed.'
else
    validation_status=$?
    printf 'ERROR: validation failed with status %s\n' "$validation_status" >&2
    return "$validation_status"
fi
```


## 6. Syntax breakdown

```bash
print_change_summary() {
    if [[ "$#" -ne 2 || -z "$1" || -z "$2" ]]; then
        printf 'ERROR: %s requires CHANGE_ID and WINDOW.\n' \
            "${FUNCNAME[0]}" >&2 || return $?
        return 2
    fi

    local change_id=$1
    local maintenance_window=$2
    printf 'Change %s is scheduled for review during %s.\n' \
        "$change_id" "$maintenance_window" || return $?
}

run_workflow() {
    local validation_status

    if print_change_summary "$@"; then
        printf '%s\n' 'Fictional change summary is ready.' || return $?
    else
        validation_status=$?
        printf 'Stop this workflow; summary returned %s.\n' \
            "$validation_status" >&2 || return $?
        return "$validation_status"
    fi
}

run_workflow 'CHG-4102' '02:00-02:30 UTC'
```

- `print_change_summary() { ...; }` defines a function; its body runs only when called.
- `"$#"` counts the function's arguments; `-ne` means “not equal” and `-z` tests an empty string.
- `||` requires only one of its conditions to succeed; here it rejects an invalid count or empty value.
- `${FUNCNAME[0]}` expands to the current function's name.
- `>&2` sends the diagnostic to stderr rather than stdout.
- `return 2` ends the function with an invalid-argument status; it does not exit the script.
- `local change_id=$1` gives the first function argument a function-local name.
- `local validation_status` declares a temporary variable for this function. Keeping the saved failure status local prevents it from leaking into the caller or colliding with an unrelated variable of the same name.
- `printf ... || return $?` returns immediately with the preceding `printf` failure status. If it succeeds, the next command runs.
- `if print_change_summary "$@"; then` checks the function status directly and preserves argument boundaries.
- In the `else` branch, `validation_status=$?` saves the failed function status immediately in that local variable.
- `return "$validation_status"` propagates the failure from `run_workflow` to its caller without exiting the script.

This example uses fictional change data and deliberately avoids configuration-file and command-availability checks so students must design those exercise functions themselves.

## 7. Command, operator, and special syntax explanations

| Syntax | Purpose and practical effect |
|---|---|
| `name() { commands; }` | Defines a function using the portable shell form; the body runs when `name` is called. |
| `function name { commands; }` | Valid Bash/Korn-shell declaration style; not POSIX function-declaration syntax. |
| `function name() { commands; }` | Also valid Bash syntax; not POSIX function-declaration syntax. |
| `name ARGUMENTS` | Calls a function. Arguments become that function's positional parameters. |
| `$1`, `$2` | First and second positional parameters in the current function or script context. |
| `$#` | Number of positional parameters in the current function or script context. |
| `"$@"` | Expands each positional parameter as a separate quoted word. Prefer for forwarding arguments. |
| `"$*"` | Expands all positional parameters into one quoted word, separated by the first character of `IFS`. |
| `$0` | Invoked script or shell name; it is not changed to the function name. |
| `${FUNCNAME[0]}` | Bash array expansion for the active function name. Bash-specific. |
| `local NAME=VALUE` | Bash builtin that creates a function-local variable. It is valid inside a function only. |
| `return STATUS` | Ends the active function, or a sourced script, with a numeric status; it does not terminate the calling shell. |
| `return "$?"` | Immediately propagates the preceding command's status from a function or sourced script. Do not insert another command first. |
| `shift 2` | Removes the first two positional parameters in the current function and shifts the remaining parameters left. Example 15 uses it after saving the case label and expected status, so `"$@"` contains only the arguments to pass to `run_profile_preflight`. |
| `exit STATUS` | Ends the current shell process or script. Use in an isolated child process for demonstrations. |
| `$?` | Most recently completed command's status; capture it before running another command. |
| `$(COMMAND)` | Command substitution: captures stdout, removes trailing newlines, and executes in a subshell environment. |
| `>&2` | Redirects stdout of the preceding command to file descriptor 2 (stderr). |
| `if COMMAND; then ... else ... fi` | Tests the command's status; status 0 selects `then`, nonzero selects `else`. |
| `&&` / `||` | In a conditional expression, `&&` requires both conditions; `||` accepts either. In command lists they also short-circuit based on status. |
| `command -v -- NAME` | Reports whether Bash can resolve a command name; it does not execute the named command. `--` ends option parsing so a leading-hyphen name is treated as data. Quote the name as `"$name"` to pass it as one argument; quoting alone does not stop option parsing. Used in Example 16 and the exercise. |
| `bash -c 'COMMANDS'` | Starts a child Bash process to execute a command string; useful for safely observing `exit`. |
| `printf FORMAT ARGUMENTS` | Prints formatted output. `%s` prints a string; `\n` prints a newline. Prefer it over `echo` for predictable formatting. |
| `[[ -f PATH && -r PATH ]]` | Tests whether PATH resolves to a regular file and is readable by the current process at the time of the test; it cannot guarantee a later open/read will succeed. Root may be able to read a file despite ordinary permission bits. |
| `SC2155` | ShellCheck diagnostic for declaring and assigning in one statement when that can mask a command's status. Example 14 disables it on one intentional line only. |

The file tests, `if`, `&&`, `||`, quoting, `printf`, and stream redirection were introduced earlier; see the linked lessons for their full explanations. Example 14's narrow `SC2155` suppression is intentional: that one line demonstrates the behavior being taught. Do not copy the suppression into ordinary code.

## 8. Practical examples

All examples are safe to run independently with `bash PATH`. They use fictional request data and read-only checks; none requires root or changes real accounts or configuration. 


### Example 01 — `01-basic-function.sh`

```text
The fictional maintenance window is ready for review.
Function call completed successfully.
```

### Example 02 — `02-function-declaration-styles.sh`

```text
Called a function declared with name().
Called a function declared with the function keyword.
Called a function declared with function name().
```

### Example 03 — `03-reusable-functions.sh`

```text
Change CHG-4102: review inventory API during 02:00-02:30 UTC.
Change CHG-4103: review metrics collector during 03:00-03:15 UTC.
```

### Example 04 — `04-function-arguments.sh`

```text
Script before call: $0=<INVOKED_SCRIPT_PATH>; $#=0; args:
Script first argument from ${1-}: <>
Function context: $0=<INVOKED_SCRIPT_PATH>; ${FUNCNAME[0]}=<print_request_summary>; $#=2; $1=<mrivera>; $2=<staging>
Valid function arguments: status 0.
Script after call: $0=<INVOKED_SCRIPT_PATH>; $#=0; args:
Script positional arguments restored: PASS.
Invalid function arguments: expected status 2, observed 2.
```

Replace all three `INVOKED_SCRIPT_PATH` markers with the path used to run the script. The default invocation has no script arguments. Also run `bash EXAMPLE_PATH one-argument` and `bash EXAMPLE_PATH first-argument 'second argument with spaces' extra`; compare the before/after argument counts and values, and verify that the function's own two arguments remain `mrivera` and `staging`. In each run the script exits 0 if its restoration assertions pass. It writes no diagnostics because the deliberately invalid function call's stderr is captured and suppressed inside this example.

### Example 05 — `05-function-argument-expansion.sh`

```text
Quoted "$@" keeps each argument separate: <api gateway> <west region> <window 42>
Quoted "$*" joins the arguments into one value: <api gateway west region window 42>
```

### Example 06 — `06-global-variables.sh`

```text
Before function call, global status is: scheduled
Inside function, global status is: under review
After function call, global status is: under review
```

### Example 07 — `07-local-variables.sh`

```text
Before function call, caller owner is: operations team
Inside function, local owner is: platform team
After function call, caller owner is: operations team
```

### Example 08 — `08-variable-shadowing.sh`

```text
Global value before function: approved for review
Inside function, shadowing local value: temporary review copy
Global value after function: approved for review
```

### Example 09 — `09-dynamic-variable-scope.sh`

```text
Nested function sees cluster: caller-local-cluster
Shadowing helper local cluster: helper-local-shadow
Nested function sees cluster: helper-local-shadow
Caller function still sees cluster: caller-local-cluster
After caller returns, global cluster is: global-default
```

### Example 10 — `10-function-return-status.sh`

```text
Explicit return 0: observed status 0.
Explicit return 7: observed status 7.
Implicit return after true: observed status 0.
Implicit return after false: observed status 1.
```

### Example 11 — `11-return-versus-exit.sh`

```text
The function is returning to its caller.
Observed function return status: 3.
The child Bash process continues after return.
Child process exit status after return: 0.
The child Bash process is about to exit.
Child process exit status after exit 4: 4.
```

The first child records function status 3, then explicitly exits successfully; its final process status is 0. The second child does not print `This line is not reached.` because `exit 4` stops that child Bash process.

### Example 12 — `12-function-output-capture.sh`

stdout:

```text
Captured function output: <Fictional maintenance prerequisites: 2 checked.>
The diagnostic remained on stderr, outside the captured value.
```

stderr:

```text
Demonstration diagnostic: report was built.
```

### Example 13 — `13-command-substitution-scope.sh`

```text
Function reports status: direct call
Caller after direct call: direct call
Captured function stdout: <Function reports status: inside command substitution>
Caller after command substitution: waiting for captured call
```

### Example 14 — `14-local-assignment-status.sh`

```text
Combined local assignment: value <>, observed status 0.
Separate command substitution: value <>, observed status 1.
```

The single `SC2155` suppression on the intentional combined declaration lets ShellCheck accept the line used to demonstrate the status-masking behavior.

### Example 15 — `15-function-validation.sh`

stdout:

```text
Profile accepted for review: staging
Fictional profile preflight passed.
Profile test valid-staging: expected 0, observed 0.
Profile accepted for review: production-review
Fictional profile preflight passed.
Profile test valid-production-review: expected 0, observed 0.
Profile test unknown-profile: expected 1, observed 1.
Profile test empty-profile: expected 2, observed 2.
Profile test missing-argument: expected 2, observed 2.
Profile test additional-argument: expected 2, observed 2.
```

stderr:

```text
ERROR: unrecognized fictional profile: unlisted-profile
ERROR: profile name must not be empty.
ERROR: expected exactly one profile name.
ERROR: expected exactly one profile name.
```

`verify_profile_case` saves the case label and expected status in its first two parameters, then uses `shift 2` so the remaining positional parameters can be forwarded unchanged to `run_profile_preflight`.

### Example 16 — `16-administration-functions.sh`

```text
Fictional application maintenance report
Report label accepted: quarterly application review
Report label: PASS
Bash command resolution: PASS
Literal command names safely rejected: -p -v -V -- -grep
```

Example 16 assumes Bash is available in `PATH`, as required to run the lesson. `command -v -- "$command_name"` performs lookup only. The literal leading-hyphen names must be treated as data, not as options; quoting alone would preserve each as one argument but would not terminate option parsing. If any default result differs, inspect the invoked command, Bash version, stdout, stderr, and status before changing code.

## 10. Required live classroom demonstrations

**15 minutes total.** The instructor should ask students to predict each result before execution.

| Time | Demonstration |
|---:|---|
| 2 min | Define and call a function; point out that definition does not execute the body (Example 01). |
| 2 min | Pass two values and inspect function `$1`, `$2`, and `$#`; contrast them with `$0` and the script's arguments, then verify the caller's arguments are restored (Example 04). |
| 3 min | Compare global and local values, then show same-name shadowing (Examples 06–08). |
| 3 min | Trace dynamic scope through caller and nested helper, including local shadowing (Example 09). |
| 3 min | Contrast numeric return status, `return` versus `exit`, captured stdout and stderr, and command-substitution scope (Examples 10–13). |
| 2 min | Review reusable read-only administration checks and explain why `command -v -- "$name"` resolves a literal name without running it (Example 16). |

The remaining examples and the complete exercise are **required independent practice**, not additional live lecture content.

## 11. Common mistakes

| Mistake | Why it happens | Better practice |
|---|---|---|
| Defining a function and expecting it to run | A definition only registers the function body. | Call the function by name after its definition. |
| Calling a function before its definition | Bash has not encountered the function body yet. | Define functions before top-level calls. |
| Using `$1` inside a function as if it were the script's first argument | Function arguments temporarily become the positional parameters. | Pass script values explicitly; use function `$1` only for that function's first argument. |
| Treating `$0` as the current function name | `$0` remains the invoked script or shell name. | Use `${FUNCNAME[0]}` when a Bash function name is needed. |
| Forwarding unquoted `$@` | Arguments with spaces split or wildcard characters expand. | Forward with `"$@"`. |
| Using `"$*"` when a function needs separate arguments | `"$*"` creates one joined value. | Use `"$@"` when preserving argument boundaries. |
| Using global variables for every function's temporary data | Hidden state couples functions and creates accidental changes. | Use `local` and explicit arguments. |
| Expecting a nested function to have lexical scope | Bash local variables use dynamic scope. | Pass data explicitly; explain any intentional dynamic lookup. |
| Calling `local` at script top level | `local` only creates function-local variables. | Declare ordinary script variables at top level. |
| Using `local value=$(command)` for error-sensitive work | The `local` builtin's successful declaration can hide the substitution's failure status. | Use `local value` followed by `value=$(command)` and capture `$?` immediately. |
| Quoting a leading-hyphen name but omitting `--` | Quotes keep the name in one argument; they do not prevent the receiving builtin from parsing it as an option. | Use `command -v -- "$name"` so option parsing ends before the literal name. |
| Assuming a printed string is a function's return value | `return` communicates numeric status, not arbitrary data. | Print data to stdout and capture it with `$(...)`. |
| Capturing diagnostics together with report data | Diagnostics were printed to stdout. | Send diagnostics to stderr with `>&2`. |
| Checking `$?` after printing a message | The message command overwrote the earlier status. | Capture the status immediately or check the function directly in `if`. |
| Using `exit` inside a reusable function | It terminates the whole current script/process. | Return a status and let the caller decide what to do. |
| Assuming variable changes inside `$(...)` persist | Command substitution runs in a subshell environment. | Use direct function calls for caller-visible state changes. |

## 12. Troubleshooting

| Symptom | Likely cause | Actionable diagnostic steps |
|---|---|---|
| `command not found` for a function | It was called before definition, misspelled, or not defined in the current script process. | Check spelling and definition order; run `bash -n PATH` to find syntax errors. |
| A function's `$#` is unexpectedly zero | It was called without arguments or the wrong values were forwarded. | Print a safe argument count; inspect the caller and use `"$@"` or quoted named arguments. |
| An argument containing spaces appears as several values | It was expanded without quotes. | Quote arguments at the call site and use `"$@"` when forwarding them. |
| `$0` prints a path rather than a function name | `$0` names the invoked script/shell. | Use `${FUNCNAME[0]}` for the active function name in Bash. |
| A nested helper sees a caller's local value | Bash uses dynamic scope for active local variables. | Trace the call stack and declare a helper-local variable only when shadowing is intended. |
| A global changes after a helper returns | The helper assigned the global instead of a local variable. | Inspect assignments; declare function-internal variables with `local`. |
| A failed command substitution appears successful after `local` | The declaration status replaced the substitution status. | Separate `local` from assignment and save the assignment status immediately. |
| Captured output contains an error message | The message went to stdout. | Send diagnostics to stderr; capture stdout separately. |
| The caller's variable did not change after `result=$(function)` | The function ran in command substitution's subshell environment. | Call it directly if the variable side effect is required, or return the data via stdout. |
| A function failure becomes status 0 | A later command succeeded and became the implicit function status. | Return explicitly on failure or propagate with `return "$status"` before reporting. |
| `return` says it can only be used in a function | It was issued at top level or from an unsuitable context. | Put `return` inside the function; use `exit` only at the script's top level or inside a child process. |
| `exit` stopped the demonstration early | It ran in the current script rather than an isolated child. | Re-run the example as documented; use `bash -c` for isolated exit demonstrations. |
| `bash -n` succeeds but behavior is wrong | Syntax validation does not execute logic. | Run each example, capture both streams and status, and test positive and negative paths. |
| A command name such as `-p` gives an option result instead of “unavailable” | The `command` builtin parsed the quoted name as one of its options because option parsing was not terminated. | Use `command -v -- "$name"` and test `-p`, `-v`, `-V`, `--`, and `-grep` as literal names. |

## 13. Student exercise

### Required lesson exercise: `maintenance_readiness_report.sh`

Design and write `03-exercises/session-02/maintenance_readiness_report.sh` using the requirements, exact I/O contract, hints, and 42-case matrix in [`exercises/README.md`](exercises/README.md). Build the script independently; the brief describes responsibilities but does not provide complete code.

The exercise practices functions for argument validation, configuration-file validation, command availability, readiness reporting, and failure diagnostics. It uses fictional maintenance data and read-only checks. It does not modify the configuration file, invoke the requested command, require elevation, or perform maintenance.

This lesson exercise adds function practice within Session 2. It does not rename the curriculum's later required practical exercise, `process_args.sh`.

## 14. Validation instructions

From the repository root, parse, lint, and run every example separately:

```bash
for script in 01-lessons/bash/11-functions-variable-scope/examples/*.sh
do
    printf '\n%s\n' "$script"
    bash -n "$script" || break
    shellcheck "$script" || break
    bash "$script"
    observed_status=$?
    printf 'Observed status: %s\n' "$observed_status"
done
```

`bash -n` parses a script without executing it. ShellCheck checks for common Bash mistakes. The `bash "$script"` line executes one example in a child Bash; saving `$?` immediately records that script's status before the next `printf`. All 16 examples should exit 0 with their default data. Example 12 writes one expected diagnostic on stderr; Example 15 writes the expected invalid-profile diagnostic on stderr. Inspect those streams rather than assuming a nonempty stderr is an unexpected failure.

Also run each example independently and confirm its stdout, stderr, and status match Section 9. Test the focused behaviors: function argument count; global/local/shadowed values; dynamic scope; explicit and implicit statuses; child `return` and `exit`; command substitution output and scope; local assignment status masking; and failure propagation.

For the exercise, follow the reproducible fixture setup and complete matrix in [`exercises/README.md`](exercises/README.md). Run `bash -n`, ShellCheck, and all functional tests on the Linux lab before claiming Linux validation. macOS or Git Bash results are useful but do not replace Linux runtime results.

## 15. Acceptance criteria

- [ ] All 20 sections are present in the required order.
- [ ] All three Bash function declaration forms, POSIX portability, execution order, and reuse are explained.
- [ ] Function arguments `$1`, `$2`, `$#`, `"$@"`, `"$*"`, `$0`, and `${FUNCNAME[0]}` are explained.
- [ ] Global/local variables, `local`, shadowing, lifetime, dynamic scope, nested calls, and global mutation are explained.
- [ ] `return`, implicit status, `$?`, `exit`, numeric status range, stdout return-data pattern, stderr diagnostics, and command substitution behavior are explained.
- [ ] Argument validation, quoting, caller status checks, failure propagation, and avoiding hidden state are covered.
- [ ] All 16 named example scripts exist, use the Bash shebang and purpose comment, need no root, and pass Bash syntax checking and ShellCheck.
- [ ] All examples execute independently with the documented default streams and exit status.
- [ ] The exercise specifies its exact arguments, statuses, output, command-resolution policy, and 42 validation cases without giving a complete solution.
- [ ] The exercise validation matrix includes reproducible commands, expected stdout/stderr/status, and an observed-result column.
- [ ] The 15-minute demo plan covers the requested concepts; remaining examples and the exercise are marked required independent practice.
- [ ] At least 25 knowledge checks, 12 exercise reflection questions, eight lesson Copilot prompts, and eight exercise Copilot prompts are included.
- [ ] The Git checkpoint follows Personal workstation → Personal GitHub fork → Linux lab, stages only the exercise, and stops on failed branch selection or unexpected staged files.
- [ ] Linux validation is reported only if performed on Linux; the student exercise is not claimed to pass without a student implementation.

## 16. Knowledge check

Predict each answer before running the examples; then explain your reasoning.

1. What is the difference between defining and calling a function?
2. Which declaration form is portable, and which one is recommended?
3. Does a function body execute when Bash reads its definition?
4. Why should functions normally be defined before the first call?
5. What does `$1` mean inside a function with two arguments?
6. What does `$#` count inside a function?
7. How do a function's positional parameters differ from the script's parameters?
8. What happens to the caller's positional parameters after the function returns?
9. What does `$0` contain inside a function?
10. Which Bash expansion gives the current function name?
11. What is the difference between quoted `"$@"` and quoted `"$*"`?
12. Why should argument expansions be quoted?
13. What makes a variable global in a script?
14. Where can `local` be used, and how long does the variable live?
15. What does it mean when a local variable shadows a global variable?
16. What is Bash dynamic variable scope?
17. How can a nested helper access a caller's local variable?
18. What does a helper's same-named local variable do to the caller's value?
19. Why are explicit arguments usually clearer than relying on dynamic scope?
20. What does `return 0` communicate to the caller?
21. What status does a function return implicitly if its final command succeeds?
22. Why should `$?` be saved immediately?
23. Can `return` send an arbitrary string to the caller?
24. What is the difference between `return` and `exit`?
25. Why should reusable functions normally return failures instead of calling `exit`?
26. What is the conventional status range visible to a caller?
27. Which stream should contain report data, and which should contain diagnostics?
28. What does `result=$(function_name)` capture?
29. What happens to trailing newlines in command-substitution output?
30. Why do variable changes inside command substitution normally not persist?
31. How can a caller capture a function's stdout and still check its status?
32. Why can `local result=$(some_command)` hide a command's failure?
33. What is clearer about `local result` followed by `result=$(some_command)`?
34. How can a function propagate a validation failure without hiding it?
35. Why should a supplied command name be checked with `command -v -- "$name"` rather than evaluated or invoked?
36. Why does quoting `"$name"` not replace the option terminator `--` for a leading-hyphen name?
37. What does `[[ -r PATH ]]` establish, and what does it not guarantee about a later read?

## 17. Copilot learning prompts

Use Copilot to question and review your reasoning, not to generate the student exercise.

1. “Quiz me on the difference between defining and calling a Bash function; ask me to predict output first.”
2. “Give me two function arguments containing spaces and ask me what `$#`, `"$@"`, and `"$*"` produce.”
3. “Ask me to predict `$0`, `$1`, and `${FUNCNAME[0]}` inside a function called by a script.”
4. “Review my explanation of why a local variable can be visible to a nested Bash function.”
5. “Give me a short global/local shadowing example and ask me to trace each value.”
6. “Help me distinguish a function's numeric return status from its stdout data.”
7. “Ask me to reason about how command substitution affects both a function's output and variable changes.”
8. “Explain why `local value=$(command)` can obscure a failed substitution; ask me how to test the separate-assignment form.”
9. “Help me predict which commands run in an `if` function call when validation returns status 1.”
10. “Review my example's stderr/stdout design and ask whether captured report data can contain diagnostics.”
11. “Ask me to predict how `command -v -- "$name"` handles the literal names `-p`, `-v`, and `--`, and explain why quotes alone are insufficient.”

## 18. Git checkpoint

Follow the development path **Personal workstation → Personal GitHub fork → Linux lab**. This is a submission checkpoint, not a separate Git lesson. Use your authorized student branch. Never push to the instructor repository, and do not stage or commit without reviewing the exact paths and diff.

### Personal workstation: verify branch and fork

```bash
git branch --show-current
git remote -v
git status --short
git diff --cached --name-only
```

`git branch --show-current` prints the active branch. `git remote -v` shows fetch/push URLs; verify `origin` is your personal fork. `git status --short` shows changed paths; `git diff --cached --name-only` lists already staged paths. Stop if branch selection is wrong or failed, the fork remote is wrong, or unrelated files are staged. Do not erase work to obtain a clean status.

Create a new branch, or switch to an existing local student branch:

```bash
git switch -c STUDENT_BRANCH
git branch --show-current
```

Use `git switch -c` only when creating a branch. If the branch already exists locally, use `git switch STUDENT_BRANCH` instead. **Stop immediately if switching fails** and resolve the branch situation before staging. Confirm the current branch is the authorized student branch.

### Stage only the exercise and review it

```bash
git branch --show-current
git add -- 03-exercises/session-02/maintenance_readiness_report.sh
git diff --cached --name-only
git diff --cached --stat
git diff --cached --check
git diff --cached -- 03-exercises/session-02/maintenance_readiness_report.sh
```

`git add -- PATH` stages only the named path; `--` stops option parsing. `git diff --cached` reviews the staging area; `--name-only` lists paths, `--stat` summarizes the change, and `--check` finds whitespace errors. Confirm that only the intended exercise is staged and read the complete diff. Stop if any unrelated staged path appears or if the reviewed change is not yours. Recheck the branch before committing.

### Commit, push, and verify on GitHub

```bash
git branch --show-current
git commit -m "Add maintenance readiness report exercise"
git push -u origin STUDENT_BRANCH
git fetch origin
```

`git commit -m` records the reviewed staged change. `git push -u` pushes the student branch to your personal fork and sets upstream tracking. `git fetch` updates remote references. Verify the branch and commit on your personal GitHub fork.

### Linux lab: verify a clean tree and retrieve the branch

```bash
git remote -v
git status --porcelain
git fetch origin
```

`git status --porcelain` prints machine-readable status; no output means the worktree is clean. Confirm `origin` is your personal fork. **Stop if the worktree is not clean, the remote is wrong, or fetching fails; do not discard files.**

If the branch already exists locally, use `git switch STUDENT_BRANCH`. If it does not, use `git switch --track origin/STUDENT_BRANCH`. Use only the applicable command. Stop if switching fails. Verify `git branch --show-current` and `git status --porcelain` before pulling; stop if the branch is wrong or the tree is not clean.

```bash
git pull --ff-only origin STUDENT_BRANCH
git log -1 --oneline
bash -n 03-exercises/session-02/maintenance_readiness_report.sh
shellcheck 03-exercises/session-02/maintenance_readiness_report.sh
```

`git pull --ff-only` accepts only a fast-forward update and refuses divergent history; do not force a merge or reset as a workaround. `git log -1 --oneline` shows the latest commit. `bash -n` parses without executing; ShellCheck checks likely shell mistakes. Then run the exercise validation matrix on Linux and record the actual results.

## 19. Connection to `poofuser.sh`

Functions will eventually separate the capstone's responsibilities:

- Root privilege validation must happen before privileged account operations.
- Argument processing will validate options and multiple usernames.
- Account existence checks will use `getent` and propagate lookup outcomes.
- Protected account validation will prevent system/service account changes.
- Home-directory archiving will create and verify each user's archive.
- Account expiration will be the default operation.
- Account deletion will happen only with explicit `-d`; home removal requires `-r` together with `-d`.
- Audit logging will report what was requested and what actually succeeded.
- Error handling will keep diagnostics on stderr and stop later work after a failed safety check.

Separating these responsibilities makes the script easier to test and review. In particular, if `-a` is requested, archive creation and verification for a user must both succeed before any account modification or deletion for that user. A function should report its status to its caller; the top-level workflow can then prevent unsafe follow-on actions. This lesson does not implement any capstone function.

## 20. Lesson summary

Functions organize Bash scripts into reusable, testable components. Pass data explicitly, quote arguments, use local variables for internal processing, and understand Bash's dynamic scope. Return numeric statuses for success/failure, use stdout for data, and send diagnostics to stderr. Check every function status before continuing—especially when a later operation could modify a Linux account.
