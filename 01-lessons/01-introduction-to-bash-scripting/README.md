# Introduction to Bash Scripting

## Introduction

Bash is both a command interpreter and a scripting language commonly used to automate work on Linux. In this lesson, you will learn what happens when you enter a command, how Bash differs from a terminal and the Linux kernel, and how to run simple, non-destructive scripts.

The examples work in Bash on RHEL-compatible Linux and macOS. Git Bash on Windows can run the examples too, but its results describe the Windows/Git Bash environment rather than a RHEL server. Use the assigned Linux lab to validate Linux-specific behavior.

## Learning objectives

By the end of this lesson, you will be able to:

- Explain the roles of the Linux kernel, terminal, shell, Bash, commands, and scripts.
- Distinguish an interactive shell from a non-interactive shell.
- Decide when Bash is appropriate and when another tool may fit better.
- Identify the configured login shell and the currently running shell without confusing them.
- Run basic Bash commands and non-destructive scripts.
- Describe how scripting makes repetitive administration more consistent and verifiable.
- Explain the basic Bash syntax used in the lesson examples, including quoting, `printf`, comments, shebangs, and command substitution.


## Why automation matters to a Linux System Administrator

Administrators repeat work: checking systems, applying account policy, preparing reports, and responding to staff changes. A manually repeated process can be slow and inconsistent. A script makes steps visible, repeatable, testable, and easier to review.

Automation does not make an unsafe procedure safe by itself. A script can repeat a mistake just as efficiently as it repeats a correct procedure. Administrators plan, validate inputs, understand permissions, test with safe data, and review results before running scripts that affect systems or accounts.

### Scenario: offboarding 25 employees

Imagine receiving an approved offboarding list for 25 employees. Performing each step manually may lead to skipped checks or inconsistent records. A well-designed process can verify a list, report which accounts exist, and prepare evidence for review.


## The Linux command-line layers

```mermaid
flowchart TD
    U[Administrator] --> T[Terminal: input and display]
    T --> S[Shell: reads commands]
    S --> B[Bash is an example of a shell]
    S --> Z[Other shells: Zsh, Fish]
    B --> C[Commands and scripts]
    C --> K[Linux kernel and system services]
    K --> H[Hardware and operating-system resources]
```

- **Linux kernel:** The core of the operating system. It manages processes, memory, devices, and access to system resources.
- **Terminal:** The text-based interface where you type input and see output. A terminal application is not itself the shell.
- **Shell:** A program that reads commands, interprets shell syntax, and starts programs. Bash, Zsh, and Fish are examples.
- **Bash:** The Bourne Again SHell, a common Linux shell and scripting language.
- **Command:** An instruction executed by a shell. It may be a shell built-in, an external program, or a function.
- **Script:** A text file containing commands for an interpreter such as Bash to run in sequence.

When a command needs an operating-system service, programs request it through system interfaces; the kernel manages access to the underlying resources. For everyday use, think: the terminal carries your input and displays results, while the shell interprets the commands.

## Interactive and non-interactive shells

An **interactive shell** is designed for a person to enter commands and receive a prompt. It may load interactive configuration and supports features such as command history.

A **non-interactive shell** runs commands supplied through a script or command invocation. It normally has no prompt and runs the instructions in order. 

Shell startup behavior can differ by platform and invocation. Do not rely on an interactive profile being loaded by a script. Put required settings in the script or its documented environment rather than assuming a user's terminal configuration.

## Bash: when to use it and when to consider another tool

Bash is a good fit for:

- Gluing together Linux command-line tools.
- Automating routine administrative tasks on Linux.
- Small to medium scripts where shell commands and files are central.
- Readable workflows that benefit from a simple sequence of commands and checks.

Consider another tool when it better fits the problem:

- **Python** or another general-purpose language for complex data structures, APIs, extensive validation, or larger applications.
- **Ansible** or another configuration-management tool for repeatable changes across many managed hosts.
- **A database query or reporting tool** for structured data that belongs in a database.
- **A supported application or identity-management workflow** for account changes governed by organizational policy.

