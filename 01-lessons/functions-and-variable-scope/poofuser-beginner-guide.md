# Bash to the Future
## Beginner's Guide to Linux User Offboarding with Bash

**Project:** `poofuser.sh`  
**Level:** Beginner  
**Environment:** RHEL-compatible Linux lab

## 1. What are we building?

Imagine an employee leaves a company. A Linux administrator may need to prevent future logins, preserve the employee's files, delete the account, or remove its home directory. Instead of typing every command manually, we will build a Bash script that performs these tasks.

Our script supports the following operations:

| Command | Result |
|---|---|
| `sudo ./poofuser.sh john` | Expire John's account |
| `sudo ./poofuser.sh -a john` | Archive John's home and expire his account |
| `sudo ./poofuser.sh -d john` | Delete the account, preserve the home |
| `sudo ./poofuser.sh -da john` | Archive the home, delete the account, preserve the home |
| `sudo ./poofuser.sh -dr john` | Delete the account and home |
| `sudo ./poofuser.sh -dra john` | Archive the home, then delete the account and home |
| `sudo ./poofuser.sh -dra john alice` | Process two accounts |

The `-r` option requires `-d`. Account expiration is not the same as deleting an account or terminating existing sessions.

> Use only disposable accounts on your assigned lab. The finished script performs real deletion. Do not test it on your own account or a production server.

## 2. Prepare your environment

A terminal is a program that lets you enter commands. Bash is a shell that interprets those commands. A script is a text file containing commands that Bash can execute in order.

```bash
whoami
hostname
pwd
bash --version
```

`whoami` shows your username, `hostname` identifies the computer, `pwd` prints your current directory, and `bash --version` displays the Bash version.

Create a practice directory:

```bash
mkdir -p ~/bash-functions
cd ~/bash-functions
vi poofuser.sh
```

`mkdir -p` creates a directory and any missing parent directories. `~` represents your home directory. `cd` changes directories. `vi` opens a text editor. Press `i` to insert text, Escape to leave insert mode, then type `:wq` and press Enter to save and quit.

For the workshop Git workflow, edit in VS Code on your personal computer, commit and push to your personal fork, then pull into your Linux lab and test there. The terminal editor is an alternative for isolated practice. Do not mix uncommitted lab edits with a Git pull.

Check the archive tools:

```bash
command -v tar
command -v gzip
```

If either is missing, install it on your lab (with permission):

```bash
sudo dnf install -y tar gzip
```

`sudo` runs an authorized command with elevated privileges. `dnf` manages software packages on RHEL-compatible Linux. `install` requests installation and `-y` answers yes to confirmation prompts.

## 3. Your first script

Start with this small example:

```bash
#!/bin/bash
# Display a greeting
echo 'Hello, Linux administrator!'
```

- `#!/bin/bash` is the shebang. It selects Bash at that path when the script is executed directly.
- A line beginning with `#` is a comment, except for the special shebang.
- `echo` displays text.

Another common shebang is `#!/usr/bin/env bash`, which finds Bash using `PATH`. We use `/bin/bash` for our controlled Linux lab. Running `bash poofuser.sh` explicitly selects Bash regardless of the shebang.

```bash
chmod +x poofuser.sh
./poofuser.sh
```

`chmod +x` adds execute permission. `./` means the current directory. You can also run `bash poofuser.sh` without adding execute permission.

## 4. Variables, quotes and user input

A variable stores a value. Do not put spaces around the assignment operator.

```bash
ARCHIVE_DIR='/archive'
echo "$ARCHIVE_DIR"
echo "Archive location: ${ARCHIVE_DIR}"
```

Assigning `/archive` does not create the directory. `$ARCHIVE_DIR` and `${ARCHIVE_DIR}` expand the variable. Braces help separate the name from surrounding text.

```bash
name='John Smith'
printf '%s\n' "$name"
printf '%s\n' '$name'
```

Double quotes allow variable expansion while keeping spaces together. Single quotes preserve literal text. Unquoted expansions can undergo word splitting and filename expansion. `printf` prints formatted text, `%s` represents a string, and `\n` starts a new line.

