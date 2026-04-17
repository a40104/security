#!/bin/bash

echo "[U-25] Check for world-writable files"
echo "------------------------------------"

RESULT=$(find / -type f -perm -2 -xdev 2>/dev/null)

if [ -z "$RESULT" ]; then
    echo "Result: [OK] No world-writable files found."
else
    echo "Result: [VULNERABLE] World-writable files detected:"
    echo "$RESULT"
fi
