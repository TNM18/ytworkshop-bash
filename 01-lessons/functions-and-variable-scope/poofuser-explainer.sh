#!/bin/bash

# The shebang tells Linux to use the Bash interpreter
# located at /bin/bash to execute this script.


# ==================================================
# SECTION 1: GLOBAL VARIABLES
# ==================================================

# Store the path where user home directory archives
# will eventually be saved.
# This assignment does not create the directory.
ARCHIVE_DIR='/archive'


# ==================================================
# SECTION 2: INITIALIZE OPERATION VARIABLES
# ==================================================

# These variables act as switches.
# They store the strings true or false.

# By default, do not delete the user account.
DELETE_USER=false

# By default, do not remove the user's home directory.
REMOVE_HOME=false

# By default, do not archive the user's home directory.
ARCHIVE_HOME=false


# ==================================================
# SECTION 3: DEFINE THE USAGE FUNCTION
# ==================================================

# Create a function named usage.
# The function displays instructions on how to use
# the script correctly.
# Defining a function does not execute it.
usage() {

    # ${0} contains the name or path of the script.
    # [-dra] represents optional command-line options.
    # USER represents the required first username.
    # [USERNAME]... represents additional optional usernames.
    # >&2 redirects the message to standard error.
    echo "Usage: ${0} [-dra] USER [USERNAME]..." >&2

    # Display the purpose of the script.
    echo 'Disable a local Linux account.' >&2

    # Explain what the -d option is intended to do.
    echo '-d Delete the user account.' >&2

    # Explain what the -r option is intended to do.
    echo '-r Remove the home directory associated with the account.' >&2

    # Explain what the -a option is intended to do.
    # Double quotes allow ARCHIVE_DIR to be expanded.
    echo "-a Creates an archive of the user's home directory, stored in ${ARCHIVE_DIR}." >&2

    # Terminate the entire script with exit status 1.
    # Exit status 1 indicates an unsuccessful execution.
    exit 1

# The closing brace marks the end of the function.
}


# ==================================================
# SECTION 4: CHECK COMMAND-LINE ARGUMENTS
# ==================================================

# $# contains the number of arguments passed to the script.
# -eq means numerically equal to.
# Check whether the number of arguments equals zero.
if [[ "$#" -eq 0 ]]; then

    # If no arguments were provided, call the usage function.
    # The function displays instructions and exits the script.
    usage

# End the if statement.
fi


# ==================================================
# SECTION 5: VERIFY ROOT PRIVILEGES
# ==================================================

# EUID is a special Bash variable containing the
# effective user ID of the process running the script.
# The root user's UID is 0.
# -ne means numerically not equal to.
# Check whether the script is running without root privileges.
if [[ "${EUID}" -ne 0 ]]; then

    # Display an error message on standard error.
    echo "ERROR: Please run this script as root." >&2

    # Stop the script and report a failure.
    exit 1

# End the if statement.
fi


# ==================================================
# SECTION 6: PROCESS COMMAND-LINE OPTIONS
# ==================================================

# getopts is a Bash built-in command used to process
# single-letter command-line options.
#
# dra defines the three accepted options:
# d = delete the user account
# r = remove the home directory
# a = archive the home directory
#
# OPTION stores the current option being processed.
#
# The while loop continues as long as getopts
# successfully retrieves another option.
while getopts dra OPTION; do

    # Examine the current value stored in OPTION.
    # The case statement compares it against patterns.
    case "${OPTION}" in

        # Execute this section if OPTION contains d.
        d)

            # Enable the account deletion operation.
            DELETE_USER=true

            # End this case branch.
            ;;

        # Execute this section if OPTION contains r.
        r)

            # Enable the home directory removal operation.
            REMOVE_HOME=true

            # End this case branch.
            ;;

        # Execute this section if OPTION contains a.
        a)

            # Enable the home directory archive operation.
            ARCHIVE_HOME=true

            # End this case branch.
            ;;

        # The asterisk matches any remaining value.
        # This handles invalid or unsupported options.
        *)

            # Display the usage instructions and exit.
            usage

            # End the default case branch.
            ;;

    # End the case statement.
    esac

