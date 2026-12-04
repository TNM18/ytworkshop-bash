# GitHub Copilot Free Setup

## Introduction and learning objectives

Enable the GitHub Copilot Free plan in VS Code, sign in with the GitHub account used for the workshop, open Copilot Chat, and verify that Copilot can explain a concept without writing code.

Copilot setup is required onboarding. Copilot is a learning aid: you remain responsible for understanding, testing, and explaining your own work. Onboarding verifies Copilot with an explanation-only prompt; do not ask it to generate code or solve an existing exercise.

## Why this matters

Copilot can rephrase concepts and help interpret errors while you learn Bash. Its output can be incomplete, incorrect, or unsafe, so it must support rather than replace instruction and your own reasoning.

## Prerequisites

- A GitHub account and internet access.
- Visual Studio Code installed using the [macOS](../macos/vscode-installation.md), [Windows](../windows/vscode-installation.md), or [Linux workstation](../linux/vscode-installation.md) guide.
- The GitHub Copilot and GitHub Copilot Chat extensions installed from the VS Code workspace recommendations or the Extensions view.
- No paid AI subscription is required or expected.

## Installation or configuration checklist

- [ ] Access Copilot Free from the official GitHub Copilot page and confirm the current Free plan is available to your account.
- [ ] Sign into the intended GitHub account from VS Code.
- [ ] Enable GitHub Copilot and GitHub Copilot Chat in VS Code.
- [ ] Open Copilot Chat and verify a non-code explanation prompt.
- [ ] Understand inline suggestions, acceptance/rejection, and Free-plan usage limits.
- [ ] Do not submit confidential information or ask Copilot to generate code or solve an exercise during onboarding.

## Step-by-step instructions

### 1. Access Copilot Free

Use the official [GitHub Copilot plans page](https://github.com/features/copilot/plans) and sign in to your GitHub account. Select or enable **Copilot Free** when offered. Review the current plan details and terms shown by GitHub; availability, included features, and usage allowances can change. A paid subscription is not needed for this workshop.

### 2. Sign into GitHub from VS Code

1. Launch VS Code.
2. Select the Accounts icon in the Activity Bar or the account/profile menu.
3. Choose **Sign in with GitHub** or the GitHub sign-in action shown by VS Code.
4. Complete authorization in the browser for the same GitHub account that has Copilot Free enabled.
5. Return to VS Code and confirm the intended account is signed in.

Do not share authorization codes, passwords, private keys, or recovery codes. If the browser prompt is not expected, cancel and ask the instructor.

### 3. Enable Copilot and Copilot Chat

Open the Extensions view (`Cmd+Shift+X` on macOS; `Ctrl+Shift+X` on Windows and Linux), search for **GitHub Copilot** and **GitHub Copilot Chat**, and verify GitHub is the publisher. Install or enable both if they are not already active. Workspace recommendations may also offer these extensions.

If VS Code requests a reload, reload the window. Copilot and Chat controls can move between the Activity Bar, title bar, and command palette across VS Code versions. Search the Command Palette for **Copilot Chat: Open Chat** or **Chat: Open Chat** if the icon is not visible.

### 4. Open Copilot Chat and verify

Open the Copilot Chat panel from its Activity Bar icon or the Command Palette. Select **Ask** mode if a mode selector is displayed. Enter this exact verification prompt:

> Explain the purpose of Bash scripting in Linux system administration. Do not generate any code.

Expected: Copilot gives a plain-language explanation and does not provide Bash code. If it responds with code, remind it not to generate code and do not copy or run generated material. This onboarding check does not ask Copilot to create a script.

### 5. Understand chat modes

- **Ask** mode answers questions and explains concepts. Use it for onboarding and learning.
- **Agent** mode, when available, can plan or perform workspace actions. It may read or change files and run tools. Do not use Agent mode during onboarding; do not approve file changes or command execution you do not understand.

Names and availability depend on current VS Code, extension, account, and plan versions. If Ask or Agent is not shown, use the available chat interface and follow instructor guidance rather than installing unrelated tools or purchasing a plan.

### 6. Understand inline suggestions

When editing a file, Copilot may display a gray inline completion. Press **Tab** to accept the shown suggestion, or **Esc** to dismiss it. Other key bindings may be customized. Accepting a suggestion inserts it into the file; it does not verify that the content is correct. During onboarding, do not request or accept generated code. You may dismiss any unsolicited code suggestion.

### 7. Use Copilot responsibly

- Ask for explanations and hints before asking for answers.
- Review every suggestion and compare it with lesson material and test results.
- Never paste passwords, private SSH keys, access tokens, personal student data, or confidential code.
- Do not run suggested commands until you understand their purpose and risk.
- Be prepared to explain any code you later choose to use.
- If Copilot is unavailable, contact the instructor. Do not buy a paid plan to complete onboarding.

## Detailed command explanations

No terminal commands are required for Copilot setup. Keyboard shortcuts: `Cmd` means the Command key on macOS; `Ctrl` means Control on Windows and Linux; `Shift` means hold Shift while pressing the other key; `X` is the letter X. Menu names and shortcut mappings can differ by VS Code version or keymap.

## Practical scenarios and expected output

The verification prompt asks for a concept explanation with no code. A correct setup shows a Copilot response in the Chat panel and confirms the signed-in GitHub account. If the response includes code, the verification has not met the requested output; do not use that response.

## Verification procedures

- Confirm VS Code shows the intended GitHub account.
- Confirm both Copilot extensions are installed and enabled.
- Open the Copilot Chat panel.
- Submit the exact non-code verification prompt.
- Confirm the response explains Bash scripting without generating code.
- Check the current Free-plan usage information in GitHub or VS Code; do not assume usage is unlimited.

## Common errors

- **Sign-in loop:** verify the browser authorization completed and that VS Code uses the intended account.
- **No Copilot control:** open Extensions to confirm both GitHub extensions are installed/enabled, then search the Command Palette for Chat actions.
- **No response or service error:** check internet connectivity, GitHub service status, extension updates, and current Free-plan availability/limits.
- **Usage limit reached:** wait for the plan allowance to renew or contact the instructor; a paid plan is not required.
- **Chat offers code despite the prompt:** do not accept it; restate the request as an explanation-only question.

## Troubleshooting

Check that you are signed into the GitHub account where Copilot Free was enabled. Restart VS Code only if requested by an extension or sign-in flow. Do not install Ollama, Continue, Docker, WSL, or other AI tools for this workshop. Do not authorize Agent mode to make changes during onboarding.

## Acceptance criteria

- [ ] Copilot Free is enabled for my GitHub account.
- [ ] VS Code is signed into that account and Copilot/Chat are enabled.
- [ ] I can open Chat and receive a plain-language response to the required prompt without code.
- [ ] I understand Ask and Agent modes where available, and know not to approve unreviewed Agent actions.
- [ ] I understand inline suggestion acceptance/rejection and that accepting does not validate code.
- [ ] I understand the Free plan has usage limits that may change.
- [ ] I can explain why Copilot does not replace my own understanding or testing.

## Knowledge check

1. Which mode should you use for an explanation-only onboarding question?
2. What happens when you accept an inline suggestion?
3. Should you buy a paid plan if a Free usage limit is reached?
4. Why should private keys never be included in a prompt?

## Suggested Copilot learning prompts

- “Explain a Bash concept without generating code.”
- “Give me a hint for understanding this error, but do not modify files or run commands.”