```bash
IFS= read -r -p 'Enter a username: ' USERNAME
printf 'Username: %s\n' "$USERNAME"
```

`read` accepts input, `-r` preserves backslashes, `-p` displays a prompt, and `IFS=` prevents trimming surrounding whitespace. Our final script uses command-line arguments instead of interactive input so it can automate multiple accounts.

A shell variable is not automatically available to child processes. Try:

```bash
unset workshop_name
workshop_name='Bash to the Future'
bash -c 'echo "$workshop_name"'
export workshop_name
bash -c 'echo "$workshop_name"'
```

`unset` removes a variable, `bash -c` executes a command string in a child Bash process, and `export` makes the variable available to child processes.

## 5. Conditional statements and operators

A conditional statement lets Bash make a decision.

```bash
if [[ "$USERNAME" == 'john' ]]; then
    echo 'John selected'
else
    echo 'Another user selected'
fi
```

`if` begins the decision, `[[ ... ]]` evaluates a Bash condition, `then` begins the true branch, `else` handles the false branch, and `fi` closes the statement. Spaces around the operators and brackets matter.

| Operator | Meaning | Example condition |
|---|---|---|
| `-z` | String is empty | `[[ -z "$name" ]]` |
| `-n` | String is not empty | `[[ -n "$name" ]]` |
| `=` or `==` | Strings match | `[[ "$name" == 'john' ]]` |
| `!=` | Strings differ | `[[ "$name" != 'john' ]]` |
| `-eq` | Numbers equal | `[[ "$count" -eq 0 ]]` |
| `-ne` | Numbers differ | `[[ "$count" -ne 0 ]]` |
| `-gt` | Greater than | `[[ "$usage" -gt 80 ]]` |
| `-ge` | Greater than or equal | `[[ "$usage" -ge 80 ]]` |
| `-lt` | Less than | `[[ "$memory" -lt 500 ]]` |
| `-le` | Less than or equal | `[[ "$memory" -le 500 ]]` |
| `-d` | Directory exists | `[[ -d /home ]]` |
| `-f` | Regular file exists | `[[ -f /etc/hosts ]]` |
| `-e` | Path exists | `[[ -e /etc/hosts ]]` |
| `-r` | Readable by current process | `[[ -r /etc/hosts ]]` |
| `-w` | Writable by current process | `[[ -w /tmp ]]` |
| `-x` | Executable or searchable | `[[ -x /bin/bash ]]` |
| `-L` | Symbolic link | `[[ -L "$path" ]]` |
| `!` | Logical NOT | `[[ ! -d /missing ]]` |
| `&&` | Logical AND | `[[ -d /home && -r /home ]]` |
| `\|\|` | Logical OR | `[[ -z "$name" \|\| "$name" == root ]]` |

File permission tests depend on the process's privileges. `-f` does not check the validity of file contents. String comparisons are case-sensitive by default. In `[[ ]]`, an unquoted right-hand pattern such as `*.txt` can match filenames; quoting it makes it literal.

An empty string and an unset variable are different. `-z` normally treats both as empty when expanded. `${NAME-}` safely expands an unset variable to an empty string even with `set -u`. On Bash 4.2 or newer, `[[ -v NAME ]]` checks whether a variable is set. A string containing spaces is not empty.

Three ways to check a regular file:

```bash
test -f /etc/hosts
[ -f /etc/hosts ]
[[ -f /etc/hosts ]]
```

Each returns status 0 when true and 1 when false for this test. `test` has no closing bracket. `[ ]` requires its closing bracket as a separate argument. `[[ ]]` is Bash syntax.

### Practical example: disk usage

```bash
disk_usage=$(df -Ph / | awk 'NR==2 {print $5}' | tr -d '%')
if [[ "$disk_usage" -gt 80 ]]; then
    echo "WARNING: High disk usage: ${disk_usage}%"
else
    echo "OK: Disk usage: ${disk_usage}%"
fi
```

`df -h` displays human-readable filesystem sizes. `-P` keeps the output in a predictable format. `/` selects the root filesystem. The pipe `|` sends output to the next command. `awk` selects the second record (`NR==2`) and fifth field (`$5`). `tr -d '%'` removes the percent sign. `$(...)` captures command output into a variable. Exactly 80 does not trigger `-gt 80`.

