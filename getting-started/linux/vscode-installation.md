# Visual Studio Code on a Linux Workstation

This guide is for a personal Linux desktop workstation running RHEL, CentOS Stream, Rocky Linux, AlmaLinux, or Fedora. The desktop edition requires a supported graphical environment. Do not install VS Code or GitHub Copilot on the assigned Linux lab server; the lab is a command-line execution and testing environment.

## Identify your distribution and architecture

Open a terminal and run:

```bash
cat /etc/os-release
uname -m
```

`cat` prints the operating-system identification file. `uname -m` prints the machine architecture; common values are `x86_64` (64-bit Intel/AMD) and `aarch64` (64-bit ARM). Select the VS Code RPM for the matching architecture. If the workstation has no supported graphical desktop, use another approved personal workstation rather than installing the desktop application on the lab server.

## Install with Microsoft's official RPM repository (recommended)

This method configures the official Microsoft repository so DNF can install and update VS Code. Run it on a personal workstation you administer. If you do not have administrator access, contact your workstation administrator.

### Import the Microsoft signing key

```bash
sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc
```

`sudo` requests administrator privileges. `rpm` is the package-management utility used to manage RPM package signing keys; `--import` adds the public Microsoft signing key to the local RPM trusted-key database. The key lets RPM/DNF verify packages signed by Microsoft. This command does not download or install VS Code.

### Create the repository configuration

```bash
sudo tee /etc/yum.repos.d/vscode.repo > /dev/null <<'EOF'
[code]
name=Visual Studio Code
baseurl=https://packages.microsoft.com/yumrepos/vscode
enabled=1
autorefresh=1
type=rpm-md
gpgcheck=1
gpgkey=https://packages.microsoft.com/keys/microsoft.asc
EOF
```

`/etc/yum.repos.d/` is where DNF reads repository configuration files; `vscode.repo` names this configuration. `tee` reads text from standard input and writes it to the named file. `sudo tee` is used because the system directory requires administrator permissions. `> /dev/null` redirects `tee`'s duplicate standard output to `/dev/null` (a special device that discards data), while `tee` still writes the repository file.

`<<'EOF'` starts a here-document: the following lines are provided as input until a line containing only `EOF`. The quotes around `EOF` prevent the shell from expanding variables or interpreting substitutions in the repository text. The closing `EOF` must be on its own line.

The repository entries mean:

- `[code]` is the repository identifier.
- `name=Visual Studio Code` is the human-readable repository name.
- `baseurl=...` is Microsoft's repository location.
- `enabled=1` enables DNF to use this repository.
- `autorefresh=1` tells DNF to refresh repository metadata automatically.
- `type=rpm-md` identifies the repository metadata format.
- `gpgcheck=1` requires DNF to verify RPM package signatures. Keep this enabled.
- `gpgkey=...` gives DNF the URL for the Microsoft public key used to verify packages.

### Install and verify VS Code

```bash
sudo dnf install --refresh code
command -v code
code --version
```

`dnf install` installs the package named `code`; `--refresh` refreshes repository metadata before resolving the installation. DNF verifies package signatures using the configured key and signature-check setting. Do not bypass signature verification. `command -v code` asks the shell where the `code` command is located. `code --version` prints the installed VS Code version; `--version` requests information and does not launch the editor.

To update VS Code later using this repository:

```bash
sudo dnf upgrade code
```

`dnf upgrade` updates the installed `code` package to an available version from the configured repositories. `sudo` is needed to update system packages.

## Alternative: install the official Microsoft RPM manually

Use this method if you cannot use the repository method. The manual package does not configure the Microsoft repository for ongoing updates.

1. Compare `uname -m` with the architecture selector on Microsoft's [official VS Code Linux download page](https://code.visualstudio.com/docs/setup/linux). Choose **RPM x64** for `x86_64` or **RPM Arm64** for `aarch64`; stop and ask an administrator if the architecture is different.
2. Import Microsoft's public signing key as shown in the previous section. This is required for RPM signature verification.
3. Open Microsoft's [official VS Code download page](https://code.visualstudio.com/download), select the Linux **RPM** package for the matching architecture (**x64** for `x86_64`, **Arm64** for `aarch64`), and download it. In the file manager, place the downloaded RPM in the directory where you will run the terminal commands and rename it to `code.rpm` so the following commands can use that exact filename. If the download fails, verify network access and try the official page again; do not use a third-party package.
4. Verify the downloaded RPM signature before installation:

   ```bash
   rpm --checksig --verbose code.rpm
   ```

   `--checksig` checks the package's signature and digest; `--verbose` requests detailed verification output; `code.rpm` is the downloaded file. Continue only if RPM reports successful checks using the imported Microsoft key. If the signature is missing, invalid, or cannot be verified, stop: do not install the package, do not turn off signature checks, and ask an administrator.
5. Install the local RPM using DNF:

   ```bash
   sudo dnf install ./code.rpm
   ```

   `./code.rpm` means the file named `code.rpm` in the current directory. DNF resolves dependencies and keeps package signature checks enabled. `sudo` requests the privilege needed for system installation.
6. Verify with `command -v code` and `code --version`, as above. For future manual updates, download and verify a fresh official RPM for the matching architecture, then install that local file with DNF. The manual method does not automatically configure update checks from Microsoft's repository.

If the download command fails, use the official download page in a browser and ensure the package is Microsoft's official RPM for the correct architecture. Do not use packages from third-party download sites.

## Configure VS Code for the workshop

### Open the cloned workshop repository

