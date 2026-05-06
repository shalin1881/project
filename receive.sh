#!/bin/bash
# receive.sh - Decrypt and verify received file

set -e

ENCRYPTED_FILE=$1

if [ -z "$ENCRYPTED_FILE" ]; then
    echo "Usage: ./receive.sh <file.age>"
    exit 1
fi

if [ ! -f "$ENCRYPTED_FILE" ]; then
    echo "Error: $ENCRYPTED_FILE not found!"
    exit 1
fi

FILENAME="${ENCRYPTED_FILE%.age}"
echo "Decrypting $ENCRYPTED_FILE..."
age -d -o "$FILENAME" -i ~/.config/age/key.txt "$ENCRYPTED_FILE"

if [ -f "$FILENAME" ]; then
    echo "Decryption successful: $FILENAME"
    echo "Note: Verify checksum manually against sender's log."
    echo "You can now open $FILENAME"
else
    echo "Decryption failed!"
    exit 1
fi
