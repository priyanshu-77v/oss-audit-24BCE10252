#!/bin/bash
# Script 4: Log File Analyzer
# Author: Priyanshu | Course: Open Source Software

# --- Accept log file and keyword as arguments ---
LOGFILE=${1:-/var/log/pacman.log}
KEYWORD=${2:-"error"}

# --- Counter variable ---
COUNT=0

# --- Check if file exists ---
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File $LOGFILE not found."
    exit 1
fi

echo "================================"
echo " Log File Analyzer"
echo "================================"
echo "File    : $LOGFILE"
echo "Keyword : $KEYWORD"
echo "================================"

# --- Read file line by line ---
while IFS= read -r LINE; do
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

# --- Print result ---
echo "Keyword '$KEYWORD' found $COUNT times"
echo "================================"
echo "Last 5 matching lines:"
echo "----------------------------"
grep -i "$KEYWORD" "$LOGFILE" | tail -5
