#!/bin/bash

# Set archive directory variable
ARCHIVE_DIR='/archive'

# Initialize operation variables
DELETE_USER=false
REMOVE_HOME=false
ARCHIVE_HOME=false

# Define usage function
usage() {
    echo "Usage: ${0} [-dra] USER [USERNAME]..." >&2
    echo 'Disable a local Linux account.' >&2
    echo '-d Delete the user account.' >&2
    echo '-r Remove the home directory associated with the account.' >&2
    echo "-a Creates an archive of the user's home directory, stored in ${ARCHIVE_DIR}." >&2
    exit 1
}

# Check if arguments were provided
if [[ "$#" -eq 0 ]]; then
    usage
fi

# Verify root privileges
if [[ "${EUID}" -ne 0 ]]; then
    echo "ERROR: Please run this script as root." >&2
    exit 1
fi

# Process command-line options
while getopts dra OPTION; do
    case "${OPTION}" in
        d)
            DELETE_USER=true
            ;;
        r)
            REMOVE_HOME=true
            ;;
        a)
            ARCHIVE_HOME=true
            ;;
        *)
            usage
            ;;
    esac
done

# Remove processed options
shift "$((OPTIND - 1))"

# Check if a username was provided
if [[ "$#" -eq 0 ]]; then
    usage
fi

# Prevent removing a home directory without deleting the account
if [[ "${REMOVE_HOME}" == true && "${DELETE_USER}" == false ]]; then
    echo "ERROR: The -r option requires the -d option." >&2
    exit 1
fi

# Initialize exit status
EXIT_STATUS=0

# Process each username
for USERNAME in "$@"; do

    echo "Processing user: ${USERNAME}"

    # Verify that the user exists locally
    if ! cut -d ':' -f 1 /etc/passwd | grep -Fxq -- "${USERNAME}"; then
        echo "ERROR: Local user ${USERNAME} does not exist." >&2
        EXIT_STATUS=1
        continue
    fi

    # Display requested operations
    echo "User ${USERNAME} exists."
    echo "Delete account: ${DELETE_USER}"
    echo "Remove home directory: ${REMOVE_HOME}"
    echo "Archive home directory: ${ARCHIVE_HOME}"
    echo

done

exit "${EXIT_STATUS}"