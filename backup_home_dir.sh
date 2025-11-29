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
HOME_DIR="/home/$USER"
BACKUP_FILE="/backups/${USER}_$(date +%F_%T).tar.gz"

# Check if home dir exists
if [ ! -d "$HOME_DIR" ]; then
    echo "ERROR: Home directory for '$USER' not found." | tee -a $LOGFILE
    exit 1
fi

# Create backup
tar -czf $BACKUP_FILE $HOME_DIR

if [ $? -eq 0 ]; then
    echo "SUCCESS: Backup created at $BACKUP_FILE" | tee -a $LOGFILE
else
    echo "ERROR: Failed to create backup." | tee -a $LOGFILE
    exit 1
fi
