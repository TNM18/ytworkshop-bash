# GitHub Account Setup

## Introduction and learning objectives

Create or verify the GitHub account used for the workshop. Understand that a GitHub account, Git commit identity, and SSH key are related but separate setup items.

## Why this matters

The GitHub account owns your workshop fork and authorizes access to GitHub. Git commit identity records the name and email attached to commits; SSH authentication proves that a particular computer can access your GitHub account.

## Prerequisites

- Internet access and an email address you can verify.
- Git installed on your personal workstation.
- Use the SSH setup guide for your computer after creating or verifying the account.

## Installation or configuration checklist

- [ ] I can sign in to my GitHub account.
- [ ] I completed email verification and enabled multifactor authentication if available.
- [ ] I understand Git's configured author name/email do not authenticate me to GitHub.
- [ ] I know SSH keys must be generated separately on each computer, including a Linux workstation and the Linux lab.

## Step-by-step instructions

1. Visit [github.com](https://github.com/) and select **Sign up**.
2. Follow GitHub's account creation steps using an email address you can verify.
3. Choose a username suitable for your workshop account and create a strong, unique password.
4. Complete any email or account verification prompts.
5. Enable multifactor authentication if available to you.
6. Confirm you can sign in to the account.

A standard GitHub account is sufficient for the workshop. Do not provide your password, recovery codes, or multifactor authentication codes to the instructor, Copilot, or a repository.

## Configure SSH authentication

SSH setup is separate for each computer. Follow the guide matching your personal workstation:

- [macOS SSH setup](../macos/ssh-configuration.md)
- [Windows SSH setup](../windows/ssh-configuration.md)
- [Linux workstation SSH setup](#linux-workstation-ssh-setup)

Those guides explain generating a device-specific key, registering only its public `.pub` key with GitHub, loading the key, and testing `ssh -T git@github.com`. The [Linux lab SSH guide](../linux/ssh-configuration.md) explains how to generate and register a different key from the lab account. Never copy a private SSH key between computers.

SSH is the preferred GitHub transport. If SSH is unavailable, the [repository setup guide](repository-setup.md) documents HTTPS cloning and the HTTPS `upstream` URL. Use Git Credential Manager's secure browser flow or another instructor-approved credential helper; never place a password or personal access token in a URL, command, config file, or repository.

### Linux workstation SSH setup

These steps are for a personal Linux desktop workstation, not the assigned lab server. Generate a distinct passphrase-protected key on this machine:

```bash
mkdir -p ~/.ssh
ssh-keygen -t ed25519 -C "your GitHub email" -f ~/.ssh/id_ed25519_github_workstation
```

`mkdir -p ~/.ssh` creates the SSH configuration directory if it does not already exist; `-p` does not report an error if the directory is already there. `ssh-keygen` creates the key pair. `-t ed25519` selects the key type, `-C` adds a descriptive comment, and `-f` specifies the key filename. Replace the example comment with your GitHub email, then enter a strong passphrase when prompted. The private key is `~/.ssh/id_ed25519_github_workstation`; its public key has the `.pub` suffix. Keep the private key on this workstation.

Display and register only the public key:

```bash
cat ~/.ssh/id_ed25519_github_workstation.pub
```

`cat` prints the named public-key file. Add that single public-key line in GitHub **Settings → SSH and GPG keys → New SSH key**. Do not copy or upload the private key.

Load the key into an SSH agent:

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519_github_workstation
ssh-add -l
```

`ssh-agent -s` starts an agent and prints shell setup commands; `$(...)` captures that output and `eval` applies it to the current shell. `ssh-add` loads the specified private key into the agent; `-l` lists loaded key fingerprints, not private-key contents. If your Linux SSH agent does not retain the key or other keys interfere, ask the instructor or administrator to help configure the local SSH client; do not copy a key from another machine.

If needed to ensure SSH selects this workstation key, open `~/.ssh/config` with a text editor. Preserve unrelated entries; add these lines to an existing `Host github.com` section, or create that section if none exists:

```sshconfig
Host github.com
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_ed25519_github_workstation
    IdentitiesOnly yes
```

`Host` starts a matching-host rule; `HostName` is the server name; `User` is GitHub's SSH account; `IdentityFile` selects the key created on this workstation; `IdentitiesOnly yes` tells SSH to use the configured identity instead of trying unrelated keys. Restrict the configuration file's permissions, then test:

```bash
chmod 600 ~/.ssh/config
ssh -T git@github.com
```

`chmod` changes permissions; `600` grants read/write access to the owner and no access to other users. `ssh -T` tests GitHub authentication without requesting an interactive terminal. Expected: GitHub greets your account and says shell access is unavailable.

## Detailed command explanations

The platform SSH guides explain their commands and options. In the Linux workstation section, `mkdir -p` creates the SSH directory if needed; `ssh-keygen` creates a key pair; `cat` displays only the public key; `ssh-agent` and `ssh-add` load the key for use; the SSH config selects that key for GitHub; and `chmod 600` protects the config file. Git's `user.name` and `user.email` settings are commit metadata, not GitHub account credentials; configure them using [Git configuration](git-configuration.md).

## Practical scenarios and expected output

After account creation, you can sign in to GitHub in a browser. After completing the appropriate SSH guide, `ssh -T git@github.com` should display an authentication greeting identifying your account. GitHub does not provide an interactive shell; this is expected.

## Verification procedures

- Sign in to your account at GitHub's website.
- Complete SSH verification separately on each computer using that computer's key and agent.
- Continue to [repository setup](repository-setup.md) only after personal-workstation GitHub SSH authentication is verified.

## Common errors

- **Unable to sign in:** use GitHub's account recovery process; never send a password or recovery code to another person.
- **SSH authentication denied:** follow the SSH troubleshooting section for the current computer; the personal workstation and Linux lab use different keys.
- **Repository access denied:** confirm you are signed into the expected account and use the repository setup guide. If the Fork option is unavailable, contact the instructor.

## Troubleshooting

Keep GitHub account recovery, SSH key setup, and Git commit identity as separate checks. Do not share private key material. For account recovery or verification issues, use GitHub's official help pages.

## Acceptance criteria

- [ ] GitHub account is accessible.
- [ ] Personal-workstation SSH authentication succeeds with a key generated on that computer.
- [ ] I understand that a Linux workstation and Linux lab each require their own separate key and authentication check.
- [ ] I can explain the difference between Git identity and GitHub authentication.

## Knowledge check

1. Does setting `git config user.email` prove that GitHub SSH works?
2. Which part of an SSH key pair is registered with GitHub?
3. Should you copy your personal-workstation private key to the Linux lab?

## Suggested Copilot learning prompts

- “Explain the difference between Git commit identity, a GitHub account, and SSH authentication. Do not generate any code.”
- “Help me categorize an authentication error without asking me to share a password or private key.”