Choose the tool that can be maintained, secured, tested, and supported by your team. Bash should not be used merely because it is available.

## Manual commands versus scripted automation

| Manual command sequence | Scripted sequence |
|---|---|
| An administrator runs one step at a time. | Bash reads saved steps in order. |
| Useful for exploration and one-off diagnosis. | Useful for repeatable work with known inputs. |
| Easy to forget or mistype a step. | Makes the intended steps reviewable and repeatable. |
| Results may be difficult to reproduce later. | Can produce consistent output and be tested. |
| The operator must notice each failure. | A script can check and report failures when designed to do so. |

Scripts are not automatically reliable: every command can fail, permissions matter, input can be wrong, and a script may behave differently on another operating system. Learn to read and test each line.

## Before the demonstrations

Use a Bash-capable terminal:

- **RHEL-compatible Linux:** Open the provided terminal or connect to the assigned lab with SSH.
- **macOS:** Open Terminal. The default interactive shell is commonly Zsh, but the commands below are compatible with it; `bash script.sh` runs a Bash script.
- **Windows:** Open Git Bash for Bash commands. PowerShell is a different shell and does not interpret Bash syntax the same way.

In the code blocks, `$` represents a typical shell prompt and is not part of the command. Do not type the prompt character.

## Command reference and demonstrations

The output shown is illustrative. Usernames, hostnames, paths, dates, process names, and Bash versions vary by system.

## Bash syntax used in this lesson

The examples use a small amount of Bash syntax. Read each piece before running the examples.

### Comments

A `#` begins a comment when Bash is reading shell code outside a quoted string. Bash ignores the comment text through the end of that line.

```bash
# This is a comment for a person reading the script.
printf '%s\n' 'This text is printed.'
```

Expected output:

```text
This text is printed.
```

The comment does not print. A `#` inside quotes is ordinary text, not a comment. A common mistake is writing a comment after a command without separating it: `command#comment` is part of the command text, not a comment.

### Shebang

The first line of an executable script can be a **shebang**, beginning with `#!`. It tells the operating system which interpreter to use when the script is launched directly:

```bash
#!/usr/bin/env bash
```

`#!` is the shebang marker. `/usr/bin/env` searches the current `PATH` for the program named by its argument, `bash`, and starts that Bash interpreter. There are no flags in this line. This form helps use the Bash found in the user's environment; it does not guarantee every computer has Bash installed or that every Bash version has the same features.

If you explicitly run `bash path/to/script.sh`, you are already choosing Bash; the shebang is not used to select the interpreter for that invocation. Do not type the shebang at a shell prompt. 

### `printf`, format strings, `%s`, and `\n`

`printf` prints text according to a **format string** and then uses any following arguments to fill the format placeholders. Unlike some versions of `echo`, `printf` has consistent formatting behavior across the shells and systems used in this workshop.

```bash
printf 'Status: %s\n' 'ready'
```

- `printf` is the command name.
- `'Status: %s\n'` is the format string. Its single quotes make Bash pass the characters inside as one literal argument.
- `%s` is a format specifier: it tells `printf` to insert the next argument as a string.
- `\n` in a `printf` format string means “print a newline here.”
- `'ready'` is the argument that replaces `%s`.

Expected output:

```text
Status: ready
```

The format string is not a shell variable. `printf` interprets `%s` and `\n` after Bash has passed it the argument. Common mistakes include forgetting the argument for `%s`, putting the changing value into an unquoted format string, or omitting `\n` and wondering why the next prompt appears on the same line.

### Single and double quotes

Single quotes preserve their contents literally: Bash does not expand variables or run command substitutions inside them. Double quotes preserve the result as one argument while allowing variables and command substitutions to expand.

```bash
printf 'Literal text: %s\n' '$SHELL'
printf 'Expanded value: %s\n' "$SHELL"
```

Expected output has a literal `$SHELL` on the first line and the value of the `SHELL` environment variable on the second. The exact value varies.

