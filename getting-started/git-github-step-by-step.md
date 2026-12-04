# Git and GitHub: Step-by-Step Guide

This guide shows you how to create a repository, add files, commit changes, and push them to GitHub using SSH.

## 1. Verify Git is installed

```bash
git --version
```

- `git`: Runs the Git command-line tool.
- `--version`: Displays the installed version.

On RHEL or CentOS, install Git if needed:

```bash
sudo dnf install -y git
```

- `sudo`: Runs the command with administrative privileges.
- `dnf install`: Installs a package.
- `-y`: Automatically confirms the installation.
- `git`: The package to install.

## 2. Configure Git

```bash
git config --global user.name "Your Name"
git config --global user.email "your-email@example.com"
git config --global init.defaultBranch main
```

- `config`: Manages Git settings.
- `--global`: Applies settings to your current user account.
- `user.name`: Sets the name recorded in commits.
- `user.email`: Sets the email recorded in commits.
- `init.defaultBranch main`: Sets the default branch for new repositories to `main`.

Verify your settings:

```bash
git config --global --list
```

- `--list`: Displays the configured settings.

## 3. Configure SSH authentication

If you already have a working GitHub SSH key, skip key creation and test your connection.

```bash
ls -la ~/.ssh
```

- `ls`: Lists files.
- `-l`: Displays detailed information.
- `-a`: Includes hidden files.
- `~/.ssh`: Your user's SSH directory.

If you need a new key:

```bash
ssh-keygen -t ed25519 -C "your-email@example.com"
```

- `ssh-keygen`: Generates an SSH key pair.
- `-t ed25519`: Selects the Ed25519 key type.
- `-C`: Adds a descriptive comment.

Accept the default filename only if it does not overwrite an existing key. Set a passphrase when prompted. The following commands assume the default filename.

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
cat ~/.ssh/id_ed25519.pub
```

- `ssh-agent -s`: Starts the SSH agent and prints shell setup commands.
- `$(...)`: Captures command output.
- `eval`: Applies the agent's setup commands to your current shell.
- `ssh-add`: Loads your private key into the agent.
- `cat`: Displays the public key.
- `.pub`: Identifies the public key. Never upload or share your private key.

Open https://github.com/settings/keys, select **New SSH key**, paste your public key, and save it.

Test authentication:

```bash
ssh -T git@github.com
```

- `ssh`: Connects using SSH.
- `-T`: Disables terminal allocation.
- `git@github.com`: GitHub's SSH endpoint.

On the first connection, verify the host fingerprint against GitHub's official documentation before accepting it.

Expected message:

```text
Hi YOUR_USERNAME! You've successfully authenticated, but GitHub does not provide shell access.
```

## 4. Create a repository on GitHub

1. Sign in to https://github.com.
2. Open https://github.com/new.
3. Enter `git-practice` as the repository name.
4. Choose Public or Private.
5. Do not add a README, .gitignore, or license yet.
6. Click **Create repository**.

We are creating an empty remote repository because we will create the first file locally.

## 5. Create a local directory

```bash
mkdir ~/git-practice
cd ~/git-practice
pwd
```

- `mkdir`: Creates a directory.
- `~`: Represents your home directory.
- `cd`: Changes your current directory.
- `pwd`: Displays your current directory path.

## 6. Initialize Git

```bash
git init
```

- `init`: Creates a local Git repository and its hidden `.git` directory.

```bash
git status
```

- `status`: Displays the current branch and the state of your files.

## 7. Create a file

```bash
echo "# Git Practice" > README.md
```

- `echo`: Prints text.
- `>`: Redirects output to a file, creating it or replacing its contents.
- `README.md`: A Markdown file that describes your repository.

```bash
git status
```

Git displays `README.md` as an untracked file.

## 8. Stage the file

```bash
git add README.md
```

- `add`: Places changes in the staging area.
- `README.md`: The file to stage.

To stage all eligible changes in the current directory, you can use `git add .` instead. Review your files first.

```bash
git status
git diff --cached
```

- `diff`: Displays changes.
- `--cached`: Displays staged changes that will be included in the next commit.

## 9. Commit the file

```bash
git commit -m "Initial commit"
```

- `commit`: Records staged changes in the local repository.
- `-m`: Supplies a commit message.

```bash
git log --oneline
```

- `log`: Displays commit history.
- `--oneline`: Displays each commit on one line.

## 10. Set the branch name

```bash
git branch -M main
```

- `branch`: Manages branches.
- `-M`: Renames the current branch, allowing replacement of an existing target branch name.
- `main`: The branch name. Use this command here in your new repository.

## 11. Connect to GitHub

Replace `YOUR_USERNAME` with your actual GitHub username.

```bash
git remote add origin git@github.com:YOUR_USERNAME/git-practice.git
```

- `remote`: Manages connections to remote repositories.
- `add`: Creates a remote connection.
- `origin`: The conventional name for your remote repository.
- `git@github.com:YOUR_USERNAME/git-practice.git`: The SSH repository URL.

```bash
git remote -v
```

- `-v`: Displays the remote URLs used for fetching and pushing.

## 12. Push to GitHub

```bash
git push -u origin main
```

- `push`: Uploads local commits to the remote repository.
- `-u`: Sets the upstream tracking branch so future pushes and pulls can use the default remote branch.
- `origin`: The remote repository.
- `main`: The branch to push.

Refresh your GitHub repository page. You should see `README.md`.

```bash
git status
```

Expected result:

```text
On branch main
Your branch is up to date with 'origin/main'.
nothing to commit, working tree clean
```

## 13. Modify a file and push again

```bash
echo "Learning Git and GitHub." >> README.md
git status
git diff
git add README.md
git commit -m "Update README"
git push
```

- `>>`: Appends text without replacing existing contents.
- `git diff`: Displays unstaged changes.
- `git push`: Uploads commits using the upstream configured earlier.

You do not need to repeat `git init` or `git remote add`.

## 14. Clone the repository on another computer

Configure Git and a separate GitHub SSH key on the second computer first. Then run:

```bash
cd ~
git clone git@github.com:YOUR_USERNAME/git-practice.git
cd git-practice
ls -la
```

- `clone`: Downloads the repository and its history, configures `origin`, and checks out the default branch.

You do not need to run `git init` after cloning.

## 15. Pull the latest changes

Inside the cloned repository, check that you are on `main` and the working tree is clean:

```bash
git status
git pull --ff-only origin main
```

- `pull`: Retrieves remote changes and updates the current branch.
- `--ff-only`: Updates only when Git can fast-forward without creating a merge commit. Git stops if the histories have diverged.

## Daily Git workflow

On the computer where you edit your files:

```bash
git status
git diff
git add README.md
git commit -m "Describe your changes"
git push
```

On your second computer, with a clean working tree on `main`:

```bash
git pull --ff-only
```

## Quick reference

| Command | Purpose |
|---|---|
| `git init` | Create a local repository |
| `git status` | Check the state of your files |
| `git add` | Stage changes |
| `git commit` | Save staged changes locally |
| `git remote -v` | Display remote URLs |
| `git push` | Upload commits |
| `git clone` | Download an existing repository |
| `git pull --ff-only` | Retrieve and fast-forward changes |
| `git log --oneline` | View commit history |

Remember: create or edit files, stage changes, commit locally, then push to GitHub.

