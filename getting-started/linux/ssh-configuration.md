# Linux SSH Access and GitHub Authentication

## Introduction and learning objectives

Connect to the assigned Linux lab, verify the student account, then configure a Linux-specific SSH key for GitHub and clone the student's existing workshop fork.

## Why this matters

OpenSSH is the secure path into the lab and to GitHub. Each computer needs its own private key; a key created on your personal computer must never be copied to the Linux lab.

## Prerequisites

Lab hostname, username, port if nonstandard, and authentication instructions from the instructor. OpenSSH must be available on the personal computer.

## Installation or configuration checklist

- [ ] Confirm OpenSSH client package and `ssh` command on Linux.
- [ ] Connect to the server from the personal computer.
- [ ] Verify remote user and host.
- [ ] Check assigned sudo privilege with `sudo -l`.
- [ ] Ask administrator about missing server service or account privileges.
- [ ] Configure Git author name and email on the Linux account.
- [ ] Generate a new passphrase-protected SSH key on Linux and register only the public key with GitHub.
- [ ] Verify GitHub SSH authentication from Linux.
- [ ] Clone the existing personal fork on Linux and verify `origin` and `upstream`.

## Step-by-step instructions

On the **Linux lab shell**, verify client:

```bash
rpm -q openssh-clients
ssh -V
```

`rpm -q` queries the installed package database; the package is `openssh-clients`. `ssh -V` prints OpenSSH version information.

From the **personal computer terminal**, connect:

```sh
ssh student@lab.example.edu
```

Replace the example username and hostname with values from the instructor. `ssh` opens an encrypted connection; `user@host` selects the remote account and system. If a custom port is supplied, use `ssh -p 2222 student@lab.example.edu`; `-p` sets the port. Confirm the first-use host fingerprint through the administrator before accepting it.

Once connected, in the **Linux lab shell**:

```bash
whoami
hostname
id
sudo -l
```

`whoami` displays the account name; `hostname` identifies the server; `id` shows user/group IDs; `sudo -l` lists commands the account is permitted to run with sudo and may prompt for the account password.

## Detailed command explanations

The SSH client initiates connections; `sshd` is the server daemon accepting incoming connections. Students need `openssh-clients`; `openssh-server` and its systemd service `sshd` are only needed if the host itself is configured as a server. Administrators control the service and firewall.

## Practical scenarios and expected output

Successful connection displays a remote shell. `whoami` returns the assigned username and `/etc/os-release` identifies the supported Linux distribution. `sudo -l` describes allowed commands or reports none.

## Verification procedures

Run `ssh -V` locally and remotely if available, `rpm -q openssh-clients` on Linux, and the `whoami`, `hostname`, `id`, and `sudo -l` checks. Test GitHub SSH separately.

## Configure Linux Git identity and GitHub SSH

These steps run **in the assigned Linux account**, not on the personal computer. Use your chosen commit author name and email; they do not authenticate you to GitHub.

Set Git identity:

```bash
git config --global user.name "Example Student"
git config --global user.email "student@example.com"
git config --get user.name
git config --get user.email
```

`git config` reads or writes Git settings. `--global` saves a setting for your Linux account; `user.name` and `user.email` are the setting names; quoted values are examples to replace. `--get` prints the configured value. Expected output is the name and email you selected.

Generate a **new key on the Linux server**:

```bash
mkdir -p ~/.ssh
ssh-keygen -t ed25519 -C "student-linux@example.com" -f ~/.ssh/id_ed25519_github_lab
```

`mkdir -p` creates the SSH directory if needed. `ssh-keygen` creates the key pair; `-t ed25519` selects the key type, `-C` adds a descriptive comment (replace the example email), and `-f` chooses the output filename. Enter a strong passphrase when prompted. The private key is `~/.ssh/id_ed25519_github_lab`; the public key has the `.pub` suffix. Keep the private key on this Linux account.

Display only the public key:

```bash
cat ~/.ssh/id_ed25519_github_lab.pub
```

`cat` prints the named file. Copy only this public-key line and add it in GitHub **Settings → SSH and GPG keys → New SSH key** using a title such as `Workshop Linux lab`. Never copy the private key, and never copy any private key from another computer. If the lab account is shared or you cannot keep the private key secure, stop and ask the instructor for the approved authentication arrangement.

Start an SSH agent in the current terminal and load this key:

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519_github_lab
ssh-add -l
```

`ssh-agent -s` starts the agent and prints shell setup commands; `$(...)` captures that output and `eval` applies it to the current Bash session. `ssh-add` loads the specified private key into the agent; `-l` lists loaded key fingerprints, not private-key contents. The agent may need to be started again in a later terminal session.

Use an available text editor to create or open `~/.ssh/config`. Add the following host entry without removing unrelated configuration:

```sshconfig
Host github.com
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_ed25519_github_lab
    IdentitiesOnly yes
```

`Host` starts a matching-host rule; `HostName` is the server name; `User` is GitHub's SSH account; `IdentityFile` selects the Linux-generated key; `IdentitiesOnly yes` tells SSH to use the configured identity instead of trying unrelated keys. If the file contains other entries, preserve them. Restrict its permissions:

```bash
chmod 600 ~/.ssh/config
```

`chmod` changes file permissions; `600` grants read/write access to the owner and no access to other users. This applies only to your own SSH configuration file.

Test GitHub authentication from Linux:

```bash
ssh -T git@github.com
```

`ssh` starts the client; `-T` requests no interactive terminal; `git@github.com` is GitHub's SSH account and host. Expected: an authentication greeting identifying your GitHub account and indicating shell access is unavailable.

## Clone and update the Linux repository

After GitHub authentication succeeds from Linux, use the [repository setup guide](../common/repository-setup.md) to clone your existing personal fork, add the instructor repository as `upstream`, and verify remotes. This is repository configuration only; students practice sharing and testing Bash changes during the lessons. Do not duplicate the personal-computer private key on Linux. If the repository directory already exists, inspect its status and remotes rather than cloning over it.

## Common errors

- DNS/hostname resolution fails: verify exact hostname and network/VPN.
- Connection timed out/refused: check assigned host/port and ask administrator.
- Public key denied: verify account-specific public key and selected identity.
- sudo denied: account is not authorized or privileges were not assigned.

## Troubleshooting

Confirm spelling, account, port, and approved VPN. Contact administrator for server service, firewall, account, or sudo configuration. Do not start/enable `sshd`, change firewall rules, disable SELinux, or edit system SSH configuration as a student.

## Acceptance criteria

- [ ] Student can connect to the assigned host.
- [ ] Remote account and OS are verified.
- [ ] Sudo privileges are understood and reported if missing.
- [ ] Linux Git identity is configured and a Linux-generated GitHub key authenticates successfully.
- [ ] The student's fork is cloned and remote URLs are correct using the [repository setup guide](../common/repository-setup.md).
- [ ] No student-created Bash script was required as part of Linux SSH onboarding.
- [ ] No server security configuration was changed.

## Knowledge check

1. What is the difference between `ssh` and `sshd`?
2. Which OpenSSH package does a student client need?
3. Who should configure the server daemon or firewall?

## Suggested Copilot learning prompts

- “Explain the difference between SSH client and server and which one a student needs.”
- “Help diagnose this SSH message without recommending changes to server security settings.”
