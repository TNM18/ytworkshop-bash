# Modern Bash on macOS

## Introduction and learning objectives

Install modern Bash with Homebrew, identify the macOS-provided Bash 3.2 versus modern Bash, and run either explicitly without replacing system files.

## Why this matters

macOS has historically shipped Bash 3.2 due to licensing choices. Workshop scripts use Bash features available in modern Bash; newer Bash is useful for interactive practice and testing.

## Prerequisites

Complete [Homebrew setup](git-installation.md), then open macOS Terminal. Apple silicon and Intel Homebrew prefixes differ.

## Installation or configuration checklist

- [ ] Install Bash through Homebrew.
- [ ] Identify the installed Homebrew Bash path.
- [ ] Compare it with `/bin/bash`.
- [ ] Verify the installed Bash versions without executing a student script.

## Step-by-step instructions

In macOS Terminal:

```sh
brew install bash
brew --prefix bash
```

`brew install bash` installs the package; `brew --prefix bash` prints its installation directory. The binary is usually `/opt/homebrew/bin/bash` on Apple silicon or `/usr/local/bin/bash` on Intel. Verify:

```sh
/bin/bash --version
"$(brew --prefix bash)/bin/bash" --version
```

`/bin/bash` is Apple's system Bash (often version 3.2); the quoted command substitution constructs the Homebrew Bash path, then runs its `--version` option. Bash can run a script by name, but script execution is introduced during the Bash lessons, not onboarding.

Do not replace `/bin/bash`, change system protections, or change the default login shell merely for this workshop. If adding a Homebrew PATH entry, use the Homebrew shell environment instructions and understand that it changes command selection in that terminal.

Install ShellCheck as a separate Homebrew formula:

```sh
brew install shellcheck
shellcheck --version
```

`brew install shellcheck` asks Homebrew to install the static analyzer; `--version` verifies the CLI is available. This does not execute or modify any script.

## Detailed command explanations

`--version` prints version/build information. `brew --prefix bash` outputs only the formula prefix. `$(...)` performs command substitution; quotes around the result preserve it as one path argument. A script's shebang such as `#!/usr/bin/env bash` selects `bash` from PATH when executed directly.

## Practical scenarios and expected output

`/bin/bash --version` may say GNU Bash 3.2.57. The Homebrew invocation should show a newer 5.x or later version. Exact versions change.

## Verification procedures

Run both Bash version commands, `command -v bash`, and `shellcheck --version`. Record which Bash executable is selected. Do not create or execute a student script during onboarding.

## Common errors

- `brew: command not found`: finish Homebrew PATH setup.
- `shellcheck: command not found`: run `brew install shellcheck`, then reopen Terminal.
- Version remains 3.2: you queried `/bin/bash` or PATH selects it; run the explicit Homebrew path.
- `bad interpreter`: check shebang path and LF line endings.

## Troubleshooting

Compare `brew --prefix bash`, `command -v bash`, and both version outputs. Homebrew package paths vary by CPU architecture. Do not copy a Homebrew binary path from another Mac.

## Acceptance criteria

- [ ] Homebrew Bash is installed and its version verified.
- [ ] ShellCheck is installed and its version verified.
- [ ] You can explain why `/bin/bash` may report 3.2 without changing or executing a script.
- [ ] System Bash remains untouched.

## Knowledge check

1. Why does macOS include Bash 3.2?
2. How can you explicitly run Homebrew Bash?
3. Does Homebrew Bash automatically replace the system shell?

## Suggested Copilot learning prompts

- “Compare the behavior of Bash 3.2 and Bash 5 for this script without assuming its version.”
- “Explain what `/usr/bin/env bash` resolves to in a shell script.”
