#!/usr/bin/env bash

# Read-only readiness check for the Bash to the Future Linux lab.
# This script never installs packages or changes system configuration.

set -u

current_os=$(uname -s)

if [[ "$current_os" != "Linux" ]]; then
    printf '[ERROR] This validation script requires Linux.\n' >&2
    printf 'Detected operating system: %s\n' "$current_os" >&2
    printf 'Connect to your assigned Linux lab server and try again.\n' >&2
    exit 1
fi

required_pass=0
required_fail=0
optional_pass=0
optional_skip=0

pass_check() {
    local category=$1
    local description=$2

    printf '[PASS] %s: %s\n' "$category" "$description"
    if [[ $category == REQUIRED ]]; then
        required_pass=$((required_pass + 1))
    else
        optional_pass=$((optional_pass + 1))
    fi
}

fail_required() {
    local description=$1
    local remediation=$2

    printf '[FAIL] REQUIRED: %s\n' "$description"
    printf '       Suggested remediation (administrator): %s\n' "$remediation"
    required_fail=$((required_fail + 1))
}

skip_optional() {
    local description=$1
    local remediation=$2

    printf '[SKIP] OPTIONAL: %s\n' "$description"
    printf '       Optional remediation: %s\n' "$remediation"
    optional_skip=$((optional_skip + 1))
}

check_package() {
    local category=$1
    local package=$2

    if ! command -v rpm >/dev/null 2>&1; then
        if [[ $category == REQUIRED ]]; then
            fail_required "Cannot query required RPM package '$package'; rpm is unavailable" \
                'Ask the lab administrator to verify the RPM-based operating system and package.'
        else
            skip_optional "Cannot query optional RPM package '$package'; rpm is unavailable" \
                'Ask the lab administrator to verify the package if it is needed.'
        fi
    elif rpm -q "$package" >/dev/null 2>&1; then
        pass_check "$category" "RPM package '$package' is installed"
    elif [[ $category == REQUIRED ]]; then
        fail_required "RPM package '$package' is not installed" \
            "sudo dnf install $package"
    else
        skip_optional "RPM package '$package' is not installed" \
            "sudo dnf install $package"
    fi
}

check_command() {
    local category=$1
    local command_name=$2
    local package=$3

    if command -v "$command_name" >/dev/null 2>&1; then
        pass_check "$category" "Command '$command_name' is available"
    elif [[ $category == REQUIRED ]]; then
        fail_required "Required command '$command_name' is unavailable" \
            "Ask the administrator to verify or install package '$package'."
    else
        skip_optional "Command '$command_name' is unavailable" \
            "Ask the administrator about package '$package' if needed."
    fi
}

check_shellcheck() {
    local shellcheck_path
    local shellcheck_version

    if shellcheck_path=$(command -v shellcheck); then
        if shellcheck_version=$(shellcheck --version 2>&1); then
            pass_check REQUIRED 'ShellCheck is available and executes successfully'
            printf 'ShellCheck path: %s\n' "$shellcheck_path"
            printf '%s\n' "$shellcheck_version"
        else
            fail_required 'ShellCheck was found but could not execute' \
                'Ask the lab administrator to repair or install ShellCheck using an approved package or official binary source.'
        fi
    else
        fail_required 'ShellCheck is not available in PATH' \
            'Ask the lab administrator to install ShellCheck using an approved package or official binary source.'
    fi
}

printf '%s\n' '========================================' \
    'BASH TO THE FUTURE - LINUX READINESS' \
    'Read-only checks; no packages or settings will be changed.' \
    '========================================'

os_id=''
os_name=''
os_version=''
if [[ -r /etc/os-release ]]; then
    while IFS='=' read -r key value; do
        value=${value#\"}
        value=${value%\"}
        value=${value#\'}
        value=${value%\'}
        case $key in
            ID) os_id=$value ;;
            NAME) os_name=$value ;;
            VERSION_ID) os_version=$value ;;
        esac
    done < /etc/os-release

    case "$os_id:$os_version" in
        rhel:9|rhel:9.*|rocky:9|rocky:9.*|almalinux:9|almalinux:9.*)
            pass_check REQUIRED "Supported operating system: ${os_name:-$os_id} ${os_version:-unknown}"
            ;;
        *)
            fail_required "Unsupported operating system: ${os_name:-unknown} ${os_version:-unknown} (ID=${os_id:-unknown})" \
                'Use the assigned RHEL 9, Rocky Linux 9, or AlmaLinux 9 lab server.'
            ;;
    esac
else
    fail_required 'Cannot identify operating system; /etc/os-release is unavailable' \
        'Ask the lab administrator to confirm this is the assigned RHEL-compatible Linux server.'
fi

printf '\n%s\n' '--- Required RPM packages ---'
check_package REQUIRED bash
check_package REQUIRED git
check_package REQUIRED openssh-clients
check_package REQUIRED coreutils
check_package REQUIRED findutils
check_package REQUIRED grep
check_package REQUIRED sed
check_package REQUIRED gawk
check_package REQUIRED sudo
check_package REQUIRED procps-ng
check_package REQUIRED util-linux
check_package REQUIRED tar
check_package REQUIRED gzip

printf '\n%s\n' '--- Required commands ---'
check_command REQUIRED bash bash
check_command REQUIRED git git
check_command REQUIRED ssh openssh-clients
check_command REQUIRED ssh-keygen openssh-clients
check_shellcheck
check_command REQUIRED id coreutils
check_command REQUIRED uname coreutils
check_command REQUIRED date coreutils
check_command REQUIRED find findutils
check_command REQUIRED grep grep
check_command REQUIRED sed sed
check_command REQUIRED awk gawk
check_command REQUIRED sudo sudo
check_command REQUIRED ps procps-ng
check_command REQUIRED findmnt util-linux
check_command REQUIRED tar tar
check_command REQUIRED gzip gzip

printf '\n%s\n' '--- Optional RPM packages ---'
check_package OPTIONAL openssh-server
check_package OPTIONAL vim-enhanced
check_package OPTIONAL nano
check_package OPTIONAL tree
check_package OPTIONAL curl
check_package OPTIONAL wget
check_package OPTIONAL dos2unix
check_package OPTIONAL shadow-utils

printf '\n%s\n' '--- Optional commands ---'
check_command OPTIONAL sshd openssh-server
check_command OPTIONAL vim vim-enhanced
check_command OPTIONAL nano nano
check_command OPTIONAL tree tree
check_command OPTIONAL curl curl
check_command OPTIONAL wget wget
check_command OPTIONAL dos2unix dos2unix
check_command OPTIONAL useradd shadow-utils
check_command OPTIONAL usermod shadow-utils
check_command OPTIONAL groupadd shadow-utils
check_command OPTIONAL getent glibc-common
check_command OPTIONAL chage shadow-utils

printf '\n%s\n' '========================================' 'FINAL READINESS REPORT'
printf 'Required checks passed: %d\n' "$required_pass"
printf 'Required checks failed: %d\n' "$required_fail"
printf 'Optional checks passed: %d\n' "$optional_pass"
printf 'Optional checks skipped: %d\n' "$optional_skip"

if (( required_fail == 0 )); then
    printf '%s\n' '[PASS] READY: all required checks passed.'
    printf '%s\n' 'Review optional SKIPs only if a lesson requires those tools.'
    exit 0
fi

printf '%s\n' '[FAIL] NOT READY: resolve the required failures with the lab administrator.'
exit 1
