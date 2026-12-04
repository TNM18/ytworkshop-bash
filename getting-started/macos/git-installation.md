# Install Homebrew and Git on macOS

## Introduction and learning objectives

Install Homebrew, understand Apple silicon versus Intel installation paths, and install or verify Git without replacing macOS system tools.

## Why this matters

Homebrew provides current developer tools and a consistent way to update them. Git is the version-control tool used throughout the workshop.

## Prerequisites

macOS Terminal, internet access, and an administrator password if requested. Check **Apple menu → About This Mac** to identify Apple silicon or Intel. Install Apple's Command Line Tools if prompted.

## Installation or configuration checklist

- [ ] Install Homebrew from its official project instructions.
- [ ] Add the correct Homebrew shell environment to PATH.
- [ ] Install or verify Git.
- [ ] Check the executable paths and versions.

## Step-by-step instructions

Open macOS Terminal. Visit `https://brew.sh` and confirm the current official installation instructions. The standard installer command is:

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

This runs Bash with `-c` (execute the following command string). `$(...)` captures the output of the enclosed command. `curl` fetches the official install script; `-f` treats HTTP errors as failures, `-s` suppresses progress, `-S` shows errors, and `-L` follows redirects. Review the official command and installer prompts before proceeding; do not run lookalike commands from untrusted sites. Homebrew may request Apple's Command Line Tools.

At the end, Homebrew prints commands to configure your shell. For Apple silicon, the usual setup uses `/opt/homebrew`; for Intel, `/usr/local`. Follow the exact instructions printed by your installer. For example, Apple silicon zsh users may run:

```sh
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"
```

`echo` prints the configuration line; `>>` appends it to the zsh login profile; `eval` executes the generated shell setup in the current terminal. Do not use the Apple silicon path on Intel; use the installer-provided Intel instructions.

Then install Git:

```sh
brew install git
```

`brew` invokes Homebrew; `install` requests installation of the package named `git`. Homebrew might instead use Apple's Git if already available; `brew install git` makes the Homebrew version available.

## Detailed command explanations

Homebrew's prefix is typically `/opt/homebrew` on Apple silicon and `/usr/local` on Intel. The CPU architecture can be checked with `uname -m` (`arm64` commonly means Apple silicon; `x86_64` commonly means Intel or translated execution). `brew --prefix` prints the active prefix. PATH is the ordered list of directories searched for commands.

## Practical scenarios and expected output

`brew --version` prints a Homebrew version; `git --version` prints a Git version. `which brew` or `command -v brew` should resolve under the expected prefix. Exact versions vary.

## Verification procedures

```sh
brew --version
brew --prefix
brew doctor
git --version
command -v git
```

These report versions, prefix, diagnostic advice, Git version, and selected executable. `brew doctor` diagnoses but does not normally repair issues. Read any messages; unrelated warnings need not block the workshop.

## Common errors

- `brew: command not found`: add the Homebrew `shellenv` line printed by the installer and restart Terminal.
- Wrong prefix in PATH: follow the architecture-specific instructions; do not hardcode both prefixes.
- Xcode Command Line Tools prompt: accept installation and wait for completion.
- Permission denied: do not make broad permission changes; contact the computer administrator.

## Troubleshooting

Run `uname -m` and `brew --prefix`, then compare with the official setup path. Open a new Terminal after editing `~/.zprofile`. Do not modify `/usr/bin` or replace system Git/Bash.

## Acceptance criteria

- [ ] `brew --version` and `git --version` succeed.
- [ ] Homebrew prefix corresponds to the Mac architecture.
- [ ] `command -v brew` resolves to the configured Homebrew installation.

## Knowledge check

1. What are the common Homebrew prefixes for Intel and Apple silicon?
2. What does `>>` do in the shell-profile example?
3. Does Homebrew replace the system copy of Git?

## Suggested Copilot learning prompts

- “Explain each part of the Homebrew installer command; do not suggest running unverified commands.”
- “Help diagnose this Homebrew PATH issue using `uname -m` and `brew --prefix`.”
