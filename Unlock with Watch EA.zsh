#!/bin/zsh --no-rcs

####################################################################################################
#
# Unlock with Apple Watch EA
#
####################################################################################################
#
# Description
#
#   Lists users who have Apple Watch auto-unlock enabled by checking for an active
#   pairing record in each user's AutoUnlock directory.
#
####################################################################################################
#
# HISTORY
#
#   Version 1.0.0, 12.17.2026, Mike Fredette (@beatlemike)
#
####################################################################################################

####################################################################################################
#
# Do The Thing
#
####################################################################################################

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # #
# NOTE: An array is used here to future-proof in case Apple eventually allows more than one watch
# unlock user at a time.
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # #

watch_users=()

# Check every user with a UID over 500 for a pairing record with key data
for user in $(/usr/bin/dscl . -list /Users UniqueID | /usr/bin/awk '$2 > 500 { print $1 }'); do
    plist="/Users/$user/Library/Sharing/AutoUnlock/pairing-records.plist"

    # No pairing record, no watch unlock
    [[ -f "$plist" ]] || continue

    # At least one key means the pairing is active
    if /usr/bin/plutil -p "$plist" 2>/dev/null | /usr/bin/grep -q "=>"; then
        watch_users+=("$user")
    fi
done

# Build the result
if [[ ${#watch_users[@]} -eq 0 ]]; then
    result="Not Enabled for Unlock"
else
    result="Active Users: ${watch_users[*]}"
fi

####################################################################################################
#
# Exit
#
####################################################################################################

echo "<result>${result}</result>"