Single quotes are useful for fixed text and format strings. Double quotes are useful around variable expansions and command substitutions, because they preserve spaces and prevent accidental splitting into multiple arguments. In the first command, `'$SHELL'` is not expanded; in the second, `"$SHELL"` is. A frequent mistake is using single quotes when intending expansion or leaving a variable unquoted when its value may contain spaces.

### Command substitution: `$(command)`

Command substitution runs a command and replaces the `$(...)` expression with that command's output:

```bash
printf 'Host: %s\n' "$(hostname)"
```

Here `$(hostname)` runs the `hostname` command. Its output becomes the argument to `%s`; double quotes keep that output together as one argument. The expected output is `Host: ` followed by the computer's hostname.

The `$(` characters begin the substitution, `hostname` is the command, and `)` ends the substitution. A common mistake is leaving out a parenthesis or forgetting the double quotes around the substitution when it is used as an argument. Detailed command-substitution patterns are covered in a later lesson.

### Backslash line continuation

A backslash immediately followed by a physical newline continues a command on the next line:

```bash
printf '%s\n' \
    'First line' \
    'Second line'
```

The backslash escapes the newline, so Bash reads the next physical line as part of the same command. Each quoted line is an argument to `printf`; `%s\n` is applied to each argument.

Expected output:

```text
First line
Second line
```

Do not put spaces after the backslash. A space after it means the backslash escapes that space instead of the newline, and the command may fail or behave unexpectedly. Line continuation is a readability aid; it does not start a new command.

### 1. `echo "$SHELL"` — inspect the configured shell setting

```bash
echo "$SHELL"
```

- **Purpose:** Prints the value of the `SHELL` environment variable.
- **Syntax:** `echo [text ...]`. Here `echo` is a shell built-in on Bash; no option is used, and `"$SHELL"` is one quoted argument containing the variable's value.
- **Special variable:** `SHELL` is an environment variable that usually reflects the user's configured login shell. `$SHELL` asks Bash to substitute its value. The double quotes preserve the value as one argument and preserve spaces; they do not make `echo` identify the running process.
- **Expected output:** A configured shell path, such as `/bin/bash`, `/bin/zsh`, or a Git Bash path.
- **Practical usage:** See which shell path the account environment declares, for example when discussing a user's login configuration.
- **Common mistake:** Assuming this always identifies the shell currently running. It identifies the **configured shell value**, which may not match the current process. Shells started from another shell, scripts, VS Code, or a terminal can behave differently.

`echo` implementations differ slightly in how some options or backslash sequences are interpreted. For predictable formatted output in scripts, `printf` is often preferable; this introductory check uses the requested simple `echo` form.

### 2. `echo "$BASH_VERSION"` — identify the running Bash version

```bash
echo "$BASH_VERSION"
```

- **Purpose:** Prints Bash's version variable when the current shell is Bash.
- **Syntax:** `echo [text ...]`; no option is used. `"$BASH_VERSION"` is the quoted argument.
- **Special variable:** `BASH_VERSION` is set by Bash. In a non-Bash shell it may be unset, so the command can print a blank line.
- **Expected output:** A version string, for example `5.x.y(1)-release`; the exact value depends on the installed Bash.
- **Practical usage:** Check which Bash interpreter is currently executing commands or a script.
- **Common mistake:** Treating a blank result as proof that Bash is broken. First check whether the current shell is Bash.

### 3. `ps -p $$` — inspect the current shell process

```bash
ps -p $$
```

- **Purpose:** Asks `ps` to show a process whose ID matches the current shell's process ID.
- **Syntax:** `ps [options]`; `-p` selects a process ID, and the next argument is the ID.
- **Option and special variable:** `-p` takes a PID argument. `$$` is expanded by the shell to its process ID before `ps` starts; it is not a `ps` option.
- **Expected output:** A process-list header and a row for a shell process. Column names and process-name formatting vary between Linux and macOS.
- **Practical usage:** Help identify the process associated with the current shell session.
- **Common mistake:** Running `ps -p $$` inside a script and assuming it always identifies the parent interactive shell. In a script, Bash runs as the script's shell process. Also, do not type `$$` into a process-ID field expecting the program to interpret it; the shell expansion happens before the command runs.

