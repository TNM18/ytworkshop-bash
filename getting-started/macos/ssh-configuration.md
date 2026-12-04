# OpenSSH and SSH Keys on macOS

## Introduction and learning objectives

Verify macOS OpenSSH, create a device-specific key, configure `ssh-agent` and macOS Keychain, and use SSH safely with GitHub and the Linux lab.

## Why this matters

OpenSSH encrypts connections and public-key authentication avoids repeatedly entering passwords. The private key must stay on the Mac; the public key can be registered with a service.

## Prerequisites

macOS Terminal, internet access, and an account on GitHub or the assigned lab. Get the lab host and authentication requirements from the instructor.

## Installation or configuration checklist

- [ ] Verify `ssh` and `ssh-keygen`.
- [ ] Generate a new Ed25519 key with a passphrase.
- [ ] Configure the agent/Keychain.
- [ ] Add only the `.pub` key to the intended service.
- [ ] Verify authentication.

## Step-by-step instructions

Check OpenSSH:

```sh
ssh -V
command -v ssh
```

`-V` prints the OpenSSH version; `command -v` prints the executable selected by PATH. OpenSSH is included with macOS.

Generate a key in Terminal:

```sh
mkdir -p ~/.ssh
ssh-keygen -t ed25519 -C "student@example.com" -f ~/.ssh/id_ed25519_github
```

`mkdir -p` creates the key directory if absent; `-p` tolerates an existing directory. `-t ed25519` selects the algorithm, `-C` supplies a comment, and `-f` chooses the file path. Choose a strong passphrase. Use a separate filename for a different purpose or service if desired. The private file is `id_ed25519_github`; the public key ends in `.pub`.

Start the agent and add the key to macOS Keychain:

```sh
eval "$(ssh-agent -s)"
ssh-add --apple-use-keychain ~/.ssh/id_ed25519_github
```

`ssh-agent -s` starts an agent and prints shell commands; `eval` applies them in this terminal. `ssh-add` loads the private key for agent use; `--apple-use-keychain` asks macOS to store the passphrase in Keychain. If that option is unavailable on an older macOS, use `ssh-add -K ~/.ssh/id_ed25519_github` as documented by Apple's installed OpenSSH, or consult the platform administrator.

Create or edit `~/.ssh/config` with a text editor, using:

```sshconfig
Host github.com
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_ed25519_github
    IdentitiesOnly yes
    AddKeysToAgent yes
    UseKeychain yes
```

`Host` starts a rule for the matching alias; `HostName` is the actual server; `User` is the remote SSH account; `IdentityFile` selects the key; `IdentitiesOnly yes` prevents trying unrelated agent keys; `AddKeysToAgent yes` loads the key; `UseKeychain yes` enables macOS Keychain integration. Keep the config file private to your user: `chmod 700 ~/.ssh` and `chmod 600 ~/.ssh/config` set directory/file permissions (`chmod` changes access modes; the octal values give owner-only access).

## Detailed command explanations

Show and copy the public key with `cat ~/.ssh/id_ed25519_github.pub`; never display or share the private file. To list keys in the agent use `ssh-add -l`; `-l` lists fingerprints, not key contents. Register the public key in GitHub Settings → SSH and GPG keys.

## Practical scenarios and expected output

Test GitHub with `ssh -T git@github.com`. A successful response names your account and may say GitHub does not provide shell access. For lab use, connect using the assigned form `ssh student@lab.example.edu`; do not assume GitHub's identity is authorized on the lab.

## Verification procedures

Run `ssh-add -l`, `ssh -T git@github.com`, and the instructor-provided lab SSH command. Confirm the displayed fingerprint corresponds to your public key. Verify first-use host fingerprints through a trusted channel.

## Common errors

- `Could not open a connection to your authentication agent`: start the agent in that terminal.
- `Permission denied (publickey)`: register the correct public key and inspect `ssh-add -l`.
- Wrong key chosen: set `IdentityFile` and `IdentitiesOnly yes`.
- `Bad permissions`: use the `chmod` commands above on `.ssh` and config.

## Troubleshooting

Use `ssh -vT git@github.com` only when needed; verbose output can reveal usernames and paths, so review before sharing. Check DNS, agent identities, GitHub key registration, and host/user spelling separately. Never disable host-key verification or copy private keys between computers.

## Acceptance criteria

- [ ] OpenSSH is available.
- [ ] Device-specific key is passphrase-protected.
- [ ] Agent/Keychain reports the expected identity.
- [ ] GitHub test and assigned lab access are verified separately.

## Knowledge check

1. What is the difference between `.pub` and the private key file?
2. What does `IdentitiesOnly yes` help control?
3. Why should a host fingerprint be verified before trust?

## Suggested Copilot learning prompts

- “Explain my SSH config directives and what `IdentitiesOnly yes` changes.”
- “Help diagnose an SSH agent error using only non-secret commands.”
