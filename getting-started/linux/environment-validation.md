# Linux Lab Environment Validation

## Introduction and learning objectives

Use the read-only validator to identify the operating system, check required packages and commands, distinguish optional components, and understand the readiness exit code.

## Why this matters

A consistent report helps students and administrators resolve setup gaps before class without automatically changing a managed server.

## Prerequisites

SSH into the assigned RHEL-compatible Linux 9 server. Check out or otherwise obtain the workshop repository. Do not execute DNF installation instructions on your Mac.

## Installation or configuration checklist

- [ ] Check OS with `cat /etc/os-release`.
- [ ] Run validator from the repository root.
- [ ] Review PASS, FAIL, and SKIP results.
- [ ] Ask the administrator to remediate required failures.
- [ ] Rerun after changes are confirmed.
- [ ] Configure Linux Git identity, authenticate to GitHub with the Linux-specific key, and verify fork remotes.

## Step-by-step instructions

Before running the validator, verify the Linux account and required tools:

```bash
whoami
hostname
bash --version
git --version
shellcheck --version
git config --get user.name
git config --get user.email
ssh -T git@github.com
```

`whoami` and `hostname` identify the account and host. The version commands should print installed versions. The Git config commands should print your chosen identity. The GitHub SSH test should greet your account and state that interactive shell access is unavailable. Use a Linux-specific key generated on this account; never copy your personal computer's private key here. Follow [Linux SSH setup](ssh-configuration.md) for key creation and the personal-fork clone.

ShellCheck can be installed from an RPM package or as a manual binary. Confirm it is discoverable and runs:

```bash
command -v shellcheck
shellcheck --version
```

The first command prints the executable path selected from `PATH`; the second must exit successfully and prints its version. The validator uses these checks, accepts any working ShellCheck binary in `PATH`, and does not require RPM ownership or a specific directory.

From the Linux clone, verify repository status and remotes:

```bash
cd bashtothefuture
git status
git remote -v
git branch --show-current
```

`cd` changes the working directory to the Linux clone. The Git commands report local state, remote URLs, and the checked-out branch. Expected: `origin` points to your personal fork and `upstream` to `git@github.com:stratoma/bashtothefuture.git`; the current branch is the one used by your personal-computer clone. These commands inspect configuration; they do not upload or integrate changes.

From the workshop repository root on the **Linux lab**, run:

```bash
bash 00-getting-started/linux/validate_linux.sh
```

`bash` launches the script in Bash; the following text is its relative path. The validator reads OS metadata, queries RPM package status, and checks whether commands are on PATH. It never calls DNF to install, never modifies configuration, and does not use sudo.

To see the exit code immediately after it finishes:

```bash
printf 'Validator exit code: %s\n' "$?"
```

`$?` is Bash's most recent command exit status; `printf` formats it. Exit code `0` means all required checks passed. Nonzero means one or more required checks failed. Optional SKIP results do not fail readiness.

## Detailed command explanations

Required components include supported OS, Bash, Git, OpenSSH client, working ShellCheck, and core command-line utilities. The validator locates ShellCheck with `command -v shellcheck`, runs `shellcheck --version`, then prints the resolved executable path and version. RPM-based and manual binary installations are both accepted; no particular installation directory or RPM ownership is required. Other RPM packages and commands are checked separately. Optional utilities include server-only SSH service and convenience tools; package names and command names may differ.

GitHub SSH authentication from a personal computer does not verify the separate key created on Linux. Git identity is also configured separately for each OS account.

## Practical scenarios and expected output

Expected output consists of labeled rows such as `[PASS]`, `[FAIL]`, and `[SKIP]`, remediation hints for failed items, and a final readiness summary. A missing required package includes an example `sudo dnf install ...` command for an administrator; it is displayed, never executed.

## Verification procedures

Review the OS identified in the report, confirm required checks all PASS, and confirm the final exit code. Check sudo permissions separately with `sudo -l` if assigned; the script intentionally does not prompt or attempt privilege escalation.

## Common errors

- `No such file`: run from repository root or use the correct relative path.
- `Permission denied`: invoke as `bash ...`; executable permission is not required.
- unsupported distribution: contact instructor; do not assume compatibility.
- `command -v shellcheck` fails: ShellCheck is missing from `PATH`; ask the administrator to install or expose an approved binary.
- `shellcheck --version` fails: ShellCheck is found but cannot execute; ask the administrator to repair or reinstall it.

## Troubleshooting

Rerun using `bash -x` only for local debugging after considering that tracing prints commands; do not share sensitive output. Send the final report and OS release (no passwords/keys) to the administrator. See [software installation](software-installation.md).

## Acceptance criteria

- [ ] Validator completes without installing or modifying anything.
- [ ] Each required check is PASS, or its remediation has been sent to the administrator.
- [ ] Optional SKIPs are identified as non-blocking.
- [ ] Exit code matches the final readiness status.
- [ ] Bash, Git, ShellCheck, Linux Git identity, GitHub authentication, and fork remotes are verified on the Linux account.
- [ ] Personal-fork `origin` and instructor `upstream` remotes are configured and verified.
- [ ] No student-created Bash script was required to validate the environment.

## Knowledge check

1. What does exit code 0 mean?
2. Does the validator install missing packages?
3. Does an optional SKIP make the system unready?

## Suggested Copilot learning prompts

- “Summarize this validator report as required failures, optional skips, and next safe steps.”
- “Explain why the validator checks RPM packages separately from commands.”
