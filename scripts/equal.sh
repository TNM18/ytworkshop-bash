#!/bin/bash

user_id=$(id -u)

if [[ "$user_id" -eq 0 ]]; then
    echo "You are running as root."
fi

