#!/bin/bash

LOGFILE="user_management.log"

# Check if script is run as root
if [ "$EUID" -ne 0 ]; then
    echo "ERROR: Run as root!" | tee -a $LOGFILE
    exit 1
fi

# Check if username provided
if [ -z "$1" ]; then
    echo "Usage: $0 <username>" | tee -a $LOGFILE
    exit 1
fi

USER=$1

# Check if user already exists
if id "$USER" &>/dev/null; then
    echo "ERROR: User '$USER' already exists." | tee -a $LOGFILE
    exit 1
fi

# Create user
useradd -m $USER

# Check useradd success
if [ $? -eq 0 ]; then
    echo "SUCCESS: User '$USER' created." | tee -a $LOGFILE
else
    echo "ERROR: Failed to create user." | tee -a $LOGFILE
    exit 1
fi

# Set password
echo "$USER:password123" | chpasswd
echo "Password set for '$USER'." | tee -a $LOGFILE

