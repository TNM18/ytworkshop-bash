# Visual Studio Code on Windows

## Introduction and learning objectives

Install Visual Studio Code, open the workshop repository, use Explorer and the integrated Git Bash terminal, install recommended extensions, and verify LF line endings and ShellCheck integration.

## Why this matters

VS Code is the workshop editor on your Windows computer. Git Bash provides the Bash-compatible integrated terminal; the assigned Linux lab remains the environment for testing Linux administration behavior.

## Prerequisites

- Windows 10/11 with internet access and permission to install applications.
- Complete [Windows workstation setup](README.md), including Git for Windows/Git Bash, Bash, and ShellCheck.
- Complete [repository setup](../common/repository-setup.md) and clone your personal fork.

## Installation or configuration checklist

- [ ] Download and install VS Code from the official Microsoft source.
- [ ] Launch VS Code and verify the `code` command-line launcher.
- [ ] Open the cloned workshop repository.
- [ ] Navigate Explorer and open the integrated Git Bash terminal.
- [ ] Install the workspace-recommended extensions.
- [ ] Configure LF and verify ShellCheck from the terminal and editor.
- [ ] Locate Source Control and understand it displays local repository changes.

## Step-by-step instructions

### Install and launch

Download the Windows installer from [code.visualstudio.com](https://code.visualstudio.com/). Run it, review the installer prompts, and enable the option to add VS Code to PATH if offered. Launch VS Code from the Start menu.

Alternatively, in **PowerShell** with WinGet available:

```powershell
winget install --id Microsoft.VisualStudioCode --exact --source winget
```

`winget` is Windows Package Manager; `install` requests installation; `--id` selects the package identifier; `Microsoft.VisualStudioCode` is the package ID; `--exact` requires an exact match; `--source winget` selects that package source. Review the publisher and prompts. Close and reopen PowerShell after installation.

In PowerShell, verify and open the repository:

```powershell
code --version
code .
```

`code` is VS Code's launcher; `--version` requests version information; `.` means the current directory. Run `code .` from the cloned workshop repository directory. You can also launch VS Code and use **File → Open Folder** to select your local `bashtothefuture` clone.

If `code` is not recognized, rerun the installer/repair and enable **Add to PATH**, then open a new PowerShell window.

### Use Explorer and the integrated terminal

The **Explorer** icon in the Activity Bar opens the file and folder tree. Select a folder to expand it and a file to open it. Use the repository root to navigate to onboarding, lessons, and exercises.

Open the integrated terminal using **Terminal → New Terminal** or the Command Palette action **Terminal: Create New Terminal**. Use the terminal profile dropdown to select **Git Bash**. If it is not selected by default, use **Terminal: Select Default Profile**, choose **Git Bash**, and create a new terminal.

Confirm the integrated shell:

```bash
echo "$BASH_VERSION"
```

Expected: Bash version information. If the result is blank or the prompt is PowerShell, select Git Bash from the terminal profile menu and create a new terminal.

### Install recommended extensions

Open **Extensions** from the Activity Bar or press `Ctrl+Shift+X`. Review the workspace recommendations and install the listed GitHub Copilot, GitHub Copilot Chat, and ShellCheck extensions. Check the publisher before installing. The ShellCheck extension complements, but does not replace, the `shellcheck` command-line program.

### Configure LF line endings

The repository recommends LF endings for shell scripts. Open a `.sh` file and inspect the line-ending indicator in the VS Code status bar. If it says `CRLF`, click it, choose **LF**, then save. Workspace settings also set LF as the default for files.

### Verify ShellCheck in the editor

Open an existing Bash example or helper script from the repository. Open the Command Palette with `Ctrl+Shift+P`, run **ShellCheck: Lint Current Document**, then inspect **View → Problems** or press `Ctrl+Shift+M`. The extension should lint the current file; an existing clean script may produce no diagnostic, while a script with a finding displays it in Problems.

In the integrated Git Bash terminal, verify the CLI:

```bash
shellcheck --version
shellcheck --shell=bash 00-getting-started/common/my_environment.sh
```

`--version` prints the CLI version. `--shell=bash` selects Bash syntax; the remaining argument is the script path relative to the repository root. The CLI is used from the terminal. The VS Code extension bundles ShellCheck on common Windows platforms, so it can lint editor files independently of the CLI.

### Understand Source Control

The **Source Control** icon shows local changes and repository state. During this editor tour, identify the panel and understand that it represents changes in your local clone. Git file operations are introduced during Bash lessons, not practiced during onboarding.

## Detailed command explanations

| Command | Purpose |
|---|---|
| `winget install --id Microsoft.VisualStudioCode --exact --source winget` | Requests the exact VS Code package from WinGet's configured source. |
| `code --version` | Prints the installed VS Code CLI version. |
| `code .` | Opens the current directory in VS Code; `.` is a path argument. |
| `echo "$BASH_VERSION"` | Displays the Bash version variable in the integrated terminal; an empty result may mean the terminal is not Bash. |
| `shellcheck --version` | Prints ShellCheck version information. |
| `shellcheck --shell=bash PATH` | Analyzes the specified Bash script without executing it; `--shell=bash` selects the shell dialect and `PATH` is the script filename. |

## Practical scenarios and expected output

Opening the local repository displays its folders in Explorer. A new integrated terminal configured for Git Bash prints a non-empty `$BASH_VERSION`. Opening an existing `.sh` file with a ShellCheck issue can display a diagnostic in Problems; a clean file may show no diagnostics. These checks do not require creating a new script.

## Verification procedures

- In PowerShell, run `code --version` and `where.exe code`.
- Run `code .` from the repository directory.
- In the integrated Git Bash terminal, run `echo "$BASH_VERSION"`; expect a version.
- Confirm a `.sh` file shows `LF` in the status bar.
- Run `shellcheck --version` in the integrated terminal.
- Open an existing Bash file, run **ShellCheck: Lint Current Document** from the Command Palette, and inspect Problems for results.
- Confirm the recommended extensions are installed and enabled.

## Common errors

- **`code` not found:** enable **Add to PATH** using the installer or repair option, then reopen PowerShell.
- **Git Bash is not listed:** verify Git for Windows is installed, then restart VS Code.
- **ShellCheck not found:** install it using the [Windows Bash guide](bash-installation.md), then fully quit and reopen VS Code.
- **No ShellCheck diagnostics in the editor:** confirm the extension is enabled and run **ShellCheck: Lint Current Document**. No diagnostics can mean the file passed.
- **Wrong line endings:** select LF from the status bar and save.
- **PowerShell syntax appears in Bash instructions:** select Git Bash for shell commands; use PowerShell only where a guide labels it.

## Troubleshooting

Run `where.exe code` in PowerShell, then `command -v bash` and `command -v shellcheck` in Git Bash. Do not add unverified folders to PATH. On managed computers, ask the administrator about application installation permissions.

## Acceptance criteria

- [ ] VS Code launches and `code --version` succeeds.
- [ ] `code .` opens the cloned workshop repository.
- [ ] Explorer navigation and the integrated Git Bash terminal are understood.
- [ ] Recommended extensions are installed.
- [ ] Shell scripts use LF and ShellCheck works in the terminal and editor.
- [ ] I can identify Source Control as the VS Code panel for repository status.

## Knowledge check

1. What does the dot in `code .` represent?
2. Which integrated terminal should run Bash commands on Windows?
3. Does the ShellCheck VS Code extension replace the ShellCheck CLI?
4. When will Git file operations be introduced and practiced?

## Suggested Copilot learning prompts

- “Explain how the VS Code Explorer differs from the Source Control panel.”
- “Help me verify the integrated terminal is Git Bash without creating a script.”
