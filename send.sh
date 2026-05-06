#!/bin/bash# send.sh - Encrypt and send file securely

set -e

RECIPIENT=$1
FILE=$2
SSH_HOST=$3  # e.g., user@server-ip

if [ -z "$RECIPIENT" ] || [ -z "$FILE" ] || [ -z "$SSH_HOST" ]; then
    echo "Usage: ./send.sh <recipient-age-pubkey> <file> <user@host>"
    echo "Example: ./send.sh age1... notes.txt Thejesh@192.168.1.100"
    exit 1
fi

if [ ! -f "$FILE" ]; then
    echo "Error: File $FILE not found!"
    exit 1
fi

FILENAME=$(basename "$FILE")
TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
CHECKSUM=$(sha256sum "$FILE" | awk '{print $1}')

echo "1. Generating checksum: sha256:$CHECKSUM"
echo "2. Encrypting for recipient..."
age -o "$FILENAME.age" -r "$RECIPIENT" "$FILE"

echo "3. Transferring encrypted file via scp..."
if scp "$FILENAME.age" "$SSH_HOST:~/$FILENAME.age"; then
    STATUS="SUCCESS"
    echo "Transfer successful!"
else
    STATUS="FAILED (transfer)"
    echo "Transfer failed!"
fi

# Log
LOG_LINE="$TIMESTAMP | $(whoami) | $RECIPIENT | $FILENAME | sha256:$CHECKSUM | $STATUS"
echo "$LOG_LINE" >> transfer.log
echo "Logged: $LOG_LINE"

# Cleanup
rm -f "$FILENAME.age"
echo "Done."
