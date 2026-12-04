# Accessing Your Linux Lab

## Introduction and learning objectives

Connect from your macOS, Windows, or Linux workstation to the assigned RHEL-compatible Linux lab over OpenSSH. Learn what information to request and how to verify the remote session.

## Why this matters

The lab provides the Linux environment used by the workshop. Connecting with SSH lets you work on Linux without installing Linux on your personal computer. Script execution and testing are introduced during the Bash lessons, not onboarding.

## Prerequisites

Ask the instructor for the exact hostname, username, port if nonstandard, network/VPN requirements, and approved authentication method. OpenSSH must be installed locally; use the [macOS guide](../macos/ssh-configuration.md), [Windows guide](../windows/ssh-configuration.md), or [Linux workstation setup](../linux/software-installation.md).

## Installation or configuration checklist

- [ ] Record the assigned hostname and username privately.
- [ ] Obtain lab access through the instructor/administrator.
- [ ] Test the personal-computer-to-Linux login separately from Linux-to-GitHub SSH authentication.
- [ ] Connect to the assigned lab host and verify the remote OS.
- [ ] Follow [Linux SSH setup](../linux/ssh-configuration.md) to create a separate GitHub key on Linux and clone your personal fork.

## Step-by-step instructions

In the terminal specified for your system (macOS Terminal, Windows PowerShell or Git Bash, or a Linux workstation terminal), run:

```sh
ssh student@lab.example.edu
```

Replace `student` and `lab.example.edu` with the values supplied by the instructor. `ssh` starts a secure remote session; `user@host` names the remote account and server. If the administrator supplied a non-default port, use `ssh -p 2222 student@lab.example.edu`; `-p` selects the port and `2222` is only an example. On the first connection, confirm the host key fingerprint with the administrator through a trusted channel before answering yes.

After login, run:

```sh
whoami
hostname
cat /etc/os-release
pwd
```

`whoami` reports the remote account; `hostname` reports the server; `cat` prints the operating-system release file; `pwd` shows the current remote directory. Disconnect with `exit`.

## Detailed command explanations

SSH encrypts traffic and authenticates the server and user. There are two directions to distinguish: your personal computer uses its own credentials to log in to the lab; separately, the Linux account uses a key generated on Linux to authenticate outbound GitHub access. Never copy a private key between machines. If the lab requires a public key to authorize your personal-computer login, provide only that public key using the instructor's approved process. `sudo -l` displays commands your account is authorized to run with sudo; it does not grant privileges.

## Practical scenarios and expected output

A successful login presents a shell prompt. `cat /etc/os-release` should identify RHEL 9, Rocky Linux 9, or AlmaLinux 9 as assigned. Exact prompt, hostname, and version can differ. `exit` closes the remote shell.

## Verification procedures

Check `whoami`, `hostname`, `/etc/os-release`, `bash --version`, and `git --version` on the remote host. Then follow [Linux SSH setup](../linux/ssh-configuration.md) for GitHub authentication and repository access, and see the [Linux environment validator](../linux/environment-validation.md).

## Common errors

- `Could not resolve hostname`: mistyped hostname, DNS, or network/VPN problem.
- `Connection timed out`: wrong host/port, network restriction, or server outage.
- `Permission denied (publickey)`: wrong account/key or public key not registered for this lab.
- `Permission denied` from sudo: account lacks the required authorization.

## Troubleshooting

Check the spelling and exact values from the instructor, then test network/VPN access. For SSH key errors, check `ssh-add -l` and the correct `IdentityFile`. Contact the lab administrator for account, firewall, server, or sudo issues. Do not edit the server firewall, disable SELinux, or repeatedly guess passwords.

## Acceptance criteria

- [ ] SSH reaches the assigned host with approved authentication.
- [ ] Remote identity and distribution are verified.
- [ ] You can disconnect and reconnect.
- [ ] Sudo privilege status is known; missing assigned access is reported to the administrator.

## Knowledge check

1. What do the `user` and `host` parts of `ssh user@host` mean?
2. Is the GitHub SSH test the same as connecting to the lab?
3. Who should resolve lab firewall or account problems?

## Suggested Copilot learning prompts

- “Explain this SSH connection error and give safe read-only checks to distinguish DNS from authentication.”
- “Explain the output of `/etc/os-release` and identify the distribution version.”
