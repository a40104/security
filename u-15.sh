#!/bin/bash

echo "[U-15] Cheak for files with no owner or group"
echo "-------------------------------------------"

RESULT=$(find / \( -nouser -o -nogroup \) -xdev 2>/dev/null)

if [ -z "$RESULT"]; then
   echo "Result: [OK] No unowned files found."
else
   echo "Result: [VULNERABLE] Unowned files detected:"
   echo "$RESULT"
fi
