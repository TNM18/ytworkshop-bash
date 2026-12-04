# Linux Software Setup: Bash, Git, and ShellCheck

This guide covers RHEL-compatible Linux systems and Fedora. Use it for a personal Linux desktop workstation or as reference for the assigned lab server. The lab server is managed: students must ask its administrator to install or update packages and must not enable repositories or change system configuration themselves.

For the desktop version of Visual Studio Code, use the separate [Linux workstation VS Code guide](vscode-installation.md). VS Code and Copilot are not required on the assigned Linux lab server.

## Identify the operating system and architecture

Run:

```bash
cat /etc/os-release
uname -m
```

`cat` prints a file; `/etc/os-release` identifies the Linux distribution and version. `uname` reports system information, and `-m` selects the machine hardware name. Common results are `x86_64` for 64-bit Intel/AMD and `aarch64` for 64-bit ARM. Send these results to an administrator if you are unsure which instructions apply.

## Check required tools

The Bash lessons require Bash, Git, and ShellCheck. On a personal Linux workstation, check for them with:

```bash
bash --version
git --version
shellcheck --version
```

Each command prints the installed tool's version. `--version` requests version information; it does not change the system. On the assigned lab server, follow the [Linux lab checklist](software-checklist.md) and ask the administrator to resolve missing required tools.

## Install Bash, Git, and the OpenSSH client with DNF

On a personal Linux workstation, check that the configured repositories provide the required packages:

```bash
dnf info bash git openssh-clients
```

`dnf info` displays information about each named package from configured repositories. If a package is unavailable or you do not have administrator access, contact your workstation administrator.

On a personal workstation you administer, install the packages with:

```bash
sudo dnf install bash git openssh-clients
```

`sudo` requests administrator privileges. `dnf install` installs the named packages and any required dependencies, asking for confirmation before proceeding. `bash` provides the Bash shell, `git` provides Git, and `openssh-clients` provides commands such as `ssh` and `ssh-keygen`. On a managed lab server, do not run this command yourself; give missing requirements to the lab administrator.

Verify the commands with `bash --version`, `git --version`, and `ssh -V`. Each prints version information. Continue to the ShellCheck setup below.

## Install ShellCheck with DNF when available

ShellCheck is packaged as `ShellCheck` (capital S and C). Repository availability depends on the distribution and its configured repositories:

- **Fedora:** the package is provided by Fedora repositories.
- **RHEL 9:** EPEL 9 provides ShellCheck, but EPEL and the required CodeReady Builder repository must be configured.
- **CentOS Stream 9:** EPEL 9 provides ShellCheck; the EPEL project directs Stream 9 users to configure CRB and both EPEL and EPEL Next.
- **Rocky Linux and AlmaLinux:** EPEL packages are likely to work on these RHEL-compatible systems, but EPEL/CRB configuration and package availability depend on the release and enabled repositories.

