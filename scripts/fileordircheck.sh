#!/bin/bash

backup_dir="/var/1backups"

if [[ -d "$backup_dir" ]]; then
    echo " $backup_dir directory exists."
else
    echo " $backup_dir directory is missing."
fi

