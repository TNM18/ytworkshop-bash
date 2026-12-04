# Visual Studio Code on macOS

## Introduction and learning objectives

Install Visual Studio Code, open the workshop repository, use the Explorer and integrated Bash terminal, install recommended extensions, and verify LF line endings and ShellCheck integration.

## Why this matters

VS Code is the workshop editor on your Mac. Its integrated terminal can run Bash, while the assigned Linux lab remains the environment for testing Linux administration behavior.

## Prerequisites

- macOS with internet access and permission to install applications.
- Complete [macOS workstation setup](README.md), including Git, Bash, and ShellCheck.
- Complete [repository setup](../common/repository-setup.md) and clone your personal fork.

## Installation or configuration checklist

- [ ] Download and install VS Code from the [official Visual Studio Code website](https://code.visualstudio.com/).
- [ ] Launch VS Code and enable the `code` command-line launcher.
- [ ] Open the cloned workshop repository.
- [ ] Navigate the Explorer and open the integrated Bash terminal.
- [ ] Install the workspace-recommended extensions.
- [ ] Configure LF and verify ShellCheck from the terminal and editor.
- [ ] Locate Source Control and understand it displays local repository changes.

## Step-by-step instructions

### Install and launch

Download the macOS build appropriate for Intel or Apple silicon from [code.visualstudio.com](https://code.visualstudio.com/), open the downloaded archive, and move Visual Studio Code to Applications if prompted. Launch it from Applications, Launchpad, or Spotlight.

Homebrew is an alternative if already configured:

```sh
brew install --cask visual-studio-code
```

`brew` starts Homebrew; `install` requests installation; `--cask` selects a macOS application package; `visual-studio-code` is the package name. This command has no effect unless Homebrew is installed.

In VS Code, open the Command Palette with `Cmd+Shift+P`, search for **Shell Command: Install 'code' command in PATH**, and select it. Close and reopen Terminal so it receives the updated PATH.

Verify and open the repository from macOS Terminal:

```sh
code --version
code .
```

`code` is VS Code's launcher; `--version` requests version information; `.` means the current directory. Run `code .` from the cloned workshop repository root. You can also launch VS Code and choose **File → Open Folder**, then select your local `bashtothefuture` clone.

### Use Explorer and the integrated terminal

The **Explorer** icon in the Activity Bar opens the file and folder tree. Select a folder to expand it and select a file to open it. Use the repository root to navigate to `00-getting-started/`, lessons, and exercises.

Open the integrated terminal with **Terminal → New Terminal** or the Command Palette action **Terminal: Create New Terminal**. Use the terminal profile dropdown to select **bash**. If Bash is not listed, use **Terminal: Select Default Profile** and select Bash if available. The system Bash at `/bin/bash` is acceptable for onboarding; use the Linux lab for the workshop's target Linux behavior.

Confirm the integrated shell:

```bash
echo "$BASH_VERSION"
```

Expected: Bash version information. If the result is blank or the prompt is clearly zsh, select Bash from the terminal profile menu and create a new terminal.

### Install recommended extensions

Open **Extensions** from the Activity Bar or use `Cmd+Shift+X`. Review the workspace recommendations and install the listed GitHub Copilot, GitHub Copilot Chat, and ShellCheck extensions. Check the publisher before installing. The ShellCheck extension complements, but does not replace, the `shellcheck` command-line program.

### Configure LF line endings

The repository recommends LF endings for shell scripts. Open a `.sh` file and inspect the line-ending indicator in the VS Code status bar. If it says `CRLF`, click it, choose **LF**, then save. Workspace settings also set LF as the default for files.

### Verify ShellCheck in the editor

Open an existing Bash example or helper script from the repository. Open the Command Palette with `Cmd+Shift+P`, run **ShellCheck: Lint Current Document**, then inspect **View → Problems** or press `Cmd+Shift+M`. The extension should lint the current file; an existing clean script may produce no diagnostic, while a script with a finding displays it in Problems.

In the integrated terminal, verify the CLI:

```bash
shellcheck --version
shellcheck --shell=bash 00-getting-started/common/my_environment.sh
```

`--version` prints the CLI version. `--shell=bash` selects Bash syntax; the remaining argument is the script path relative to the repository root. The CLI is used from the terminal. The VS Code extension bundles ShellCheck on common macOS platforms, so it can lint editor files independently of the CLI.

### Understand Source Control

The **Source Control** icon shows local changes and repository state. During this editor tour, identify the panel and understand that it represents changes in your local clone. Git file operations are introduced during Bash lessons, not practiced during onboarding.

## Detailed command explanations

| Command | Purpose |
|---|---|
| `code --version` | Prints the installed VS Code CLI version. `--version` is an option; no path argument is needed. |
| `code .` | Opens the current directory in VS Code. `.` is the current-directory path argument. |
| `echo "$BASH_VERSION"` | Displays the Bash version variable in the integrated terminal; an empty result may mean the terminal is not Bash. |
| `shellcheck --version` | Prints ShellCheck version information. |
| `shellcheck --shell=bash PATH` | Analyzes the specified Bash script without executing it; `--shell=bash` selects the shell dialect and `PATH` is the script filename. |

## Practical scenarios and expected output

Opening the local repository displays its folders in Explorer. A new integrated terminal configured for Bash prints a non-empty `$BASH_VERSION`. Opening an existing `.sh` file with a ShellCheck issue can display a diagnostic in Problems; a clean file may show no diagnostics. These checks do not require creating a new script.

## Verification procedures

- Run `code --version` in macOS Terminal.
- Run `code .` from the repository root.
- Select Bash for the integrated terminal and confirm `echo "$BASH_VERSION"` prints a version.
- Confirm a `.sh` file shows `LF` in the status bar.
- Run `shellcheck --version` in the integrated terminal.
- Open an existing Bash file, run **ShellCheck: Lint Current Document** from the Command Palette, and inspect the Problems panel for results.
- Confirm the recommended extensions are installed and enabled.

## Common errors

- **`zsh: command not found: code`:** install the `code` launcher from the Command Palette and reopen Terminal.
- **Bash is not listed:** confirm Bash is installed, use **Terminal: Select Default Profile**, or ask the instructor for help with the VS Code terminal profile.
- **ShellCheck not found:** install it using the [macOS Bash guide](bash-installation.md), then fully quit and reopen VS Code so it inherits the updated PATH.
- **No ShellCheck diagnostics in the editor:** confirm the extension is enabled and run **ShellCheck: Lint Current Document**. No diagnostics can mean the file passed.
- **Wrong line endings:** select LF from the status bar and save.

## Troubleshooting

Run `command -v code`, `command -v bash`, and `command -v shellcheck` in the appropriate terminal to see which executables are selected. Do not remove system Bash or manually change protected OS files. On managed Macs, ask the administrator about application installation permissions.

## Acceptance criteria

- [ ] VS Code launches and `code --version` succeeds.
- [ ] `code .` opens the cloned workshop repository.
- [ ] Explorer navigation and the integrated Bash terminal are understood.
- [ ] Recommended extensions are installed.
- [ ] Shell scripts use LF and ShellCheck works in the terminal and editor.
- [ ] I can identify Source Control as the VS Code panel for repository status.

## Knowledge check

1. What does the dot in `code .` represent?
2. How can you tell the integrated terminal is Bash?
3. Does the ShellCheck VS Code extension replace the ShellCheck CLI?
4. When will Git file operations be introduced and practiced?

## Suggested Copilot learning prompts

- “Explain how the VS Code Explorer differs from the Source Control panel.”
- “Help me verify the integrated terminal is Bash without creating a script.”