### Practical example: available memory

```bash
available_memory=$(free -m | awk '/^Mem:/ {print $7}')
if [[ "$available_memory" -lt 500 ]]; then
    echo "WARNING: Low memory: ${available_memory} MiB available"
else
    echo "OK: ${available_memory} MiB available"
fi
```

`free -m` displays memory in MiB. `^Mem:` matches a line beginning with `Mem:`. On the lab's modern Linux output, field seven is available memory, which estimates memory available to new applications without swapping. It is different from completely unused memory. Exactly 500 does not trigger the warning. These two examples assume successful commands and numeric output; production monitoring must validate both.

## 6. Functions and stream redirection

A function groups commands under a reusable name.

```bash
usage() {
    echo "Usage: ${0} [-dra] USER [USERNAME]..." >&2
    exit 1
}
```

Defining a function does not execute it. Add `usage` on a separate line to call it for a temporary test. Remove that unconditional call afterward, or every execution will exit before doing useful work.

A global variable can be accessed throughout the script. A local variable belongs to a function's scope (and can be visible to functions it calls).

```bash
message='Global message'
show_message() {
    local message='Local message'
    echo "$message"
}
show_message
echo "$message"
```

Linux commands have three standard streams:

| Descriptor | Stream | Purpose |
|---|---|---|
| 0 | stdin | Input |
| 1 | stdout | Normal output |
| 2 | stderr | Errors and diagnostics |

`>&2` redirects normal output from that command to stderr. `>` writes output to a file, replacing its contents. `>>` appends. `2>` redirects errors. `/dev/null` discards data.

```bash
./poofuser.sh > output.txt 2> error.log
cat error.log
```

`cat` displays file contents. `>/dev/null 2>&1` discards both output streams; order matters because stderr is redirected to the current stdout destination.

## 7. Arguments and exit statuses

For `./poofuser.sh -dra john alice`:

| Expression | Value |
|---|---|
| `$0` | `./poofuser.sh` |
| `$1` | `-dra` |
| `$2` | `john` |
| `$3` | `alice` |
| `$#` | `3` |
| `"$@"` | Each argument separately |

The brackets in `[-dra]` in a usage message mean optional flags. Do not type the brackets. The ellipsis means additional usernames are allowed.

```bash
if [[ "$#" -eq 0 ]]; then
    usage
fi
```

`exit 1` ends the script with a failure status. `return 1` exits a function rather than the entire script. `echo $?` shows the status of the immediately preceding command. Status 0 means success, 1 is commonly used for failure, and 127 means command not found.

## 8. Process options with getopts

Start with three flags, stored as strings:

```bash
DELETE_USER=false
REMOVE_HOME=false
ARCHIVE_HOME=false

while getopts dra OPTION; do
    case "$OPTION" in
        d) DELETE_USER=true ;;
        r) REMOVE_HOME=true ;;
        a) ARCHIVE_HOME=true ;;
        *) usage ;;
    esac
done
shift "$((OPTIND - 1))"
```

`while` repeats while its condition succeeds. `getopts` reads short options one at a time. `dra` lists accepted option letters, none of which takes a value. `OPTION` stores the current letter. `case` selects a matching branch, `;;` ends that branch, `*` handles anything else, and `esac` closes the case. `done` closes the loop.

`OPTIND` is the index of the next argument to process. `$((...))` performs arithmetic. `shift` removes processed arguments from the positional parameter list.

For `-dra john alice`, getopts reads d, r and a, then `shift` removes the combined option argument. `"$@"` now contains only john and alice.

The strings `true` and `false` here are flags, not a special Bash Boolean data type. We compare them explicitly.

## 9. Root privileges and account information

```bash
if [[ "$EUID" -ne 0 ]]; then
    echo 'ERROR: Please run this script as root.' >&2
    exit 1
fi
```

`EUID` is the effective user ID. Root has UID 0. The script needs elevated privileges to manage local accounts and access their files.

Create a disposable user after confirming the name is unused:

```bash
id john
sudo useradd -m john
id john
ls -ld /home/john
```

