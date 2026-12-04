# Git Configuration

## Introduction and learning objectives

Configure Git's commit identity and useful defaults. Understand system, global, and local scopes; how precedence works; and how to inspect settings.

## Why this matters

Git uses configuration to personalize behavior and to identify the author recorded in commits. Configuration is plain text; do not put passwords, tokens, or private keys in it.

## Prerequisites

Git installed and a terminal open. Choose the name and email address you want recorded in commits. A commit email does not itself authenticate you to GitHub.

## Installation or configuration checklist

- [ ] Select the correct scope for each setting.
- [ ] Set `user.name`, `user.email`, `init.defaultBranch`, and `core.editor`.
- [ ] Set line-ending behavior appropriate to your OS.
- [ ] Verify sources and effective values.

## Step-by-step instructions

For your account on this computer, run these commands (replace quoted example values):

```sh
git config --global user.name "Example Student"
git config --global user.email "student@example.com"
git config --global init.defaultBranch main
git config --global core.editor "code --wait"
```

`git config` reads or writes Git settings. `--global` writes the current user's configuration file, usually `~/.gitconfig`. `user.name` and `user.email` are author fields on commits. `init.defaultBranch` selects the initial branch name for newly initialized repositories. `core.editor` selects the editor for Git operations that open an editor; `code --wait` asks VS Code to wait until the edited file is closed. `--wait` prevents Git from continuing before the editor exits. If the `code` command is unavailable, configure VS Code's command line first or use an installed editor (`nano`, `vim`, or `notepad` on Windows), for example `git config --global core.editor "nano"`.

Line endings are OS-dependent. On Windows with Git for Windows, choose:

```sh
git config --global core.autocrlf true
```

On macOS or Linux, choose:

```sh
git config --global core.autocrlf input
```

`core.autocrlf` controls conversion between Windows CRLF working files and LF repository content. `true` converts to CRLF on checkout and LF on commit; `input` converts CRLF to LF on commit but does not convert LF files to CRLF on checkout. For this workshop, shell scripts should be committed as LF. Repository `.gitattributes` rules, if present, can further specify file handling.

## Configuration scopes and precedence

- **System** (`--system`): applies to all users on a computer; typically requires administrator privileges. Example inspection: `git config --system --list --show-origin`.
- **Global** (`--global`): applies to the current OS user across that user's repositories. Example: the commands above.
- **Local** (`--local`): applies only to the current repository, stored in its `.git/config`. Example, run inside a repository: `git config --local core.editor "nano"`.

When the same key is set at multiple scopes, the most specific value wins: local overrides global, which overrides system. Command-line `git -c key=value ...` settings override config files for that invocation. Do not edit system settings on a managed machine without authorization.

## Detailed command explanations

`--list` displays values; `--show-origin` adds the file each value came from; `--show-scope` labels system/global/local scope (supported by modern Git). `--get key` prints the effective value. `--unset key` removes a setting from the chosen scope, and should only be used when you intentionally want to remove it. `git config --global --edit` opens the global file in the configured editor.

## Practical scenarios and expected output

Set global identity once, then override a different identity only in a specific repository with `git config --local user.email "work@example.com"`. In that repository, `git config --show-origin --get user.email` reports the local value and its file. The precise paths differ by OS.

## Verification procedures

```sh
git config --list --show-origin --show-scope
git config --show-origin --get user.name
git config --show-origin --get user.email
git config --show-origin --get init.defaultBranch
git config --show-origin --get core.editor
git config --show-origin --get core.autocrlf
```

Each `--get` prints the effective value and source when configured. If no value exists, Git may exit nonzero; configure it at the intended scope. Review output before sharing because it can disclose local paths and identity information.

## Common errors

- `code: command not found`: use the VS Code platform guide to install the `code` command, or select a working editor.
- Identity typo: set the correct value at the scope that supplied the displayed effective value.
- Windows scripts have CRLF: normalize shell scripts to LF; see [ShellCheck setup](shellcheck-setup.md).

## Troubleshooting

Use `--show-origin --show-scope` to find conflicting values. Correct the setting at that scope or add a deliberate repository-local override. Git commit identity is not GitHub login; see [GitHub authentication](github-authentication.md).

## Acceptance criteria

- [ ] `user.name`, `user.email`, branch default, and editor are configured.
- [ ] Windows users have `core.autocrlf true`; macOS/Linux users have `input`, unless instructed otherwise.
- [ ] You can explain local > global > system precedence.
- [ ] No credential or private key is in Git configuration.

## Knowledge check

1. Which scope should normally hold a personal identity used across repositories?
2. Which setting wins when global and local values conflict?
3. Does `user.email` prove that GitHub SSH authentication works?

## Suggested Copilot learning prompts

- “Explain these `git config --show-origin --show-scope` results and identify which value takes precedence.”
- “What does `core.autocrlf` do on Windows, and why should shell scripts use LF in the repository?”
