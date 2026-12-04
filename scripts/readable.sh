#!/bin/bash

file="/etc/hosts"

if [[ -w "$file" ]]; then
    echo " You are the $USER user, and You can write this file."
else
    echo "You are the $USER user, and You cannot write this file."
fi