# End the while loop.
done


# ==================================================
# SECTION 7: REMOVE PROCESSED OPTIONS
# ==================================================

# OPTIND is a special variable maintained by getopts.
# It identifies the position of the next argument
# to be processed.
#
# $(( )) performs arithmetic expansion.
# OPTIND - 1 calculates how many arguments getopts
# has already processed.
#
# shift removes that number of positional arguments.
# This leaves the usernames available for processing.
shift "$((OPTIND - 1))"


# ==================================================
# SECTION 8: VERIFY THAT A USERNAME WAS PROVIDED
# ==================================================

# After removing the options, check how many
# positional arguments remain.
#
# If the argument count is zero, no username remains.
if [[ "$#" -eq 0 ]]; then

    # Display usage instructions and exit.
    usage

# End the if statement.
fi


# ==================================================
# SECTION 9: VALIDATE OPTION COMBINATIONS
# ==================================================

# Check two conditions:
#
# Condition 1:
# REMOVE_HOME contains the string true.
#
# Condition 2:
# DELETE_USER contains the string false.
#
# && means logical AND.
# Both conditions must be true for this block to execute.
#
# This prevents someone from requesting home directory
# removal without also requesting account deletion.
if [[ "${REMOVE_HOME}" == true && "${DELETE_USER}" == false ]]; then

    # Explain why the option combination is invalid.
    echo "ERROR: The -r option requires the -d option." >&2

    # Stop the script and report a failure.
    exit 1

# End the if statement.
fi


# ==================================================
# SECTION 10: INITIALIZE THE EXIT STATUS
# ==================================================

# Assume that all operations will succeed.
# If an error occurs later, change this value to 1.
EXIT_STATUS=0


# ==================================================
# SECTION 11: PROCESS EACH USERNAME
# ==================================================

# "$@" represents all remaining positional arguments.
# Each argument is preserved as a separate value.
#
# The for loop processes one username at a time.
# USERNAME stores the current username.
for USERNAME in "$@"; do

    # Display the username currently being processed.
    echo "Processing user: ${USERNAME}"


    # ==============================================
    # SECTION 12: VERIFY THE LOCAL USER ACCOUNT
    # ==============================================

    # /etc/passwd contains local user account information.
    #
    # cut extracts selected fields from each line.
    # -d ':' defines the colon as the field separator.
    # -f 1 selects the first field, which is the username.
    #
    # The pipe | sends the extracted usernames to grep.
    #
    # grep searches for the requested username.
    # -F treats the username as literal text.
    # -x requires an exact match of the entire line.
    # -q enables quiet mode and suppresses normal output.
    # -- marks the end of command options.
    #
    # ! reverses the success or failure of the pipeline.
    #
    # If grep does not successfully find the username,
    # execute the error-handling instructions.
    if ! cut -d ':' -f 1 /etc/passwd | grep -Fxq -- "${USERNAME}"; then

        # Display an error message on standard error.
        echo "ERROR: Local user ${USERNAME} does not exist." >&2

        # Record that at least one operation failed.
        EXIT_STATUS=1

        # Skip the remaining instructions for this user.
        # Continue processing the next username.
        continue

    # End the if statement.
    fi


    # ==============================================
    # SECTION 13: DISPLAY REQUESTED OPERATIONS
    # ==============================================

    # Confirm that the local user account exists.
    echo "User ${USERNAME} exists."

    # Display whether account deletion was requested.
    echo "Delete account: ${DELETE_USER}"

    # Display whether home directory removal was requested.
    echo "Remove home directory: ${REMOVE_HOME}"

    # Display whether home directory archiving was requested.
    echo "Archive home directory: ${ARCHIVE_HOME}"

    # Print an empty line to separate each user's output.
    echo

# End the for loop.
done


# ==================================================
# SECTION 14: TERMINATE THE SCRIPT
# ==================================================

# Return the final exit status to the operating system.
#
# 0 means all requested users passed validation.
# 1 means at least one error occurred.
exit "${EXIT_STATUS}"