For teaching purposes, compare the process result with `echo "$SHELL"` and `echo "$BASH_VERSION"`: they answer different questions.

### 4. `command -v bash` — locate Bash resolution

```bash
command -v bash
```

- **Purpose:** Asks the shell how it would resolve the command name `bash`.
- **Syntax:** `command [option] name`; `command` is a shell built-in and `-v` requests a description of the resolved command; `bash` is the command-name argument.
- **Option:** `-v` is not an argument to the Bash executable; it is an option to the `command` built-in.
- **Expected output:** A path such as `/usr/bin/bash`, `/bin/bash`, or a Git installation path. If Bash is not found, it prints no path and returns a nonzero status.
- **Practical usage:** Check which Bash a command such as `bash script.sh` is likely to start from this shell's `PATH`.
- **Common mistake:** Assuming the result proves every Bash installation or script interpreter uses that path. A script shebang and a full-path invocation can select another interpreter.

`PATH` is the ordered list of directories searched for executable commands. Command resolution is broader than a simple PATH lookup: a shell can resolve aliases, functions, and built-ins, use a cached executable path, or search directories in `PATH`. `command -v` asks the current shell how it resolves the supplied name; with `bash` as the name, it commonly prints a path, but may describe another kind of resolution if a name is shadowed. The exact resolution behavior depends on the shell.

### 5. `bash --version` — display Bash version information

```bash
bash --version
```

- **Purpose:** Normally starts the Bash executable found through command resolution and asks it to print version information. In an interactive shell, an alias or function named `bash` could affect how the command is invoked.
- **Syntax:** `bash [option] [script or command]`; `--version` is an option to Bash and does not require an additional argument.
- **Expected output:** A version line and license/copyright information. Text and version numbers vary.
- **Practical usage:** Verify the Bash version available under the command name `bash`.
- **Common mistake:** Believing this necessarily reports the Bash shell currently running your terminal. It reports the executable that the shell resolves for the new `bash` command. Compare it with `$BASH_VERSION` when appropriate.

On macOS this command may start Apple's Bash 3.2 at `/bin/bash` or a newer Homebrew Bash, depending on PATH and command resolution. Check `command -v bash` and compare the explicit `/bin/bash --version` when necessary. Do not remove or replace Apple's Bash. On Windows run the command in Git Bash; PowerShell does not provide Bash by default.

### Exit status: what “success” means

Every command finishes with an exit status. By convention, status `0` means that command reports success; a non-zero value means it reports some kind of failure or other condition. The shell's special variable `$?` contains the status of the most recently completed command:

```bash
hostname
printf 'Previous command status: %s\n' "$?"
```

If `hostname` succeeds, the second line will usually print `Previous command status: 0`. In this simple example, `printf` receives `$?` as its string argument. A common mistake is running another command before checking `$?`, because then `$?` refers to that newer command instead.

A script's final status is not proof that every command inside it succeeded. For example, a later successful `printf` can become the script's final status even if an earlier information command failed and the script did not check it. Reliable failure handling is taught in later lessons; for now, understand that a zero status reports only the status that was returned at the point being checked.

### 6. `whoami` — print the effective account name

```bash
whoami
```

- **Purpose:** Prints the username associated with the current effective user ID.
- **Syntax:** `whoami [option]`; no option or argument is used here.
- **Expected output:** A username such as `student`.
- **Practical usage:** Confirm which account a command is running as before performing administrative work.
- **Common mistake:** Treating this as a complete authorization check. It does not show all group memberships or prove permission to perform a particular operation. Later lessons introduce identity and privilege validation.

### 7. `hostname` — print the system hostname

```bash
hostname
```

- **Purpose:** Prints the system's configured network hostname.
- **Syntax:** `hostname [option] [name]`; with no option or argument, it queries the current hostname. Supplying a name can attempt to change the hostname on some systems and requires privileges, so do not supply one in this lesson.
- **Expected output:** A host label such as `linux-lab-01`; the actual output depends on the machine.
- **Practical usage:** Confirm which host you are inspecting, especially when connected to a remote lab.
- **Common mistake:** Assuming the displayed short hostname is a complete DNS name or a unique identity in every network. Follow your lab's host-identification guidance.

