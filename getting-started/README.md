# Bash to the Future: Student Onboarding

Complete this onboarding before beginning Lesson 01. Prepare and verify your personal computer and assigned Linux lab environment. Onboarding is environment preparation only; it does not ask you to write a Bash script or practice Git file operations. Git, GitHub, Visual Studio Code, and GitHub Copilot support learning Bash throughout the workshop; there is no separate Git or GitHub course.

## Learning objectives

- Install and verify the required software on macOS, Windows, or a supported Linux desktop workstation.
- Configure Git, a GitHub account, and a separate SSH key on each computer.
- Fork the workshop repository, clone your personal fork, and verify `origin` and `upstream`.
- Use VS Code, its Bash-capable integrated terminal, and ShellCheck.
- Enable GitHub Copilot Free for explanations while remaining responsible for understanding your own work.
- Configure and verify the assigned Linux lab without copying private keys or changing managed system settings.

## Why this matters

Your personal workstation is the primary development environment and your assigned RHEL-compatible Linux lab is the primary validation and execution environment. The later development path is personal workstation → GitHub personal fork → Linux lab server. Students practice that workflow during Bash lessons, not during onboarding. Both environments need their own Git identity, SSH key, GitHub authentication, and clone of your fork.

## Prerequisites

- A supported macOS or Windows computer, or a Linux desktop workstation with internet access and a supported graphical environment for VS Code.
- A GitHub account. If you do not have one yet, the sequence below links to account creation.
- Linux lab hostname, username, and initial access details from the instructor.
- No paid software or AI subscription is required.

## Mandatory onboarding sequence

Complete each step in order. The [final student readiness checklist](software-checklist.md) is the authoritative sign-off; do not begin Lesson 01 until every required environment item is verified or an instructor/administrator has resolved a blocker.

1. **Install required software.** Follow the [macOS setup guide](macos/README.md), [Windows setup guide](windows/README.md), or [Linux workstation VS Code guide](linux/vscode-installation.md) with the [Linux software setup guide](linux/software-installation.md). Install Bash, Git, VS Code, and ShellCheck; configure LF line endings and verify the VS Code command-line launcher.
2. **Configure Git.** Set your commit author name and email and platform-appropriate line-ending behavior using [Git configuration](common/git-configuration.md). Git identity is not GitHub authentication.
3. **Create and configure your GitHub account.** Follow [GitHub account and authentication](common/github-authentication.md) to create or verify an account.
4. **Configure SSH authentication.** Generate and register a key on the workstation using the [macOS SSH guide](macos/ssh-configuration.md), [Windows SSH guide](windows/ssh-configuration.md), or [Linux workstation instructions](common/github-authentication.md#linux-workstation-ssh-setup), then verify the GitHub connection.
5. **Fork and clone the workshop repository.** Follow [repository setup](common/repository-setup.md) to fork the instructor repository, clone your fork to your personal workstation, configure `origin` and `upstream`, and identify the exercise directory.
6. **Configure Visual Studio Code.** Follow the matching [macOS](macos/vscode-installation.md), [Windows](windows/vscode-installation.md), or [Linux workstation](linux/vscode-installation.md) guide to open the clone, navigate Explorer, choose Bash or Git Bash, configure LF, install recommended extensions, verify ShellCheck, and identify Source Control.
7. **Configure GitHub Copilot Free.** Complete [Copilot setup](common/copilot-setup.md). This is required for onboarding, but Copilot is a learning aid, not a substitute for understanding your own code. Verify it with the explanation-only prompt; do not ask Copilot to generate code or solve an existing exercise during onboarding.
8. **Configure the Linux lab environment.** Follow [Linux lab setup](linux/README.md), [Linux SSH setup](linux/ssh-configuration.md), and [Linux environment validation](linux/environment-validation.md). Create a separate key on the lab, register its public key, configure Git identity, and clone your existing fork there. Do not install VS Code or Copilot on the lab.
9. **Preview the development workflow.** The future path is personal workstation → GitHub personal fork → Linux lab server. Students will practice development, Git operations, and Linux testing progressively during Bash lessons, not during onboarding.
10. **Validate readiness and begin Lesson 01.** Complete the [final student readiness checklist](software-checklist.md), resolve required failures with the instructor or administrator, then start [Introduction to Bash Scripting](../01-lessons/bash/01-introduction-to-bash-scripting/README.md).

## Command and output conventions

Use the terminal named by each guide: macOS Terminal, Windows PowerShell for Windows package commands, Git Bash for Bash/Git commands, a Linux workstation terminal, or the remote Linux shell for lab commands. Never paste a command into a different shell without checking its platform label. Replace clearly marked placeholders such as `YOUR_USERNAME`, `student`, or `lab.example.edu`. Do not type prompt characters such as `$` or `PS>` as part of a command. Output and version numbers vary by system.

## Practical scenarios

- A successful GitHub SSH test on your personal workstation does not verify the Linux lab key; generate and test a separate key on the lab.
- A successful `shellcheck --version` in a local terminal does not prove that the VS Code extension can find ShellCheck; verify from the editor as well.
- A repository opened in VS Code is the local clone. Confirm its remotes before using Git.
- The repository preview describes where future development and testing will happen; onboarding verifies the setup without moving or executing student-created files.

## Verification

The [final student readiness checklist](software-checklist.md) gives commands, expected results, troubleshooting, and links for each required setup item. The Linux lab validator is read-only and reports missing software; it does not install packages or alter system settings.

## Common errors and troubleshooting

- **A command is not found:** use the specified terminal, finish the relevant installation, reopen the terminal, then check the platform guide.
- **`Permission denied (publickey)`:** troubleshoot the key and agent for that specific computer. Do not copy a private key from another system.
- **`code` is not found:** enable the VS Code command-line launcher using its platform guide and open a new terminal.
- **ShellCheck is unavailable in VS Code:** confirm the CLI is installed and visible in the integrated terminal, then check the recommended extension.
- **Forking is unavailable:** contact the instructor; repository visibility or access restrictions may need an alternate arrangement.
- **Linux software or access is missing:** give the validation result to the instructor or lab administrator. Do not change managed system configuration.

## Acceptance criteria

- [ ] Every required item in the [final student readiness checklist](software-checklist.md) is complete.
- [ ] My personal workstation and Linux lab each have their own Git identity and SSH key.
- [ ] Both repository clones point to my personal fork as `origin` and the instructor repository as `upstream`.
- [ ] VS Code and ShellCheck work on my personal workstation; Copilot Free is available in VS Code.
- [ ] I understand Copilot suggestions must be checked and I must explain my own code.
- [ ] I understand the future workflow preview: personal workstation → GitHub personal fork → Linux lab server.
- [ ] I understand that Bash script development and Git file operations begin during the Bash lessons, not onboarding.
- [ ] I am ready to begin Lesson 01 after completing the final checklist.

## Guides

- [Final student readiness checklist](software-checklist.md)
- [macOS setup](macos/README.md) · [Windows setup](windows/README.md) · [Linux workstation VS Code](linux/vscode-installation.md)
- [Repository setup](common/repository-setup.md) · [Git configuration](common/git-configuration.md) · [GitHub account and authentication](common/github-authentication.md)
- [macOS VS Code](macos/vscode-installation.md) · [Windows VS Code](windows/vscode-installation.md) · [Linux software setup](linux/software-installation.md) · [Copilot Free](common/copilot-setup.md)
- [Linux lab setup](linux/README.md) · [Linux SSH setup](linux/ssh-configuration.md) · [Linux environment validation](linux/environment-validation.md)
