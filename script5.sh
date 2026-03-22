#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Priyanshu | Course: Open Source Software

echo "================================"
echo " Open Source Manifesto Generator"
echo "================================"
echo "Answer three questions below:"
echo ""

# --- Ask user three questions ---
read -p "1. Name one open source tool you use every day: " TOOL
read -p "2. In one word, what does freedom mean to you: " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

# --- Get current date ---
DATE=$(date '+%d %B %Y')

# --- Output file name ---
OUTPUT="manifesto_$(whoami).txt"

# --- Write manifesto to file ---
echo "================================" > $OUTPUT
echo " My Open Source Manifesto" >> $OUTPUT
echo " Date: $DATE" >> $OUTPUT
echo "================================" >> $OUTPUT
echo "" >> $OUTPUT
echo "Every day I use $TOOL which is a product of open source collaboration." >> $OUTPUT
echo "To me freedom means $FREEDOM and that is exactly what open source gives us." >> $OUTPUT
echo "I believe in sharing technology openly and one day I will build $BUILD" >> $OUTPUT
echo "and share it freely with the world just like VLC was shared with us." >> $OUTPUT
echo "" >> $OUTPUT
echo "Open source is not just software — it is a movement." >> $OUTPUT
echo "================================" >> $OUTPUT

echo ""
echo "Manifesto saved to $OUTPUT"
echo "================================"
cat $OUTPUT
