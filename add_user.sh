#!/bin/bash

LOGFILE="user_management.log"
 
if [ "EUID" -ne 0]; then
	echo "erroe: ROOT AS RUN " | tee -a $LOGFILE
	exit 1
fi



if [ -z "$1" ]; then
	echo "usage: $0 <username>" | tee -a $LOGFILE
	exit 1
fi

USER=$1

if id "$USER" &>/dev/null; then
	echo "error; '$USER' already exist." | tee -a $LOGFILE 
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
	 
