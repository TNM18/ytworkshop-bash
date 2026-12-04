#!/usr/bin/env bash

# Organization: Yellow Tail Tech
# Workshop: Bash to the Future
# Purpose: Read-only student environment report

set -u

print_section() {
    printf '\n========== %s ==========\n' "$1"
}

show_command_version() {
    local label=$1
    local command_name=$2
    local version_output

    if command -v "$command_name" >/dev/null 2>&1; then
        if version_output=$("$command_name" --version 2>&1); then
            printf '%s: %s\n' "$label" "${version_output%%$'\n'*}"
        else
            printf '%s: Version query failed: %s\n' "$label" "$version_output"
        fi
    else
        printf '%s: Not installed or not on PATH\n' "$label"
    fi
}

printf '%s\n' \
    '========================================' \
    '          YELLOW TAIL TECH' \
    '          BASH TO THE FUTURE' \
    '========================================'

student_name=''
printf 'Enter your first name (optional): '
if ! IFS= read -r student_name; then
    student_name=''
fi
if [[ -z $student_name ]]; then
    student_name='Student'
fi

printf '\nWelcome, %s!\n' "$student_name"
printf 'This report only reads environment information; it does not install or configure software.\n'

print_section 'USER INFORMATION'
printf 'Student name: %s\n' "$student_name"
printf 'System username: %s\n' "$(id -un 2>/dev/null || printf 'Unavailable')"
printf 'Home directory: %s\n' "${HOME:-Unavailable}"
printf 'Current directory: %s\n' "$PWD"
printf 'Login shell: %s\n' "${SHELL:-Unavailable}"

print_section 'SYSTEM INFORMATION'
printf 'Hostname: %s\n' "$(hostname 2>/dev/null || printf 'Unavailable')"
printf 'Operating system: %s\n' "$(uname -s 2>/dev/null || printf 'Unavailable')"
printf 'Kernel version: %s\n' "$(uname -r 2>/dev/null || printf 'Unavailable')"
printf 'Architecture: %s\n' "$(uname -m 2>/dev/null || printf 'Unavailable')"
printf 'Current date: %s\n' "$(date 2>/dev/null || printf 'Unavailable')"

print_section 'DEVELOPMENT ENVIRONMENT'
printf 'Running Bash version: %s\n' "$BASH_VERSION"
show_command_version 'Git' git
show_command_version 'ShellCheck' shellcheck
show_command_version 'VS Code CLI' code
if command -v ssh >/dev/null 2>&1; then
    printf 'OpenSSH: '
    ssh -V 2>&1
else
    printf 'OpenSSH: Not installed or not on PATH\n'
fi

printf '\n========================================\n'
printf 'Environment report completed for %s.\n' "$student_name"
printf 'Happy scripting!\n'
printf '========================================\n'
