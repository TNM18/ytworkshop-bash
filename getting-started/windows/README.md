# Windows Workstation Setup

## Introduction and learning objectives

Prepare Windows for Bash to the Future using WinGet, Git for Windows and Git Bash, VS Code, OpenSSH, and ShellCheck. Identify the correct terminal for every command.

## Why this matters

Windows is your editor and Git workstation; scripts are tested on the assigned Linux lab. Git Bash provides a familiar Bash-like terminal while PowerShell remains useful for Windows package and service management.

## Prerequisites

Windows 10/11 with internet access and permission to install software. WinGet (App Installer) availability depends on Windows version and management policy. Have your GitHub account and lab access details.

## Installation or configuration checklist

- [ ] Install WinGet or resolve availability with the administrator.
- [ ] Complete [Git for Windows and Git Bash](git-installation.md).
- [ ] Complete [VS Code and `code`](vscode-installation.md).
- [ ] Complete [OpenSSH and SSH agent](ssh-configuration.md).
- [ ] Install modern Bash through Git Bash and [ShellCheck](bash-installation.md).
- [ ] Configure line endings in [Git configuration](../common/git-configuration.md).
- [ ] Follow the [mandatory onboarding sequence](../README.md): Git configuration, GitHub account and SSH, repository fork/clone, VS Code configuration, required Copilot Free setup, Linux lab setup, then final readiness validation.

## Step-by-step instructions

Complete the software guides first, then follow the numbered [onboarding sequence](../README.md). **PowerShell** commands are marked explicitly (Windows Terminal's PowerShell profile is suitable). **Git Bash** commands are marked explicitly and should be entered in Git Bash or the VS Code Git Bash terminal. Do not paste Bash syntax into PowerShell or PowerShell syntax into Git Bash.

## Detailed command explanations

WinGet manages Windows packages. Git Bash bundles Bash and common Unix utilities with Git for Windows; it is not a full Linux server. Windows OpenSSH Client is a separate capability, though Git for Windows may also include SSH. PATH is the list of directories used to locate executables.

## Practical scenarios and expected output

Use PowerShell to install packages, Git Bash to practice Bash commands, and SSH to connect to the lab. `bash --version` in Git Bash prints a version; exact values vary.

## Verification procedures

In PowerShell: `winget --version`, `git --version`, `code --version`. In Git Bash: `bash --version`, `ssh -V`, `shellcheck --version`. Test GitHub SSH with `ssh -T git@github.com`.

## Common errors

- `winget` not recognized: install/update App Installer or ask the administrator.
- Git Bash command unavailable in PowerShell: select the correct terminal or configure PATH.
- `code` not recognized: install VS Code shell command and reopen terminal.
- CRLF warnings: normalize scripts to LF and check `.gitattributes`.

## Troubleshooting

Close and reopen terminals after PATH changes. Use the exact terminal label in each page. For managed devices, do not bypass application policy or elevate privileges without authorization.

## Acceptance criteria

- [ ] Git Bash opens and runs Bash.
- [ ] Git, VS Code CLI, OpenSSH, and ShellCheck are available.
- [ ] GitHub authentication and lab SSH are tested separately.
- [ ] The remaining onboarding sequence and final student readiness checklist are complete.
- [ ] Shell scripts use LF in the repository.

## Knowledge check

1. Which terminal should run `winget install`?
2. Is Git Bash the same as the RHEL Linux lab?
3. What is the preferred line ending for shell scripts?

## Suggested Copilot learning prompts

- “Tell me whether this command is for PowerShell or Git Bash and explain each option.”
- “Explain why CRLF can cause problems in a Bash script.”