`id` shows user and group identifiers. `useradd -m` creates an account and its home directory. `ls -l` displays detailed information; `-d` displays the directory itself rather than its contents.

Local accounts are recorded in `/etc/passwd`. Example:

```text
john:x:1385:1385::/home/john:/bin/bash
```

The seven colon-separated fields are username, password placeholder, UID, GID, comment, home directory and login shell. The password hash is normally stored in `/etc/shadow`, not here.

```bash
USER_RECORD=$(awk -F: -v user="$USERNAME" '$1 == user {print; exit}' /etc/passwd)
USER_ID=$(echo "$USER_RECORD" | cut -d ':' -f 3)
HOME_DIR=$(echo "$USER_RECORD" | cut -d ':' -f 6)
```

`awk -F:` sets the field separator to a colon. `-v` passes a Bash value into awk. `$1` inside the single-quoted awk program means the first field, not Bash's first argument. `print` outputs the matching record; `exit` stops awk. `cut -d ':'` selects the colon delimiter and `-f` selects a field number.

The script checks for an empty record, protects UIDs below 1000 (the assumed lab convention), and refuses to process the account identified by `SUDO_USER`. UID thresholds alone are not a complete service-account protection policy.

## 10. Process multiple users with a for loop

```bash
for USERNAME in john alice bob; do
    echo "Processing ${USERNAME}"
done
```

The loop executes once for each name. In our script, replace the fixed list with `"$@"` to process each remaining argument separately.

If you type only `for USERNAME in "$@"; do` at the terminal, Bash displays `>` because it is waiting for the rest of the loop. Complete it with commands and `done`, or press Ctrl+C to cancel.

```bash
EXIT_STATUS=0
for USERNAME in "$@"; do
    if [[ "$USERNAME" == 'fakeuser' ]]; then
        EXIT_STATUS=1
        continue
    fi
    echo "Processing $USERNAME"
done
exit "$EXIT_STATUS"
```

`continue` skips the current iteration, not the entire script. The status variable remembers any failure even if later users succeed. `break`, by contrast, exits the loop entirely.

## 11. Archive and protect user data

```bash
sudo mkdir -p -m 700 /archive
sudo ls -ld /archive
sudo stat -c '%U:%G %a' /archive
```

`-m 700` sets permissions when creating the directory. It does not change an existing directory. `stat -c` prints selected metadata: `%U` owner name, `%G` group name, `%a` numeric permissions. `%u` is the numeric owner UID.

| Permission | Meaning |
|---|---|
| 4 | Read |
| 2 | Write |
| 1 | Execute (search for directories) |
| 700 | Owner can read, write and search; group and others have no access |
| 600 | Owner can read and write; group and others have no access |

If `/archive` is your dedicated lab directory and is not a symbolic link, correct existing permissions with `sudo chown root:root /archive` and `sudo chmod 700 /archive`. `chown` changes ownership; `chmod` changes permissions.

```bash
ARCHIVE_FILE=$(mktemp "/archive/john-$(date +%F)-XXXXXX.tar.gz")
```

Run this example only in a shell with permission to write `/archive`, or use the final script with sudo. `date +%F` produces YYYY-MM-DD. `mktemp` creates a uniquely named file, normally with mode 600 or more restrictive permissions. The X characters are replaced with random characters.

```bash
sudo tar -czf /archive/example-john.tar.gz -C / home/john
sudo tar -tzf /archive/example-john.tar.gz
```

Use an existing disposable account for this demonstration. The fixed example archive name is for illustration; the final script uses `mktemp` to avoid overwriting earlier archives.

| tar option | Meaning |
|---|---|
| `-c` | Create an archive |
| `-z` | Compress or decompress using gzip |
| `-f` | Use the specified archive filename |
| `-C` | Change directory before processing files |
| `-t` | List archive contents |
| `-x` | Extract archive contents |

`${HOME_DIR#/}` removes one leading slash from the home path. This stores `home/john` rather than an absolute path. Listing an archive verifies readability, not that every original file was captured or that recovery is complete. If archive creation or listing fails, the script skips account deletion for that user.

## 12. Expire or delete an account

```bash
sudo chage -E 0 john
sudo chage -l john
```

