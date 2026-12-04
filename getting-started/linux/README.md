# Linux Lab Setup: RHEL-Compatible Systems

## Introduction and learning objectives

Prepare and validate the assigned RHEL 9, Rocky Linux 9, or AlmaLinux 9 lab server. This guide is specifically for the managed lab server; Linux desktop workstation setup is in the [workstation VS Code guide](vscode-installation.md) and [Linux software setup](software-installation.md). Identify the distribution, verify packages and commands, check SSH and sudo access, and report missing items safely.

## Why this matters

The lab is the target environment for Bash exercises. Personal computer setup alone cannot confirm Linux behavior or lab permissions.

## Prerequisites

An assigned lab account and server details from the instructor. These instructions are for the remote Linux server only. **Do not run Linux DNF/RPM installation commands on the instructor's macOS computer.** Students without assigned sudo should ask the administrator to install software.

## Installation or configuration checklist

- [ ] Follow the [Linux software checklist](software-checklist.md).
- [ ] Identify the OS with the [software installation guide](software-installation.md).
- [ ] Verify SSH configuration and access using [Linux SSH setup](ssh-configuration.md).
- [ ] Configure Linux Git identity and GitHub SSH using [Linux SSH setup](ssh-configuration.md).
- [ ] Clone your personal fork and verify both remotes using the [repository setup guide](../common/repository-setup.md).
- [ ] Run [environment validation](environment-validation.md) and [the validator](validate_linux.sh).
- [ ] Confirm missing required items with the lab administrator.

## Step-by-step instructions

1. Connect from macOS Terminal, Windows PowerShell, or Git Bash using the instructor's SSH details.
2. On the remote server, run `cat /etc/os-release` and confirm RHEL 9, Rocky Linux 9, or AlmaLinux 9.
3. Check Bash, Git, and ShellCheck using the [Linux readiness checklist](software-checklist.md); ask the administrator about missing required tools.
4. Configure Git identity on the Linux account and generate a new Linux-only SSH key. Register only its public key with GitHub, as described in [Linux SSH setup](ssh-configuration.md).
5. From Linux, verify GitHub SSH, clone your existing personal fork, add the instructor repository as `upstream`, and verify both remote URLs using the [repository setup guide](../common/repository-setup.md).
6. Run `bash 00-getting-started/linux/validate_linux.sh` from the repository root and ask the administrator to resolve required failures. Never modify managed server settings.

Do not install Visual Studio Code or GitHub Copilot on the Linux server, and do not require a graphical desktop there. Never copy a private SSH key from your personal computer or Linux workstation to the lab or between any systems.

## Detailed command explanations

`rpm -q package` queries the installed RPM database; it does not install anything. `dnf install package` requests package installation from configured repositories. Commands with `sudo` require authorization. This curriculum suggests remediation but does not automatically install packages.

## Practical scenarios and expected output

On an assigned supported server, `/etc/os-release` identifies its distribution and major version. The validator reports each required component as PASS or FAIL and optional components as PASS or SKIP, then returns 0 only when all required checks pass.

## Verification procedures

Run `bash --version`, `git --version`, `ssh -V`, `shellcheck --version`, `git config --get user.name`, `git config --get user.email`, `id`, and `sudo -l`. Verify repository status and remotes using the [repository setup guide](../common/repository-setup.md). Run the environment validator and keep its summary for instructor support.

## Common errors

- Unsupported OS/version: report it to the instructor; do not assume packages are compatible.
- `rpm: command not found`: this is not the assigned RPM-based lab, or the host is misconfigured.
- DNF repository cannot find ShellCheck: administrator may need an approved repository.
- Sudo denied: account authorization is missing or restricted.

## Troubleshooting

Confirm the remote host with `hostname` and `/etc/os-release`. Contact the lab administrator for repositories, services, package installs, or privileges. Do not disable SELinux/firewalld, change SSH daemon settings, or enable repositories without authorization.

## Acceptance criteria

- [ ] Server is RHEL 9, Rocky Linux 9, or AlmaLinux 9.
- [ ] SSH connection works and remote identity is verified.
- [ ] Required commands and packages pass validation.
- [ ] Linux Git identity is configured; GitHub authentication uses a separate Linux-generated key.
- [ ] The Linux clone is my personal fork with correct `origin` and instructor `upstream` URLs.
- [ ] VS Code and Copilot are not required on the lab server.
- [ ] Sudo access is verified if assigned.
- [ ] Optional misses are understood and escalated if needed for a specific exercise.

## Knowledge check

1. Does `rpm -q` install software?
2. Who should install a missing required package on the managed lab?
3. Does a missing optional package necessarily make the environment unready?

## Suggested Copilot learning prompts

- “Explain the Linux validator report and show which failures require an administrator.”
- “Compare the OS release information for RHEL, Rocky Linux, and AlmaLinux without guessing.”
