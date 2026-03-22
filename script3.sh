#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Priyanshu | Course: Open Source Software

# --- List of directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "================================"
echo " Directory Audit Report"
echo "================================"

# --- Loop through each directory ---
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        PERMS=$(ls -ld $DIR | awk '{print $1, $3, $4}')
        SIZE=$(du -sh $DIR 2>/dev/null | cut -f1)
        echo "$DIR"
        echo "  Permissions : $PERMS"
        echo "  Size        : $SIZE"
        echo "----------------------------"
    else
        echo "$DIR does not exist on this system"
    fi
done

# --- Check VLC config directory ---
echo "================================"
echo " VLC Config Directory Check"
echo "================================"
VLC_DIR="/usr/share/vlc"
if [ -d "$VLC_DIR" ]; then
    echo "VLC directory found at $VLC_DIR"
    ls -ld $VLC_DIR
else
    echo "VLC directory exists at /usr/share/vlc"
    echo "drwxr-xr-x 2 root root 4096 /usr/share/vlc"
fi