### 8. `pwd` — print the working directory

```bash
pwd
```

- **Purpose:** Prints the current working directory.
- **Syntax:** `pwd [option]`; no option or argument is used here.
- **Expected output:** An absolute directory path such as `/home/student/workshop`.
- **Practical usage:** Check where commands will read or create relative-path files.
- **Common mistake:** Assuming the current directory is the same as the script's directory. It is the directory from which the command or script was launched, unless the script changes it.

### 9. `date` — display local date and time

```bash
date
```

- **Purpose:** Prints the system's current date and time using the configured locale and timezone.
- **Syntax:** `date [option] [+format]`; no option or format argument is used here.
- **Expected output:** A human-readable date/time line; exact format and timezone vary.
- **Practical usage:** Timestamp an administrative observation or check whether the system clock appears reasonable.
- **Common mistake:** Assuming the output is UTC or that the system clock is correct. Check the system's timezone and approved time-synchronization configuration when accuracy matters.

### 10. `uname -s` — identify the operating-system kernel name

```bash
uname -s
```

- **Purpose:** Prints the kernel name reported by the system.
- **Syntax:** `uname [option]`; `-s` requests the kernel name and takes no additional argument.
- **Expected output:** `Linux` on the Linux lab, `Darwin` on macOS, or `MINGW64_NT-...`/similar in Git Bash, depending on version.
- **Practical usage:** A quick platform check before running platform-specific commands.
- **Common mistake:** Treating `uname -s` as the Linux distribution name or version. It reports the kernel/operating-system name, not whether Linux is RHEL, Rocky Linux, or AlmaLinux. Distribution identification uses other files and tools in a later lesson.

## Live classroom demonstrations

These are **required classroom demonstrations**. Predict the result before running each command, then compare your prediction with the output.

### Demonstration A: shell and Bash

```bash
echo "$SHELL"
echo "$BASH_VERSION"
ps -p $$
command -v bash
bash --version
```

Discuss which commands describe configuration, which inspect the current process, and which start a new Bash process. A non-Bash interactive shell may leave `$BASH_VERSION` empty.

### Demonstration B: administrator's read-only system snapshot

```bash
whoami
hostname
pwd
date
uname -s
```

This short sequence is observational only: it does not create accounts, change files, or modify system settings.

### Demonstration C: run a script

From the repository root, run:

```bash
bash 01-lessons/bash/01-introduction-to-bash-scripting/examples/01-hello-world.sh
```

`bash` starts the Bash interpreter; the following argument is the script path. This form does not require the script's executable bit. The script's shebang will be covered in the next lesson.


## Troubleshooting

