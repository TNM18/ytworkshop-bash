# Git Concepts for the Bash Workshop

## Introduction and learning objectives

Git is a version-control system that records changes in a project. GitHub hosts Git repositories online and provides collaboration tools. Git and GitHub are taught progressively while you develop and maintain Bash scripts; they are not a separate course.

This short reference explains the working tree, staging area, commits, repository history, and remotes. Repository installation is covered in the dedicated [repository setup guide](repository-setup.md).

## Why this matters

When you begin Bash exercises, Git will help you track and share script changes. GitHub hosts your fork so you can access the same project from your personal workstation and Linux lab. The workstation is where you develop; Linux is where you validate and execute. The future workflow is personal workstation → GitHub personal fork → Linux lab server. Students practice that workflow during Bash lessons, not during onboarding.

## Prerequisites

- Git installed using the [macOS](../macos/git-installation.md), [Windows](../windows/git-installation.md), or [Linux software setup](../linux/software-installation.md) guide.
- Git identity configured using [Git configuration](git-configuration.md).
- Personal fork and local copies configured using [repository setup](repository-setup.md) and [Linux lab setup](../linux/ssh-configuration.md).

## Installation or configuration checklist

- [ ] I understand Git and GitHub are different tools/services.
- [ ] I can explain a working tree, staging area, commit, history, and remote.
- [ ] My personal and Linux repositories have the expected remote URLs.

## Step-by-step instructions

There is no standalone Git course or unrelated Git practice repository. During onboarding, Git is used only to prepare and verify repository configuration, as described in [repository setup](repository-setup.md). Staging, committing, sharing changes, branching, and merging are introduced progressively when they support Bash development in later lessons.

## Detailed command explanations

Git represents your work in three main areas:

1. **Working tree:** the files you see and edit, such as a future Bash exercise open in VS Code.
2. **Staging area:** a selection of changes prepared for a future commit. It allows related changes to be grouped.
3. **Repository history:** the sequence of commits Git has recorded. A commit is a local checkpoint with content and metadata such as author, time, and message.

A **remote** is another copy of a repository that Git can contact. In this workshop, `origin` identifies your personal fork and `upstream` identifies the instructor repository. Remote names are labels associated with URLs.

## Practical scenarios and expected output

When you edit a Bash script during the workshop, the working tree contains your current edit. Lessons will introduce how Git records selected changes and how GitHub stores a remote copy. A successful transfer does not prove that a script passed Linux testing; that requires separate validation in the lab.

## Verification procedures

From inside each cloned workshop repository, inspect its local state and configured remotes:

```bash
git status
git remote -v
```

`git status` reports the current branch and local file state. `git remote -v` prints remote names with their fetch and push URLs; `-v` requests verbose output. Confirm that `origin` points to your fork and `upstream` to the instructor repository. These commands inspect configuration and do not send changes to either remote. See [repository setup](repository-setup.md) for environment configuration.

## Common errors

- **`not a git repository`:** the terminal is not inside the clone. Use the repository setup guide to locate it.
- **Unexpected remote URL:** stop and ask for help before any operation that could send or integrate changes.
- **Git not found:** use the platform installation guide and open a new terminal.
- **Unclear status:** do not guess; ask the instructor to explain the output before proceeding.

## Troubleshooting

Use the platform setup guide for installation issues and [repository setup](repository-setup.md) for fork/clone/remotes. Do not use commands that overwrite local or remote work to resolve an onboarding problem.

## Acceptance criteria

- [ ] I can explain Git versus GitHub.
- [ ] I can describe the working tree, staging area, commit, and history.
- [ ] I know `origin` identifies my fork and `upstream` identifies the instructor repository.
- [ ] I understand Git commands will be introduced in Bash activities, not as a separate course.
- [ ] I understand onboarding prepares the environment and that Git operations are practiced during Bash lessons.

## Knowledge check

1. Which is the file area you edit: working tree, staging area, or repository history?
2. Does a commit automatically upload changes to GitHub?
3. What do `origin` and `upstream` refer to in this workshop?
4. Where will Git commands be taught and practiced?

## Suggested Copilot learning prompts

- “Explain the working tree, staging area, and commit using a future Bash exercise as an example. Do not generate code.”
- “Explain the difference between Git and GitHub without recommending commands that change a repository.”
