# OpenSSH and SSH Keys on Windows

## Introduction and learning objectives

Verify OpenSSH, generate a unique key pair, configure the Windows OpenSSH agent, register a public key, and troubleshoot key selection.

## Why this matters

SSH secures GitHub and Linux lab connections. The private key proves possession and must never leave the device; the public key is registered with the intended service.

## Prerequisites

Windows 10/11 and Git for Windows. Commands are explicitly marked **PowerShell** or **Git Bash**. Use Git Bash consistently for the workshop GitHub SSH configuration unless your instructor directs you otherwise.

## Installation or configuration checklist

- [ ] Verify `ssh` and `ssh-keygen`.
- [ ] Generate a new passphrase-protected Ed25519 key.
- [ ] Start the agent and load the key.
- [ ] Register only the public key.
- [ ] Test GitHub and Linux lab access independently.

## Step-by-step instructions

**PowerShell** — verify the Windows OpenSSH Client:

```powershell
ssh -V
Get-Command ssh
```

`-V` prints OpenSSH version information. `Get-Command` is a PowerShell command that finds the selected executable. If missing, open **Settings → System → Optional features → View features**, find **OpenSSH Client**, install it, and reopen PowerShell. On managed systems, ask the administrator.

Generate and use the key in **Git Bash**:

```bash
mkdir -p ~/.ssh
ssh-keygen -t ed25519 -C "student@example.com" -f ~/.ssh/id_ed25519_github
```

`mkdir -p` creates the key directory if absent and tolerates an existing directory. `-t ed25519` selects the algorithm, `-C` adds a comment, and `-f` chooses the file path. Set a strong passphrase. `~/.ssh` maps to your Git Bash home directory; confirm it corresponds to your Windows user profile before loading the key into the Windows agent. Never upload the private file without `.pub`.

To use Windows' built-in agent, use **PowerShell**. Start PowerShell as your normal user:

```powershell
Get-Service ssh-agent
```

`Get-Service` reports the service state. If the service is disabled, an administrator may need to enable it. **PowerShell (administrator only if required):**

```powershell
Set-Service -Name ssh-agent -StartupType Manual
Start-Service ssh-agent
```

`Set-Service` changes service configuration; `-Name` selects the service; `-StartupType Manual` lets it start on demand; `Start-Service` starts it. This is a system configuration change: do it only on your own authorized computer, and ask IT on managed machines. Then load the key:

```powershell
ssh-add "$env:USERPROFILE\.ssh\id_ed25519_github"
ssh-add -l
```

`$env:USERPROFILE` is the PowerShell environment-variable syntax for your home folder; quotes preserve spaces. `ssh-add` loads the key; `-l` lists agent fingerprints.

If Git Bash cannot see the Windows agent, use a Git Bash agent for that terminal session instead:

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519_github
ssh-add -l
```

In **Git Bash**, `ssh-agent -s` starts an agent and prints environment assignments; `eval` sets them in the current terminal; `ssh-add` loads the key; `-l` lists fingerprints. Keep using that same Git Bash session for `ssh` and Git operations; a new session may need the agent started and key added again.

To keep tool selection consistent in Git Bash, add this to `~/.ssh/config` and use the Git for Windows `ssh-add`/agent in Git Bash if you prefer the bundled OpenSSH. Avoid mixing a Windows agent with Git Bash's bundled SSH unless verified. Configuration:

```sshconfig
Host github.com
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_ed25519_github
    IdentitiesOnly yes
```

These settings choose the GitHub host/account/key and limit SSH to that identity. In Git Bash, `cat ~/.ssh/id_ed25519_github.pub` prints the public key to add in GitHub Settings → SSH and GPG keys.

## Detailed command explanations

PowerShell uses `$env:NAME`; Git Bash uses `$NAME` and Unix-like paths. Do not copy PowerShell variable syntax into Bash. Verify which SSH binary is used: **PowerShell** `Get-Command ssh`; **Git Bash** `which ssh`.

## Practical scenarios and expected output

Run `ssh -T git@github.com` in the same terminal that will run Git operations. A successful response names your GitHub account and notes that interactive shell access is unavailable. Test lab access separately with the instructor's `ssh user@host` command.

## Verification procedures

**PowerShell:** `ssh-add -l`, `Get-Service ssh-agent`. **Git Bash:** `ssh -V`, `ssh-add -l`, `ssh -T git@github.com`. Confirm first-use host fingerprints through GitHub's official documentation or lab administrator.

## Common errors

- `ssh` missing: install OpenSSH Client or use Git Bash's bundled OpenSSH.
- `Permission denied (publickey)`: wrong key/agent, missing GitHub registration, or wrong account.
- Agent service cannot start: requires permission or is blocked by policy.
- Wrong identity: another SSH binary/config/agent is selected.

## Troubleshooting

Check `Get-Command ssh` in PowerShell and `which ssh` in Git Bash. Check agent identities in the same terminal as the failing connection. Verify the uploaded `.pub` content, key path, `IdentityFile`, and `IdentitiesOnly yes`. For DNS errors, verify hostname and network. Do not disable host checking or copy private keys.

## Acceptance criteria

- [ ] OpenSSH is available in the chosen terminal.
- [ ] The key is newly generated, passphrase-protected, and device-specific.
- [ ] Agent lists the intended fingerprint.
- [ ] GitHub test and lab connection are separately verified.

## Knowledge check

1. What notation represents the home folder in Git Bash? In PowerShell?
2. Which file is safe to register with GitHub?
3. Why might `ssh` select different keys in PowerShell and Git Bash?

## Suggested Copilot learning prompts

- “Explain whether this SSH command is PowerShell or Git Bash and translate it safely.”
- “Help me inspect SSH identity selection without revealing private key material.”