`chage -E 0` sets the account expiration date to the start of the Unix epoch, January 1, 1970. `-l` lists account aging information. This expires the account for services that enforce account expiration; it does not terminate existing sessions. The account and files remain.

```bash
sudo userdel john
```

`userdel` deletes the account but normally leaves its home directory. Remaining files retain numeric UIDs and GIDs. A later account may reuse those IDs, so administrators must manage orphaned files carefully.

```bash
sudo userdel -r john
```

`-r` also removes the home directory and mail spool. These are alternative demonstrations: do not run both against the same already-deleted account. Never use force to bypass a failed deletion in this exercise.

## 13. Complete reference script

Build and test each earlier section before comparing your work with this reference. The following is the classroom version used in the walkthrough.

```bash
#!/bin/bash

ARCHIVE_DIR='/archive'
DELETE_USER=false
REMOVE_HOME=false
ARCHIVE_HOME=false
EXIT_STATUS=0

usage() {
    echo "Usage: ${0} [-dra] USER [USERNAME]..." >&2
    echo 'Disable a local Linux account.' >&2
    echo '-d Delete the user account.' >&2
    echo '-r Remove the home directory associated with the account.' >&2
    echo "-a Archive the user's home directory in ${ARCHIVE_DIR}." >&2
    exit 1
}

if [[ "$#" -eq 0 ]]; then
    usage
fi

if [[ "${EUID}" -ne 0 ]]; then
    echo 'ERROR: Please run this script as root.' >&2
    exit 1
fi

while getopts dra OPTION; do
    case "${OPTION}" in
        d) DELETE_USER=true ;;
        r) REMOVE_HOME=true ;;
        a) ARCHIVE_HOME=true ;;
        *) usage ;;
    esac
done
shift "$((OPTIND - 1))"

if [[ "$#" -eq 0 ]]; then
    usage
fi

if [[ "${REMOVE_HOME}" == true && "${DELETE_USER}" == false ]]; then
    echo 'ERROR: The -r option requires the -d option.' >&2
    exit 1
fi

if [[ "${ARCHIVE_HOME}" == true ]]; then
    for COMMAND in tar gzip; do
        if ! command -v "${COMMAND}" >/dev/null 2>&1; then
            echo "ERROR: ${COMMAND} is not available." >&2
            exit 1
        fi
    done
fi

for USERNAME in "$@"; do
    echo "Processing user: ${USERNAME}"

    USER_RECORD=$(awk -F: -v user="${USERNAME}" \
        '$1 == user {print; exit}' /etc/passwd)

    if [[ -z "${USER_RECORD}" ]]; then
        echo "ERROR: Local user ${USERNAME} does not exist." >&2
        EXIT_STATUS=1
        continue
    fi

    USER_ID=$(echo "${USER_RECORD}" | cut -d ':' -f 3)
    HOME_DIR=$(echo "${USER_RECORD}" | cut -d ':' -f 6)

    if [[ "${USER_ID}" -lt 1000 ]]; then
        echo "ERROR: Cannot process protected account ${USERNAME}." >&2
        EXIT_STATUS=1
        continue
    fi

    if [[ "${USERNAME}" == "${SUDO_USER:-root}" ]]; then
        echo 'ERROR: Cannot process your own account.' >&2
        EXIT_STATUS=1
        continue
    fi

    echo "User ${USERNAME} exists."
    echo "Home directory: ${HOME_DIR}"

    if [[ "${ARCHIVE_HOME}" == true || "${REMOVE_HOME}" == true ]]; then
        if [[ ! -d "${HOME_DIR}" || -L "${HOME_DIR}" ||
              "${HOME_DIR}" != "/home/${USERNAME}" ]]; then
            echo 'ERROR: Invalid or missing home directory.' >&2
            EXIT_STATUS=1
            continue
        fi
    fi

    if [[ "${ARCHIVE_HOME}" == true ]]; then
        if ! mkdir -p -m 700 "${ARCHIVE_DIR}"; then
            echo 'ERROR: Cannot create archive directory.' >&2
            EXIT_STATUS=1
            continue
        fi

        if [[ -L "${ARCHIVE_DIR}" ]] ||
           [[ "$(stat -c '%u:%a' "${ARCHIVE_DIR}")" != '0:700' ]]; then
            echo 'ERROR: Archive directory must be root-owned with permissions 700.' >&2
            EXIT_STATUS=1
            continue
        fi

        if ! ARCHIVE_FILE=$(mktemp \
            "${ARCHIVE_DIR}/${USERNAME}-$(date +%F)-XXXXXX.tar.gz"); then
            echo 'ERROR: Cannot create archive file.' >&2
            EXIT_STATUS=1
            continue
        fi

        echo "Archiving ${HOME_DIR}..."
        if tar -czf "${ARCHIVE_FILE}" -C / "${HOME_DIR#/}"; then
            if tar -tzf "${ARCHIVE_FILE}" >/dev/null; then
                echo 'SUCCESS: Archive created and verified.'
                echo "Archive location: ${ARCHIVE_FILE}"
            else
                echo 'ERROR: Archive verification failed.' >&2
                EXIT_STATUS=1
                continue
            fi
        else
            echo 'ERROR: Archive creation failed.' >&2
            rm -f -- "${ARCHIVE_FILE}"
            EXIT_STATUS=1
            continue
        fi
    fi

    if [[ "${DELETE_USER}" == true ]]; then
        if [[ "${REMOVE_HOME}" == true ]]; then
            echo "Deleting ${USERNAME} and home directory..."
            if userdel -r -- "${USERNAME}"; then
                echo 'SUCCESS: Account and home directory deleted.'
            else
                echo 'ERROR: Account removal failed or was incomplete.' >&2
                EXIT_STATUS=1
                continue
            fi
        else
            echo "Deleting account ${USERNAME}..."
            if userdel -- "${USERNAME}"; then
                echo 'SUCCESS: Account deleted.'
            else
                echo 'ERROR: Account deletion failed.' >&2
                EXIT_STATUS=1
                continue
            fi
        fi
    else
        echo "Disabling account ${USERNAME}..."
        if chage -E 0 -- "${USERNAME}"; then
            echo 'SUCCESS: Account expired.'
        else
            echo 'ERROR: Failed to disable account.' >&2
            EXIT_STATUS=1
            continue
        fi
    fi
    echo
done

if [[ "${EXIT_STATUS}" -eq 0 ]]; then
    echo 'All requested operations completed successfully.'
else
    echo 'One or more operations failed.' >&2
fi
exit "${EXIT_STATUS}"
```

