# Final Student Readiness Checklist

Complete this checklist before beginning Lesson 01. Onboarding prepares your personal workstation and assigned Linux lab environment; it does not ask you to write, transfer, or execute a student-created Bash script or practice Git file operations. Git, GitHub, VS Code, and Copilot support Bash scripting, not a separate Git course.

Follow the steps in order. Setup instructions and troubleshooting are linked to the relevant guides. Never copy private SSH keys between systems or put passwords or access tokens in commands or repository URLs.

## Workstation and lab software requirements

| Software or capability | Personal workstation (macOS, Windows, or supported Linux desktop) | Assigned Linux lab server |
|---|---|---|
| Bash | Required | Required |
| Git | Required | Required |
| ShellCheck | Required | Required |
| GitHub authentication | Required | Required |
| Workshop repository clone | Required | Required |
| Visual Studio Code | Required | Not required |
| GitHub Copilot Free | Required | Not required |
| Graphical desktop environment | Required for VS Code | Not required |

Students complete all workstation and lab requirements before Lesson 01. Onboarding verifies configuration only; script creation and Git file operations are practiced during the Bash lessons.

## 1. Install required personal-workstation software

Choose [macOS setup](macos/README.md), [Windows setup](windows/README.md), or [Linux workstation setup](linux/vscode-installation.md). Linux package and ShellCheck guidance is in [Linux software setup](linux/software-installation.md).

- [ ] Bash is installed and its version verified.
- [ ] Git is installed and its version verified.
- [ ] Visual Studio Code is installed and launches.
- [ ] The `code` command-line launcher is available.
- [ ] ShellCheck is installed and its version verified.
- [ ] Shell scripts are configured to use LF line endings.

On a Linux workstation, identify the OS and architecture before installing software:

```bash
cat /etc/os-release
uname -m
```

In the platform's Bash-capable terminal, run:

```bash
bash --version
git --version
shellcheck --version
```

Also run `code --version` (and `command -v code` where available). Expected: each command prints a version or executable path. If a command is not found, use the matching platform guide, reopen the terminal after installation, and retry. On macOS, compare `/bin/bash` and Homebrew Bash using the [Bash installation guide](macos/bash-installation.md). On Windows, run Bash commands in Git Bash, not PowerShell. On Linux, only install software on a workstation you administer; ask the administrator about a managed machine.

## 2. Configure Git on the personal workstation

Complete [Git configuration](common/git-configuration.md).

- [ ] I configured a Git author name and email that I am comfortable recording.
- [ ] My line-ending setting matches the platform guidance.

Verify:

```bash
git config --get user.name
git config --get user.email
git config --get core.autocrlf
```

Expected: your selected name and email; `true` normally for Windows and `input` normally for macOS/Linux. These settings label commits in future lessons; they do not authenticate you to GitHub. See the [Git configuration guide](common/git-configuration.md) if a value is missing or unexpected.

## 3. Create or verify a GitHub account

Follow [GitHub account setup](common/github-authentication.md).

- [ ] I can sign in to my GitHub account.
- [ ] I completed any account/email verification and enabled multifactor authentication if available.
- [ ] I understand passwords, recovery codes, and authentication codes must not be shared.

## 4. Configure personal-workstation SSH authentication

