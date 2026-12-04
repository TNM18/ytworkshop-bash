#!/bin/bash 

# This script will check for the swap space and add to a file called /tmp/swap

echo "" > /tmp/swap

# Add a title saying Swap space


echo "Swap Space" >> /tmp/swap


free -h | grep -i swap >> /tmp/swap

# Add a title for the root mount
echo "" >> /tmp/swap
echo "Root Mount (/)" >> /tmp/swap

# Append disk usage and mount information for the / directory
df -h / >> /tmp/swap