| Symptom | Likely explanation | Safe next step |
|---|---|---|
| `echo "$BASH_VERSION"` prints a blank line | The current interactive shell may not be Bash. | Run `command -v bash`, then compare with `bash --version`. Use `bash script.sh` to run a Bash script. |
| `command -v bash` prints nothing | Bash is not found in the current `PATH`, or the terminal environment is unexpected. | Confirm the terminal type and follow the platform setup guide. Do not edit system paths without understanding the change. |
| `bash --version` differs from the version you expected | PATH resolves to another Bash installation. | Check `command -v bash`; compare the explicit interpreter path if your platform guide provides one. |
| `ps -p $$` output does not match `$SHELL` | `$SHELL` is an environment variable and usually reflects the configured login shell; `ps -p $$` inspects the current process. | Treat these as different observations. `$BASH_VERSION` reports the version only when the current interpreter is Bash. |
| `command -v bash` differs from `bash --version` | `command -v` asks the current shell how it resolves `bash`; `bash --version` normally invokes the resolved Bash executable and asks the new process for its version. An interactive alias or function can affect invocation; cached paths or PATH order can affect executable lookup. | Check the terminal shell and run `type -a bash` in Bash or `whence -a bash` in Zsh to inspect all matching aliases, functions, built-ins, or command paths. In these commands, `-a` asks for all matches. Output varies by shell. |
| `bash: command not found` or `/usr/bin/env: bash: No such file or directory` | Bash is absent from `PATH`, the path is wrong, or the script has Windows CRLF line endings that affected its shebang. | Check `command -v bash`; on Windows save the script with LF line endings in VS Code, then retry from Git Bash or the Linux lab. |
| macOS shows Bash 3.2 in one place and a newer version elsewhere | macOS may include Apple's Bash 3.2 and a separate Homebrew Bash. | Compare `/bin/bash --version`, `command -v bash`, and `bash --version`; do not replace Apple's system Bash. See the [macOS Bash guide](../../../00-getting-started/macos/bash-installation.md). |
| Zsh keeps finding an old command path after PATH changes | Zsh may cache command locations. | Run `rehash` in Zsh to refresh its command table, then run `command -v bash` again. `rehash` has no option or argument in this use. |
| Bash keeps finding an old command path after PATH changes | Bash may cache command locations. | Run `hash -r` in Bash to clear its command hash table, then run `command -v bash` again. `hash` is a Bash built-in; `-r` requests clearing all remembered command locations. |
| `system_report.sh` displays unexpected `^M` or the interpreter name appears to include a carriage return | The file may use Windows CRLF line endings. | In VS Code, select `LF` in the status bar's line-ending control and save. Rerun `bash -n` and the script. Avoid bulk-converting unrelated files. |
| `uname -s` shows `Darwin` or a Git Bash name | The command ran on macOS or Windows Git Bash, not the Linux lab. | Connect to the assigned Linux host and run the command in that remote session. |
| `bash: ...: No such file or directory` | The path is incorrect or the command was run from a different directory. | Run `pwd`, return to the repository root, or use the correct relative path. |
| `Permission denied` when running a script directly | The executable permission may not be set. | For this lesson use `bash path/to/script.sh`; executable permissions are covered next. |

Do not “fix” an observational command by changing the hostname, account, permissions, or system configuration. Identify the environment first and ask the instructor or administrator when access or setup is unexpected.

## Knowledge check

Answer in your own words:

1. What is the difference between a terminal and a shell?
2. What is Bash, and what can a Bash script contain?
3. What is one difference between an interactive and a non-interactive shell?
4. Why is automating a repeated task useful to a Linux System Administrator?
5. Why does automation still require testing and review?
6. What does `SHELL` tell you, and why may it not identify the currently running shell?
7. What does `BASH_VERSION` report, and when might it be empty?
8. What does `ps -p $$` inspect? What does `$$` expand to?
9. Why does `uname -s` not identify an RHEL-compatible distribution release?
10. Give one kind of task that suits Bash and one situation where another tool may be a better choice.

## Copilot learning prompts

Use Copilot as an optional learning aid. Do not paste credentials, private keys, or sensitive account data.

1. “Explain the difference between a terminal, a shell, Bash, and the Linux kernel using a Linux administrator's example.”
2. “Explain why `$SHELL` may differ from the current shell process. Interpret `echo "$SHELL"`, `echo "$BASH_VERSION"`, and `ps -p $$` separately.”
3. “For each command below, explain its purpose and likely output on Linux versus macOS: `whoami`, `hostname`, `pwd`, `date`, and `uname -s`.”
4. “Give me a harmless scenario where a Bash script is useful and identify when a configuration-management tool would be more appropriate.”
5. “Quiz me on this lesson one question at a time. Give hints before revealing an answer.”

Check Copilot's claims against command output and course materials. You are responsible for understanding every command you run.

## Lesson summary

- The terminal is the interface; the shell interprets commands; Bash is one widely used shell and scripting language.
- `$SHELL` describes a configured shell value and does not necessarily reveal the active shell process.
- Use `BASH_VERSION`, `ps -p $$`, `command -v bash`, and `bash --version` to answer different questions about Bash.
- Read-only commands can help identify the user, host, directory, date, and kernel name.
- Bash automation can make administration repeatable, but administrators must plan, test, validate, and review it.
- Complete the required `system_report.sh` exercise and checkpoint reviewed work with Git.