Follow [macOS SSH setup](macos/ssh-configuration.md), [Windows SSH setup](windows/ssh-configuration.md), or [Linux workstation SSH setup](common/github-authentication.md#linux-workstation-ssh-setup).

- [ ] I generated a new passphrase-protected SSH key on this personal workstation.
- [ ] I registered only its public `.pub` key with GitHub.
- [ ] I tested SSH authentication from the same terminal/agent that will use Git.

Run:

```bash
ssh -T git@github.com
```

Expected: GitHub's greeting identifies your account and says interactive shell access is unavailable. That message is normal. If authentication fails, check the key/agent and registration for this workstation. Never copy a private key to the lab or another machine.

## 5. Fork and clone the workshop repository

Follow [repository setup](common/repository-setup.md).

- [ ] I forked [the instructor repository](https://github.com/stratoma/bashtothefuture) to my GitHub account.
- [ ] I cloned my personal fork onto my personal workstation.
- [ ] `origin` points to my personal fork and `upstream` points to the instructor repository.
- [ ] I know Session 1 exercise files go in `03-exercises/session-01/`, unless a lesson specifies another location.

From inside the local clone, run:

```bash
git status
git remote -v
git branch --show-current
```

Expected: `git status` identifies your current branch and working-tree state; `git remote -v` shows your personal username under `origin` and `stratoma/bashtothefuture` under `upstream`; `git branch --show-current` prints the current branch name. The branch is normally `main`, but verify it. If a remote URL is wrong or unclear, stop and ask the instructor.

SSH is preferred. HTTPS is supported with secure Git Credential Manager/browser authentication; never put a password or token in a URL or command.

## 6. Configure Visual Studio Code

Follow [macOS VS Code setup](macos/vscode-installation.md), [Windows VS Code setup](windows/vscode-installation.md), or [Linux workstation VS Code setup](linux/vscode-installation.md).

- [ ] I opened my local workshop clone in VS Code.
- [ ] I can navigate the Explorer panel.
- [ ] The integrated terminal is Bash on macOS and Linux, or Git Bash on Windows.
- [ ] I installed the recommended extensions.
- [ ] VS Code saves shell scripts with LF endings.
- [ ] ShellCheck works from the integrated terminal and the editor extension can lint an existing script.
- [ ] I can identify the Source Control panel.

Run `shellcheck --version` in the integrated terminal; expect version information. Open an existing Bash file and run **ShellCheck: Lint Current Document** from the Command Palette, then inspect Problems. A clean file can produce no diagnostics. Source Control is introduced here as an editor panel; do not stage or commit files as part of onboarding.

## 7. Configure GitHub Copilot Free

Follow [Copilot Free setup](common/copilot-setup.md). Setup is required; a paid subscription is not.

- [ ] I signed into the correct GitHub account in VS Code.
- [ ] Copilot and Copilot Chat are enabled where available.
- [ ] I can open Chat, use Ask mode, and understand Agent mode where available.
- [ ] I understand how to accept or reject an inline suggestion and that accepted code is not automatically correct.
- [ ] I understand usage limits apply and can change.
- [ ] I submitted the required explanation-only prompt and did not ask Copilot to generate code.
- [ ] I will review Copilot suggestions and explain my own code.

Use the exact prompt in the Copilot guide. Expected: an explanation of Bash scripting in Linux administration, with no code. If Copilot is unavailable or limited, ask the instructor; do not purchase a subscription.

## 8. Configure the Linux lab environment

Follow [Linux lab setup](linux/README.md), [Linux access](common/linux-access.md), [Linux SSH setup](linux/ssh-configuration.md), and [Linux environment validation](linux/environment-validation.md).

- [ ] I connected to the assigned host and verified the account, hostname, and supported OS.
- [ ] Bash, Git, and ShellCheck are available.
- [ ] I configured Git author name and email on the Linux account.
- [ ] I generated a separate Linux SSH key and registered only its public key with GitHub.
- [ ] `ssh -T git@github.com` succeeds from Linux.
- [ ] I cloned my existing personal fork to Linux and configured the correct `origin` and `upstream`.
- [ ] I did not install VS Code or Copilot on the assigned Linux lab server.

On Linux, verify:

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

Expected: the first two commands identify the assigned account and host; version commands print versions; Git config prints your selected identity; SSH greets your GitHub account. Each machine requires its own SSH key. Do not copy a private key between machines.

If a required package is missing, give the error to the lab administrator. Do not install packages or change managed host settings yourself.

## 9. Preview the later development workflow

The development path used in the Bash lessons is:

**Personal workstation → GitHub personal fork → Linux lab server**

- [ ] I understand that my personal workstation (macOS, Windows, or Linux desktop) is the primary development environment.
- [ ] I understand that the Linux server is the primary validation and execution environment.
- [ ] I understand that students practice transferring their work and the related Git operations during Bash lessons, not onboarding.

No Bash exercise file needs to be created for this checklist. You can begin Lesson 01 without having written your first Bash script.

## 10. Validate both environments and begin Lesson 01

Run the personal-workstation checks above and the [Linux environment validator](linux/environment-validation.md). Confirm each required check passes or has an instructor/administrator-approved resolution.

- [ ] Personal-workstation Bash, Git, VS Code, ShellCheck, LF settings, Git identity, and GitHub authentication are verified.
- [ ] Personal-workstation fork, clone, `origin`, and `upstream` are verified.
- [ ] Copilot Free setup and the explanation-only verification prompt are complete.
- [ ] Linux access, supported OS, Bash, Git, ShellCheck, Git identity, separate GitHub key, clone, and remotes are verified.
- [ ] I can begin Lesson 01 without creating or running a student Bash script during onboarding.

## Troubleshooting and escalation

- **SSH authentication failure:** confirm you are testing from the intended machine; check that machine's SSH agent and public-key registration. See its SSH guide.
- **Fork or repository not found:** verify the URL and GitHub account. If forking is restricted, contact the instructor.
- **Wrong remote:** inspect `git remote -v` and ask the instructor before changing configuration.
- **Git or Bash command not found:** use the relevant installation guide and open a new terminal after installation.
- **LF/CRLF line endings:** choose LF in the VS Code status bar, save the file, and follow the platform line-ending setup guide.
- **ShellCheck unavailable in VS Code:** confirm the CLI is installed and that the recommended ShellCheck extension is enabled; use the setup guide for diagnostics.
- **Copilot unavailable:** verify sign-in, extension status, service availability, and Free-plan limits. Ask the instructor; do not buy a subscription.
- **Linux requirement missing:** share the validator report with the lab administrator. Do not change managed server settings.

## Final readiness sign-off

- [ ] Required personal-workstation setup in steps 1–7 is complete.
- [ ] Required Linux lab setup in step 8 is complete.
- [ ] I understand the later workflow preview and that Git operations are practiced during Bash lessons.
- [ ] I have not been asked to create, transfer, or execute a student-created Bash script during onboarding.

Start [Lesson 01: Introduction to Bash Scripting](../01-lessons/bash/01-introduction-to-bash-scripting/README.md) after sign-off.