### Additional expressions in the reference

- `${SUDO_USER:-root}` uses `root` if SUDO_USER is unset or empty.
- `if ! command ...` enters the error branch when the command fails.
- `command -v` checks how a command is found.
- `--` ends option parsing for commands that support it, so subsequent values are treated as operands.
- `rm -f -- "$ARCHIVE_FILE"` removes the failed archive without prompting. Never substitute a broad path or wildcard.
- `stat -c '%u:%a'` must return `0:700` for the archive directory to pass the check.
- A failed archive verification leaves the suspect archive in place for inspection; it must not be treated as a valid backup.

## 14. Build the script in stages

Do not begin by running the entire destructive script. Use these checkpoints:

1. Define the usage function. Call it temporarily and verify the message and status 1.
2. Remove the unconditional call. Add the argument-count condition. With arguments the script may produce no output yet. That is expected.
3. Add getopts, shift and temporary echo statements to show flags and usernames. Test `-dra john` and `-d john`.
4. Add root and local-account validation. Test a nonexistent account. Do not add deletion yet.
5. Add archive creation and verification. Confirm the archive with `sudo tar -tzf` using the filename printed by the script.
6. Replace temporary flag displays with account expiration and deletion logic. Test only disposable users.
7. Add final status reporting. Validate multiple users and partial failures.

After every stage run `bash -n poofuser.sh`. For debugging a non-destructive stage, use `bash -x poofuser.sh -dra john`. `-x` traces commands as they execute; it is not a dry run. Do not trace secrets or run destructive stages merely to inspect them.

## 15. Functional testing

Use fresh disposable account names for each test. Check `id NAME` first and do not reuse existing accounts or home directories. Create accounts with `sudo useradd -m NAME` only when the name and home path are unused.

