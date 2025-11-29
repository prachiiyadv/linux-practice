#!/bin/bash

LOGFILE="user_management.log"

if [ "$EUID" -ne 0 ]; then
    echo "ERROR: Run as root!" | tee -a $LOGFILE
    exit 1
fi

if [ -z "$1" ]; then
    echo "Usage: $0 <username>" | tee -a $LOGFILE
    exit 1
fi

USER=$1

# Check if user exists
if ! id "$USER" &>/dev/null; then
    echo "ERROR: User '$USER' does not exist." | tee -a $LOGFILE
    exit 1
fi

# Delete user and home
userdel -r $USER

if [ $? -eq 0 ]; then
    echo "SUCCESS: User '$USER' deleted." | tee -a $LOGFILE
else
    echo "ERROR: Could not delete user '$USER'." | tee -a $LOGFILE
fi
