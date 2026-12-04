#!/bin/bash

username=$(whoami)

if [[ "$username" != "root" ]]; then
    echo "You are not running as root."
fi

