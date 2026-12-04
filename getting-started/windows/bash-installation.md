# Bash and ShellCheck on Windows

## Introduction and learning objectives

Use Git Bash as the workshop Bash shell, install ShellCheck CLI, configure Windows PATH where needed, and keep shell scripts using LF line endings.

## Why this matters

Windows does not use Bash as its native command shell. Git Bash includes Bash for interactive work; the assigned Linux server is still required for Linux behavior. ShellCheck catches common script issues.

## Prerequisites

Install [Git for Windows](git-installation.md). Commands are marked **PowerShell** or **Git Bash**.

## Installation or configuration checklist

- [ ] Git Bash opens and recognizes `bash`.
- [ ] Install ShellCheck CLI with WinGet or official package source.
- [ ] Verify PATH from Git Bash and PowerShell as relevant.
- [ ] Configure Git line endings and LF for scripts.

## Step-by-step instructions

**PowerShell** — install ShellCheck from WinGet if the package is listed and publisher is verified:

```powershell
winget install --id koalaman.shellcheck --exact --source winget
```

`install` requests installation; `--id` selects the package; `--exact` requires an exact match; `--source winget` uses WinGet's source. Package catalog IDs can change; verify current ID and publisher with `winget search ShellCheck` before installing. If unavailable, use ShellCheck's official installation instructions or ask the administrator.

Close/reopen terminals. In **Git Bash**, run:

```bash
bash --version
shellcheck --version
command -v shellcheck
shellcheck --shell=bash 00-getting-started/common/my_environment.sh
```

`--version` displays tool versions; `command -v` prints the executable found through PATH; `--shell=bash` tells ShellCheck which shell syntax to analyze; the final argument is the existing workshop example file. ShellCheck analyzes it but does not execute it.

To add a known installation folder to the Windows user PATH, use **Windows Settings → System → About → Advanced system settings → Environment Variables**. Add the actual directory containing `shellcheck.exe`, not the executable filename. Sign out/in or reopen terminals to refresh PATH. Ask an administrator if policy prevents changes.

## Detailed command explanations

**Git Bash:** `PATH` is colon-separated inside the Bash environment, even though Windows stores PATH as semicolon-separated entries. Git for Windows translates paths for its own environment. Do not copy arbitrary folders into PATH. Use Git's Windows configuration `core.autocrlf true` for general text; repository `.gitattributes` should enforce LF for `*.sh` when available. Convert a specific file with a trusted editor's line-ending control rather than changing all files blindly.

CRLF is carriage-return plus line-feed; LF is line-feed only. A Bash shebang with CRLF may be interpreted as containing a stray carriage return and produce “bad interpreter” errors.

## Practical scenarios and expected output

`shellcheck --version` prints a version. A clean `shellcheck --shell=bash 00-getting-started/common/my_environment.sh` generally prints nothing and exits 0. Findings include `SC####` codes. Creating and running student scripts is introduced during the Bash lessons.

## Verification procedures

**PowerShell:** `where.exe shellcheck` checks the Windows PATH. **Git Bash:** `command -v shellcheck` and `shellcheck --version` verify the analyzer. The `file` command can identify line endings in an existing file if installed. In VS Code, the status bar shows `CRLF`/`LF`; select `LF` for shell scripts and save.

## Common errors

- `shellcheck` not recognized: installation failed, wrong PATH, or old terminal.
- WinGet ID not found: check `winget search ShellCheck` and official release details.
- `bad interpreter` or `^M`: convert script to LF.
- `git diff` shows every line modified: line-ending conversion may have changed the file.

## Troubleshooting

Check `where.exe` in PowerShell and `command -v` in Git Bash. Reopen terminals after PATH edits. Check `git config --show-origin --get core.autocrlf` and repository `.gitattributes`. Avoid mass line-ending changes without reviewing `git diff`.

## Acceptance criteria

- [ ] Git Bash executes Bash.
- [ ] ShellCheck CLI is found from the intended terminal.
- [ ] Bash scripts are saved as LF.
- [ ] `shellcheck --shell=bash` runs without shell/command errors.

## Knowledge check

1. Is Git Bash the Linux lab?
2. What is the difference between LF and CRLF?
3. What does `--shell=bash` tell ShellCheck?

## Suggested Copilot learning prompts

- “Explain why this Bash file with CRLF line endings reports a bad interpreter.”
- “Explain my ShellCheck diagnostics without automatically rewriting the script.”