```bash
bash -n poofuser.sh
echo $?
chmod +x poofuser.sh
```

`bash -n` parses the script without executing it. It cannot prove that the commands will work. ShellCheck static analysis was intentionally skipped in this walkthrough because the tool was unavailable. It is not a confirmed pass.

| Test account | Run after creating account | Expected outcome |
|---|---|---|
| alice | `sudo ./poofuser.sh alice` | Expired, home remains |
| testdelete | `sudo ./poofuser.sh -d testdelete` | Deleted, home remains |
| charlie | `sudo ./poofuser.sh -a charlie` | Archive, expired account |
| david | `sudo ./poofuser.sh -dr david` | Account and home removed |
| eric | `sudo ./poofuser.sh -dra eric` | Archive, account and home removed |
| testuser01 and testuser02 | `sudo ./poofuser.sh -dra testuser01 testuser02` | Both processed |

Immediately after each script invocation run `echo $?`. Then verify with `id NAME`, `ls -ld /home/NAME`, `sudo chage -l NAME` for accounts that remain, and `sudo ls -lh /archive/`. `ls -h` displays human-readable sizes.

Example observed full offboarding result:

```text
Processing user: eric
User eric exists.
Home directory: /home/eric
Archiving /home/eric...
SUCCESS: Archive created and verified.
Archive location: /archive/eric-2026-12-08-S6E2xZ.tar.gz
Deleting eric and home directory...
SUCCESS: Account and home directory deleted.

All requested operations completed successfully.
```

Your filename and date will differ. `id eric` and `ls -ld /home/eric` should report that the account and directory are absent.

### Partial failure test

Create fresh employee01 and employee02 accounts, and confirm fakeuser does not exist.

```bash
sudo ./poofuser.sh -dra employee01 fakeuser employee02
echo $?
```

The observed result was that employee01 and employee02 were archived and deleted, fakeuser produced an error, and the final exit status was 1. A successful last operation does not erase an earlier failure.

### Additional negative tests

These are proposed tests, not all verified during the workshop. Use a disposable lab and inspect the script's protections before attempting privileged tests.

| Command | Expected result |
|---|---|
| `sudo ./poofuser.sh` | Usage, status 1 |
| `./poofuser.sh alice` as a regular user | Root requirement, status 1 |
| `sudo ./poofuser.sh -z alice` | Invalid option, status 1 |
| `sudo ./poofuser.sh -r alice` | Invalid combination, status 1 |
| `sudo ./poofuser.sh -d fakeuser` | Missing user, status 1 |

Review the UID and own-account protections without targeting real administrator accounts. Test archive failures with disposable accounts and an isolated lab archive path rather than changing shared storage permissions.

## 16. Restore archived files

Restoring into a separate directory avoids overwriting original files. Use a fresh, root-controlled destination. The following uses the actual Eric archive from the workshop; substitute your own filename.

```bash
sudo mkdir -p -m 700 /restore-test
sudo tar -xzf /archive/eric-2026-12-08-S6E2xZ.tar.gz -C /restore-test
sudo ls -la /restore-test/home/eric/
```

`ls -a` includes hidden files. The observed restoration contained `.bash_logout`, `.bash_profile`, and `.bashrc`. Numeric UID/GID values appeared because Eric's account was deleted. Extraction restores files, not the account itself. Only extract trusted archives into a safe destination.

## 17. Troubleshooting the errors we encountered

| Symptom | Explanation | Action |
|---|---|---|
| Script prints nothing | Function defined but not called, or no action added yet | Add a temporary call or debug output |
| Usage appears every time | Unconditional `usage` call exits early | Call usage only when arguments are invalid |
| Typed `[-dra]` | Brackets are documentation notation | Use `-dra` without brackets |
| `tar: command not found` | Archive tool unavailable | Install tar and gzip; check PATH |
| Archive directory must be root-owned with permissions 700 | Existing directory did not meet the check | Inspect with stat; correct dedicated lab directory |
| `ls: cannot open directory ... Permission denied` | Regular user cannot access mode 700 root directory | Use authorized `sudo ls -lh /archive/` |
| `sudo: ll: command not found` | ll is usually a shell alias, not an executable | Use `type ll` to inspect it; use sudo ls -lh |
| `id: ... no such user` | Account cannot be found | Expected after successful deletion |
| Local user bob does not exist, but home remains | Account already absent; files retain numeric ownership | Retest with a fresh disposable account |
| Terminal shows `>` | Bash is waiting for a complete statement | Finish with done or cancel with Ctrl+C |
| `shellcheck: command not found`, status 127 | Static analysis tool unavailable | Recorded as skipped in this walkthrough |

