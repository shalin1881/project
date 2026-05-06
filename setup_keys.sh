#!/bin/bash
# setup_keys.sh - Setup SSH and age keys for secure file sharing

set -e  # Exit on error

echo "=== Secure File Sharing Tool - Key Setup ==="

# Create directories
mkdir -p ~/.ssh ~/.config/age
chmod 700 ~/.ssh ~/.config/age

# SSH Key (ed25519)
if [ ! -f ~/.ssh/id_ed25519 ]; then
    echo "Generating SSH ed25519 key..."
    ssh-keygen -t ed25519 -C "humanrights-$(whoami)@$(hostname)" -f ~/.ssh/id_ed25519 -N ""
    echo "SSH Public key:"
    cat ~/.ssh/id_ed25519.pub
    echo "Share this public key with server admin for authorized_keys."
else
    echo "SSH key already exists."
fi

# age Key
if [ ! -f ~/.config/age/key.txt ]; then
    echo "Generating age keypair..."
    age-keygen -o ~/.config/age/key.txt
    echo "Age Public key (share this with senders):"
    age-keygen -y ~/.config/age/key.txt
else
    echo "age key already exists."
fi

chmod 600 ~/.ssh/id_ed25519 ~/.config/age/key.txt

echo "Setup complete! Keep private keys SECRET."
echo "Public keys can be shared safely."
