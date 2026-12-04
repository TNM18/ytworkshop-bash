#!/bin/bash

config_file="/etc/ssh/sshd_configd"

if [[ -f "$config_file" ]]; then
    echo "SSH configuration file found."
else
    echo "SSH configuration file not found."
fi

