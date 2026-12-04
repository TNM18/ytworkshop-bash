# Linux Student Readiness Checklist

## Introduction and learning objectives

Check lab access, supported OS, required software, optional utilities, and environment validation for the Linux workshop.

## Why this matters

The checklist distinguishes tools needed for core class work from helpful administration utilities. Students should not install packages on managed hosts without authorization.

## Prerequisites

Assigned account and hostname from the instructor. Connect using [Linux lab access](../common/linux-access.md).

## Installation or configuration checklist

### Operating system and account

- [ ] Server is RHEL 9, Rocky Linux 9, or AlmaLinux 9 (`cat /etc/os-release`).
- [ ] `whoami`, `hostname`, and `id` show the expected account/host.
- [ ] SSH connection works.
- [ ] Run `sudo -l` to verify assigned permissions. Sudo authorization is an account setting; report missing assigned access.

### Required packages and commands

- [ ] `bash` package and `bash` command.
- [ ] `git` package and `git` command.
- [ ] `openssh-clients` package (`ssh`, `ssh-keygen` commands).
- [ ] `command -v shellcheck` prints the executable path and `shellcheck --version` executes successfully. RPM-based and manual binary installations are both accepted; students must not install software on the managed lab server.
- [ ] `coreutils` (`id`, `uname`, `date`), `findutils` (`find`), `grep`, `sed`, and `gawk` (`awk`).
- [ ] `sudo`, `procps-ng` (`ps`), `util-linux` (`findmnt`), `tar`, and `gzip`.

### Optional utilities / server-only components

- [ ] `vim-enhanced`, `nano`, `tree`, `curl`, `wget`, and `dos2unix` if needed for your course workflow.
- [ ] `openssh-server` and `sshd` only if this host is intended to provide SSH service. Student workstations typically need the SSH client, not server daemon.
- [ ] `shadow-utils` tools such as `useradd`, `usermod`, `groupadd`, and `chage` only for authorized administration lessons.

### Repository and validation

- [ ] Workshop repository is available on the lab host.
- [ ] Run [the Linux validator](validate_linux.sh) from the repository root.
- [ ] Report required failures to the administrator; note optional skips.
- [ ] SELinux and firewalld remain enabled and unchanged.

## Step-by-step instructions

On the remote Linux server, inspect `/etc/os-release`, then run the non-installing RPM query and validator described in [software installation](software-installation.md) and [environment validation](environment-validation.md). Do not use DNF on macOS or Windows.

## Detailed command explanations

`rpm -q bash git` queries installed package records. `command -v git` asks the shell where it would find the executable. The package name can differ from the executable name (for example `openssh-clients` provides `ssh`). Optional means helpful or host-role-specific, not always installed.

## Practical scenarios and expected output

Required checks should be PASS. An absent optional `tree` or `vim` should be SKIP, not a required readiness failure. `openssh-server` is optional on student clients because lab access uses the client command `ssh`. The validator locates ShellCheck with `command -v shellcheck`, then requires `shellcheck --version` to succeed. It does not check RPM ownership or require a specific installation directory; any working executable in `PATH` is accepted.

## Verification procedures

Use the provided `validate_linux.sh`, review each status, and confirm the final readiness report. Verify permissions with `sudo -l` manually; the validator does not elevate or prompt for a password.

## Common errors

- RPM query says not installed: check the exact package name and ask the administrator.
- `command -v shellcheck` fails: the executable is missing from `PATH`; ask the administrator to install or expose an approved binary.
- `shellcheck --version` fails: ShellCheck is found but cannot execute; ask the administrator to repair or reinstall it using an approved method.
- `sudo -l` says not permitted: report the assigned account issue.

## Troubleshooting

Send the administrator the OS/version, failing check name, and relevant error (omit passwords and keys). Never repair a managed server by disabling SELinux/firewalld or changing system configuration.

## Acceptance criteria

- [ ] Supported distribution and major version confirmed.
- [ ] All required packages/commands present or administrator has an action request.
- [ ] Optional missing tools are recorded without being confused for required failures.
- [ ] Lab access and assigned sudo status are known.

## Knowledge check

1. Why is `openssh-server` optional for a student connecting to a lab?
2. Which package supplies the `ssh` client?
3. What is the correct response to a missing required package?

## Suggested Copilot learning prompts

- “Map these RPM package names to their likely command names and flag uncertain mappings.”
- “Explain which Linux readiness checklist items are required and which are optional.”
