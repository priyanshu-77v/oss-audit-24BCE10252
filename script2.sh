#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Priyanshu | Course: Open Source Software

# --- Package to check ---
PACKAGE="vlc"

# --- Check if package is installed ---
if pacman -Qi $PACKAGE &>/dev/null; then
    echo "$PACKAGE is installed!"
    echo "----------------------------"
    pacman -Qi $PACKAGE | grep -E 'Name|Version|Licenses|Description'
else
    echo "$PACKAGE is NOT installed."
fi

echo "----------------------------"

# --- Case statement for philosophy note ---
case $PACKAGE in
    vlc)
        echo "VLC: Built by students, shared with billions — true open source spirit"
        ;;
    firefox)
        echo "Firefox: A nonprofit fighting for an open and free web"
        ;;
    git)
        echo "Git: Born from frustration with proprietary tools — now used by everyone"
        ;;
    python)
        echo "Python: A language shaped entirely by its community"
        ;;
    *)
        echo "An open source tool making the world better"
        ;;
esac
