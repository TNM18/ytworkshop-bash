# Git for Windows and Git Bash

## Introduction and learning objectives

Use Windows Package Manager (WinGet) to install Git for Windows, open Git Bash, and verify Git and Bash work.

## Why this matters

Git tracks workshop source changes. Git Bash supplies Bash and common Unix-like commands for practice; it does not replace the RHEL-compatible lab for Linux testing.

## Prerequisites

Windows 10/11, an account allowed to install applications, and WinGet. WinGet comes with Microsoft's App Installer on supported systems.

## Installation or configuration checklist

- [ ] Confirm WinGet is available in PowerShell.
- [ ] Install Git for Windows.
- [ ] Open Git Bash and verify Git/Bash.
- [ ] Configure line endings using the common Git guide.

## Step-by-step instructions

**PowerShell** — check package manager:

```powershell
winget --version
```

`winget` invokes Windows Package Manager; `--version` prints its version. If it is unavailable, update/install **App Installer** from Microsoft Store or ask your administrator.

**PowerShell** — install Git for Windows:

```powershell
winget install --id Git.Git --exact --source winget
```

`install` requests a package install; `--id Git.Git` selects the package identifier; `--exact` requires an exact match; `--source winget` chooses the configured community source. Review prompts and publisher before confirming. Reopen terminals after installation.

Search Start for **Git Bash** and launch it. In **Git Bash**, verify:

```bash
git --version
bash --version
command -v git
```

`--version` prints installed versions; `command -v` prints the executable selected by Bash. `command -v` is a Bash built-in.

## Detailed command explanations

Git for Windows installs Git and Git Bash. WinGet's `--exact` and `--source` avoid ambiguous package selection. Do not select an untrusted installer. Configure global Windows line endings as described in the common guide (`core.autocrlf true`) and keep repository shell scripts LF.

## Practical scenarios and expected output

Git Bash opens a terminal prompt; `git --version` prints a version such as `git version 2.x`. The actual version changes with updates.

## Verification procedures

**PowerShell:** `winget --version`, `git --version`. **Git Bash:** `git --version`, `bash --version`, `command -v git`. Confirm Git Bash executable path is under Git for Windows.

## Common errors

- `winget` not found: App Installer missing, outdated, or blocked by policy.
- `git` not found after install: close all terminal windows and open Git Bash again.
- Git Bash absent: confirm the Git for Windows installation completed.
- Installer blocked: ask the device administrator; do not bypass policy.

## Troubleshooting

Check **Settings → Apps → Installed apps** for Git, then reopen Git Bash. If the PATH differs, use Git Bash from Start rather than adding arbitrary folders. See [Git configuration](../common/git-configuration.md) for identity and line endings.

## Acceptance criteria

- [ ] Git for Windows is installed.
- [ ] Git Bash opens and recognizes `git` and `bash`.
- [ ] Git line-ending settings are appropriate for Windows and scripts are LF in Git.

## Knowledge check

1. What package manager command runs the Git installation?
2. Is Git Bash a complete RHEL server?
3. Why reopen the terminal after installation?

## Suggested Copilot learning prompts

- “Explain the WinGet package ID and flags in this Git installation command.”
- “Explain the difference between Git for Windows, Git Bash, and the Linux lab.”