Launch VS Code as your regular desktop user, not with `sudo`. In a terminal, change into the directory containing your personal clone and open that directory:

```bash
cd bashtothefuture
code .
```

`cd` changes the shell's working directory; `bashtothefuture` is the directory name and may differ if you chose another clone location. `code` launches Visual Studio Code, and `.` means the current directory. Opening the repository folder lets VS Code apply the workshop's shared workspace settings and extension recommendations.

### Explorer and integrated terminal

- **Explorer:** select the Explorer icon in the Activity Bar to browse repository folders and open files. The Explorer displays the folder you opened; it does not copy or move files.
- **Integrated terminal:** select **Terminal → New Terminal**. The terminal runs commands in VS Code without leaving the editor. Its shell should be Bash on this Linux workstation.
- **Select Bash:** use the terminal profile dropdown and choose **Bash**. If Bash is not listed, use the Command Palette (`Ctrl+Shift+P`) and search for **Terminal: Select Default Profile**, then choose Bash and open a new terminal. `Ctrl`, `Shift`, and `P` mean hold those keys while pressing `P`. Menu names can vary by VS Code version.

### Install workspace recommendations

Open the Extensions view (`Ctrl+Shift+X`) and select the workspace recommendations offered for this repository. Install and enable the recommended extensions published by GitHub and the ShellCheck extension `timonwong.shellcheck`. Verify each extension's publisher in VS Code before installing it. The recommendations include GitHub Copilot, GitHub Copilot Chat, and ShellCheck.

### Configure LF line endings and ShellCheck

The repository's `.vscode/settings.json` sets LF line endings, UTF-8 encoding, and recognizes `*.sh` files as shell scripts. Open this repository in VS Code so those workspace settings apply. When editing a file, check the status bar's line-ending indicator; it should show **LF**, not **CRLF**.

The ShellCheck extension is enabled by default and provides editor diagnostics for shell scripts. Open a shell script and check its warnings or use the Command Palette to run **ShellCheck: Lint Current Document**. The extension includes ShellCheck binaries for common Linux architectures; the separately installed command-line ShellCheck is still required for terminal validation and the Linux lab.

To make the extension use a specific installed ShellCheck executable, first run `command -v shellcheck` in the integrated terminal. If needed, set `shellcheck.executablePath` in your **User** settings to the full path returned by that command. Do not place a machine-specific executable path in the repository's shared workspace settings. After changing the setting, lint an open shell script again and confirm that diagnostics appear.

### Source Control and GitHub sign-in

The Source Control icon in the Activity Bar displays repository changes and provides Git controls. During onboarding, use it only to confirm that VS Code recognizes the opened repository; script development and Git file operations are introduced during the Bash lessons.

Sign into GitHub from VS Code using the Accounts icon or the GitHub sign-in action. Complete authorization in the browser for the account used for the workshop. Do not share passwords, SSH private keys, authorization codes, or tokens. See [GitHub Copilot Free setup](../common/copilot-setup.md) for the required Copilot configuration and its explanation-only verification prompt.

## Troubleshooting

- **No graphical desktop:** the desktop edition requires a supported graphical environment. Use the approved personal workstation; do not install VS Code on the lab server.
- **Wrong architecture or package:** check `uname -m` and download the matching x64 or Arm64 RPM from Microsoft.
- **RPM signature error:** confirm the Microsoft key was imported and the package came from Microsoft's official download. Stop if verification fails; never disable signature checking.
- **Repository configuration or DNF dependency error:** recheck the file in `/etc/yum.repos.d/vscode.repo`, network access, and configured repositories. Ask your system administrator if you lack privileges.
- **`sudo` denied or permission denied:** contact the workstation administrator; do not work around the restriction.
- **`code: command not found`:** verify installation with `command -v code`, then open a new terminal. If still unavailable, ask the administrator to inspect PATH and package installation.
- **Recommended extensions fail to install:** check network/proxy access, signed-in marketplace availability, and the extension's publisher. Ask the instructor or administrator; do not install unrelated tools.
- **GitHub sign-in or Copilot errors:** verify the intended account and follow the [Copilot setup guide](../common/copilot-setup.md).
- **ShellCheck extension cannot find an executable:** run `command -v shellcheck` in the integrated terminal, set the extension's user-level `shellcheck.executablePath` to that exact path if required, and reopen or lint the document.

Do not disable SELinux, firewalld, or package-signature verification to resolve installation issues. Students without administrator privileges should contact their workstation administrator.

## Verification checklist

- [ ] Distribution and architecture were identified with `cat /etc/os-release` and `uname -m`.
- [ ] VS Code is installed from Microsoft's official RPM repository or official RPM download.
- [ ] `command -v code` returns a path and `code --version` prints a version.
- [ ] VS Code launches as a regular user and opens the personal workshop clone.
- [ ] Explorer and the integrated Bash terminal are available.
- [ ] Workspace recommendations are installed and enabled.
- [ ] LF line endings are active and ShellCheck diagnostics can be viewed.
- [ ] GitHub sign-in and the required Copilot Free setup are complete.
- [ ] VS Code and Copilot are configured on the personal workstation only, not the lab server.

## References

- [Microsoft: Install Visual Studio Code on Linux](https://code.visualstudio.com/docs/setup/linux)
- [Microsoft: VS Code downloads](https://code.visualstudio.com/download)
- [Microsoft: Extension Marketplace](https://code.visualstudio.com/docs/configure/extensions/extension-marketplace)
- [ShellCheck VS Code extension](https://github.com/vscode-shellcheck/vscode-shellcheck)