Use `cat -n poofuser.sh` to display numbered lines. `bash -x` can help locate an unexpected function call, but executes commands. Use `bash -n` first for safe syntax checking.

## 18. Save your work with Git

On your personal computer, from your cloned personal fork, save your script in the assigned project location. This example assumes `07-final-project/poofuser.sh` is the intended path. Verify your branch and remote first.

```bash
git status
git branch --show-current
git remote -v
git add 07-final-project/poofuser.sh
git diff --cached
git commit -m "Complete Linux user offboarding project"
git push origin main
```

`git status` shows changes. `git branch --show-current` shows the current branch. `git remote -v` displays remote URLs; origin should be your personal fork. `git add` stages the selected file. `git diff --cached` reviews staged changes. `git commit -m` records a snapshot with a message. `git push` uploads commits. The example assumes you are on main.

On the Linux lab, enter your clone, confirm it is clean and on main, then run:

```bash
git status
git branch --show-current
git pull --ff-only origin main
bash -n 07-final-project/poofuser.sh
```

`--ff-only` permits only a fast-forward update, avoiding an unexpected merge commit. Correct errors on your personal computer, commit and push again, then pull into the lab. Never commit archived user data, credentials or sensitive account records.

## 19. Knowledge check

1. Why does defining a function not display anything?
2. What is the difference between `$0`, `$#` and `"$@"`?
3. Why do we quote variable expansions?
4. What does `getopts dra OPTION` do?
5. Why must we shift after processing options?
6. Why does the script check EUID?
7. What is the difference between `-d` as a script option and `-d` inside `[[ ]]`?
8. Why do we archive before deleting?
9. Why does `mkdir -p -m 700` not repair an existing directory?
10. Why does the final status remain 1 when a later user succeeds?
11. What is the difference between account expiration and deletion?
12. Why can a deleted user's home show a numeric owner?

### Answers

1. A function must be called. 2. Script name, argument count, separate arguments. 3. Preserve values and prevent unwanted splitting and globbing. 4. Parse short options d, r and a. 5. Leave only usernames for the loop. 6. Account operations require elevated privileges. 7. The script option requests deletion; the file test checks for a directory. 8. Preserve data before destructive operations. 9. The mode applies to newly created directories. 10. The aggregate status remembers a failure. 11. Expiration leaves the account present; deletion removes its account record. 12. Files store numeric ownership identifiers.

## 20. Completion checklist and limitations

- [ ] Explain the script without reading the reference word for word.
- [ ] Demonstrate usage and option parsing.
- [ ] Pass Bash syntax validation.
- [ ] Demonstrate expiration, deletion, home preservation and removal.
- [ ] Create and inspect a protected archive.
- [ ] Restore files into a separate directory.
- [ ] Process multiple users and demonstrate partial failure.
- [ ] Explain exit statuses 0, 1 and 127.
- [ ] Save the project to your personal Git repository.

The live walkthrough confirmed the major functional scenarios, archive extraction, partial failure handling and Bash syntax validation. ShellCheck was skipped. The combined archive-and-delete-without-home-removal option and all negative security cases were not independently demonstrated in the supplied logs.

This is a classroom tool, not a complete production offboarding system. It assumes conventional local usernames, UID allocation starting at 1000, standard `/home/USERNAME` paths, and trusted root-controlled storage. Production work needs stronger account allowlists and username validation, checks for parent-directory and filesystem safety, active session and service handling, audit logging, backup consistency and retention, recovery procedures, and revocation of external access. The guide includes the full solution for learning and review; instructors who want an independent assessment should distribute the build requirements separately from the reference script.