Do not assume the package is in every default repository. Check with `dnf info ShellCheck`. For EPEL setup and exact release-specific prerequisites, use the [official EPEL setup guidance](https://docs.fedoraproject.org/en-US/epel/getting-started/) and ask the system administrator to determine the approved repository configuration.

First check whether an enabled repository offers the package:

```bash
dnf info ShellCheck
```

`dnf` is the package manager; `info` asks it to show information about the named package using configured repositories. If the package is available and you are authorized to administer this machine, install it:

```bash
sudo dnf install -y ShellCheck
```

`sudo` requests administrator privileges. `dnf install` installs the package and required dependencies. `-y` automatically answers yes to confirmation prompts; use it only on a personal workstation you administer, or when an administrator explicitly directs you to. Students must not run this installation on a managed lab server; ask the lab administrator instead.

Verify the installation:

```bash
command -v shellcheck
shellcheck --version
```

`command -v` asks the shell to locate the executable in `PATH`; a path such as `/usr/bin/shellcheck` indicates where the command was found. `PATH` is the list of directories the shell searches for commands. `shellcheck --version` must execute successfully and prints the installed version. These checks accept RPM-managed and manual installations, including binaries in any directory listed in `PATH`; they do not require a particular installation directory or RPM database entry. The Linux environment validator uses these same checks and reports the path and version on success.

To update a DNF-managed installation, use:

```bash
sudo dnf upgrade ShellCheck
```

`dnf upgrade` updates the named package from configured repositories. On a managed lab server, ask the administrator to perform package updates.

## Install the official ShellCheck binary if no package is available

Use this method only on a personal workstation you administer, or when a Linux administrator has approved it for the lab. ShellCheck's official releases provide Linux archives for `x86_64` and `aarch64`; stop and ask an administrator if `uname -m` reports another architecture.

Install the required download and extraction tools:

```bash
sudo dnf install -y wget xz tar
```

`wget` downloads files from a URL, `xz` handles XZ-compressed data, and `tar` extracts the archive. `dnf install` installs these package names; `-y` automatically confirms prompts. `sudo` is needed for system package installation.

Choose the release label and read the machine architecture:

```bash
scversion="stable"
architecture=$(uname -m)
```

`scversion` and `architecture` are shell variables: names on the left of `=` receive the value on the right, with no spaces around `=`. `"stable"` sets the release label to the current stable release. `$(uname -m)` runs `uname -m` and substitutes its output; this is called command substitution. Check that `architecture` is exactly `x86_64` or `aarch64` before downloading.

Create a dedicated temporary directory and move into it:

```bash
tmp_dir=$(mktemp -d)
cd "$tmp_dir"
```

`mktemp -d` creates a uniquely named temporary directory and prints its path. The command substitution saves that path in `tmp_dir`. `cd` changes the current directory; quoting `"$tmp_dir"` keeps the path together even if it contains spaces.

Download the archive from the official ShellCheck release location:

```bash
wget "https://github.com/koalaman/shellcheck/releases/download/${scversion}/shellcheck-${scversion}.linux.${architecture}.tar.xz"
```

The quoted URL protects it from shell word splitting and filename expansion. `${scversion}` and `${architecture}` expand to the values stored in those variables; braces clearly mark each variable name next to punctuation. The final filename contains the release label, operating system, and architecture.

Before extraction, compare the archive with a checksum only if the official [ShellCheck releases page](https://github.com/koalaman/shellcheck/releases) publishes a checksum for that exact archive. Obtain the checksum from that official release page, not an unrelated site, and use `sha256sum` to compare it. For example, after replacing `OFFICIAL_SHA256` with the published digest:

```bash
printf '%s  %s\n' 'OFFICIAL_SHA256' "shellcheck-${scversion}.linux.${architecture}.tar.xz" | sha256sum --check -
```

`printf` formats and prints the digest and exact filename. The pipe (`|`) sends that text to `sha256sum`; `--check` compares the recorded digest with the downloaded file, and `-` tells it to read the checksum record from standard input. Continue only if it reports `OK`. If the official release does not provide a checksum, checksum verification is not available; do not invent one. A successful download alone does not establish a checksum match.

Extract and install:

```bash
tar -xJf "shellcheck-${scversion}.linux.${architecture}.tar.xz"
sudo install -m 755 "shellcheck-${scversion}/shellcheck" /usr/local/bin/shellcheck
```

`tar` handles the archive. Its `-x` option extracts, `-J` decompresses XZ data, and `-f` specifies the archive filename that follows. `install` copies the executable to its destination and sets permissions; `-m 755` gives the owner read, write, and execute permissions and gives group and other users read and execute permissions. `/usr/local/bin` is a conventional location for locally installed commands. `sudo` is required to write there.

Verify that the shell can locate the binary and print its version:

```bash
command -v shellcheck
shellcheck --version
```

The validator does not check RPM package ownership for ShellCheck. If the command is missing from `PATH` or cannot execute, it reports a required failure with administrator guidance. An installed binary whose directory is not in `PATH` is not discoverable until an administrator or user configures the environment appropriately.

### Updating or cleaning up a manual installation

To update a manually installed binary, repeat the download and optional official-checksum verification with the desired release label. Extract it and run the same `sudo install -m 755 ... /usr/local/bin/shellcheck` command; it replaces the previous binary. Manual installations do not update automatically. Confirm the new version with `shellcheck --version`.

The downloaded archive and extracted directory remain inside the dedicated `tmp_dir`. After verifying the installation, inspect only that directory's contents with `find "$tmp_dir" -maxdepth 2 -type f -print`. `find` searches the named directory; `-maxdepth 2` limits how many directory levels it examines, `-type f` selects regular files, and `-print` lists each match. Remove the specific archive and extracted files shown by that command using `rm -- "exact/path/to/file"`; `rm` removes the named file, `--` marks the end of options, and each path must be replaced with a file you have inspected. Then remove empty directories with `rmdir -- "exact/directory/path"`; `rmdir` removes only empty directories. Leave a directory in place if it is not empty. Do not use a broad or uninspected recursive deletion command.

## Troubleshooting

- **DNF cannot find `ShellCheck`:** package availability depends on enabled repositories. Do not assume it is in every default repository. On a lab server, send the error to the administrator. On a personal workstation, consult the distribution's official repository guidance or use the official binary method above.
- **`wget`, `tar`, or `xz` is missing:** install the corresponding dependency only on a machine you administer; on the lab, ask the administrator.
- **Download fails:** check the official release page and network/proxy access; do not substitute a third-party archive.
- **Unsupported architecture:** stop if `uname -m` is not `x86_64` or `aarch64`; ask the administrator for an approved package.
- **Archive or extraction error:** confirm that the filename ends in `.tar.xz`, the download completed, and the archive matches the selected architecture.
- **`sudo` denied or permission denied:** do not bypass the restriction; contact the administrator.
- **`shellcheck: command not found`:** verify `command -v shellcheck`; confirm that `/usr/local/bin` is in `PATH` for a manual installation, then open a new terminal if needed.
- **The VS Code extension cannot find ShellCheck:** first verify `command -v shellcheck` in VS Code's integrated terminal, then follow the [Linux VS Code guide](vscode-installation.md).

Do not disable SELinux, firewalld, or package-signature verification to solve installation problems.

## References

- [Official ShellCheck project and installation notes](https://github.com/koalaman/shellcheck)
- [Official ShellCheck releases](https://github.com/koalaman/shellcheck/releases)
- [Official EPEL getting-started documentation](https://docs.fedoraproject.org/en-US/epel/getting-started/)
