# Workshop Repository Setup

This guide prepares the workshop repository on your personal workstation (macOS, Windows, or Linux desktop) and assigned Linux server. It does not ask you to create a Bash script or practice Git file operations. Those activities are introduced during the Bash lessons.

## Repository, fork, and clone

- The **instructor repository** is the original course repository: [stratoma/bashtothefuture](https://github.com/stratoma/bashtothefuture).
- A **fork** is your GitHub-owned copy of that repository. You will use your own fork, not the instructor's repository, as your personal remote.
- A **clone** is a local copy of a repository on a computer. You will have a clone on your personal workstation and a separate clone on your assigned Linux server.
- A **working directory** is the folder containing the local clone. Git commands run from within this folder can inspect that clone.
- A **commit** is a named snapshot of repository changes. Commit creation and other file operations are taught later in the workshop; no commit is required for onboarding.

## Fork the instructor repository

1. Sign in to GitHub in your browser.
2. Open the instructor repository at <https://github.com/stratoma/bashtothefuture>.
3. Select **Fork**, choose your personal account as the owner, and create the fork.
4. Open your new fork and confirm that its owner is your GitHub username.
5. On your fork's page, select **Code**, choose **SSH**, and copy the URL. It should look like `git@github.com:YOUR_USERNAME/bashtothefuture.git`.

Replace `YOUR_USERNAME` with your GitHub username. It is a placeholder, not a literal username or credential. SSH is the recommended method because SSH authentication is configured during onboarding. Do not share private keys.

If GitHub does not offer a fork option or reports an access/visibility restriction, contact the instructor rather than creating a different repository.

## Clone your fork on your personal workstation

Use the Terminal on macOS, Git Bash on Windows, or a terminal on your Linux workstation. The commands below assume SSH cloning; replace `YOUR_USERNAME` with the username that owns your fork.

```bash
git clone git@github.com:YOUR_USERNAME/bashtothefuture.git
cd bashtothefuture
```

- `git clone` copies the remote repository into a new local folder and configures that remote as `origin`.
- `git@github.com:YOUR_USERNAME/bashtothefuture.git` is the SSH address of your fork. `YOUR_USERNAME` is a placeholder.
- `cd bashtothefuture` changes the current shell directory to the newly cloned folder. `cd` means “change directory”; `bashtothefuture` is the folder name created by `git clone`.

To use HTTPS instead, copy the HTTPS URL from the **Code** menu on your fork and use it after `git clone`. GitHub may ask you to authenticate using its supported secure sign-in method. Do not put a password or personal access token in a URL or command.

Confirm that the clone is the one you expect:

```bash
cd bashtothefuture
git status
git remote -v
git branch --show-current
```

- `git status` reports the current branch and whether the working tree has changes. A fresh clone normally reports a clean working tree.
- `git remote -v` lists configured remote names and their fetch/push URLs. `-v` means verbose, so it displays the URLs.
- `git branch --show-current` prints the name of the currently checked-out branch. The branch name may vary.

For `origin`, verify the URL contains your GitHub username and ends in `bashtothefuture.git`. These inspection commands do not change repository files or send changes to GitHub.

Open the clone in Visual Studio Code after installing its command-line launcher:

```bash
code .
```

`code` starts Visual Studio Code. The single dot `.` means the current directory, so VS Code opens this cloned repository. If the `code` command is unavailable, follow the platform-specific instructions in [macOS VS Code setup](../macos/vscode-installation.md), [Windows VS Code setup](../windows/vscode-installation.md), or [Linux workstation VS Code setup](../linux/vscode-installation.md).

## Configure the instructor repository as upstream

`origin` is the conventional remote name for your personal fork. `upstream` is the conventional name for the instructor's original repository. Naming the remotes this way helps distinguish where your clone came from and where course updates originate.

Add the instructor repository as `upstream`:

```bash
git remote add upstream git@github.com:stratoma/bashtothefuture.git
git remote -v
```

- `git remote add` registers a remote repository address in this local clone.
- `upstream` is the name assigned to the instructor repository.
- `git@github.com:stratoma/bashtothefuture.git` is the instructor repository's SSH URL.
- `git remote -v` lists the configured remote names and URLs. Confirm `origin` points to your fork and `upstream` points to `stratoma/bashtothefuture`.

If you use HTTPS, use the instructor repository's HTTPS URL instead:

```bash
git remote add upstream https://github.com/stratoma/bashtothefuture.git
git remote -v
```

Course updates may be made available from the instructor repository. Fetching or incorporating those updates is reference material for later lessons; it is not part of onboarding.

## Clone your fork on the Linux lab server

Complete the Linux-specific Git and SSH setup in [Linux SSH configuration](../linux/ssh-configuration.md) before cloning. Generate a separate SSH key on the server and register its public key with GitHub. Never copy a private key from your personal computer to the server.

After connecting to the server, use the same fork SSH URL and clone commands shown above. If you choose HTTPS, use the HTTPS URL from your fork and GitHub's secure authentication method. In the Linux clone, verify `origin` points to your personal fork and add `upstream` using the instructor URL as shown above. You can inspect the configuration with:

```bash
git status
git remote -v
git branch --show-current
```

Do not install Visual Studio Code or GitHub Copilot on the Linux server. The server is the workshop's Linux validation and execution environment; the personal workstation is the primary development environment.

## Workshop exercise location

When lessons introduce exercises, use the path specified by the lesson. Session 1 exercises belong under `03-exercises/session-01/`; for example, Lesson 01 identifies its own required exercise path. This setup guide does not ask you to create an exercise file.

## Development workflow preview

The later workshop development path is:

**Personal workstation → GitHub personal fork → Linux lab server**

Students will practice developing locally, using Git to share their work through their fork, and validating Bash scripts on Linux during the Bash lessons. Onboarding only prepares and verifies the required environments.

## Troubleshooting

### `git` is not recognized or cannot be found

Install Git for your platform and open a new Terminal or Git Bash window. Verify installation with `git --version`. Follow the relevant guide from the [Getting Started index](../README.md) if the command is still unavailable.

### `git clone` reports “Repository not found”

Check that the URL is your personal fork's URL and that its owner is spelled correctly. For SSH, verify GitHub authentication using the platform-specific instructions in [GitHub authentication](github-authentication.md). If the fork cannot be created because of repository access restrictions, ask the instructor.

### `Permission denied (publickey)`

The computer's SSH key may not be registered with GitHub, or the SSH agent may not be offering it. Complete the SSH setup for that specific machine using [GitHub authentication](github-authentication.md). Each computer needs its own key pair; do not copy private keys between machines.

### `origin` points to the wrong repository

Use `git remote -v` from inside the clone to inspect its URLs. Check that the clone was made from your personal fork. If you are unsure how to correct the remote configuration, ask the instructor before changing it.

### `upstream` already exists

The instructor remote may already have been configured. Run `git remote -v` and verify that the `upstream` URL is `git@github.com:stratoma/bashtothefuture.git` (or its HTTPS equivalent). Do not add a second remote with the same name.

### `code .` does not work

Install the VS Code command-line launcher using the instructions for [macOS](../macos/vscode-installation.md) or [Windows](../windows/vscode-installation.md), then open a new shell and try again. You can also launch VS Code from the desktop and use **File → Open Folder** to select the cloned `bashtothefuture` folder.
