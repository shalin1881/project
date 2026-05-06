Secure File Sharing Tool

A simple and secure file sharing tool designed for human rights investigators. It allows users to encrypt, transfer, verify, and decrypt sensitive files using **age** encryption, **SSH/scp**, and **SHA-256** checksum.

Key Features
- Encryption for a specific recipient using age public-key encryption
- Secure file transfer over SSH using key-based authentication (no passwords)
- Checksum verification to detect any file corruption or tampering
- Automatic logging of all transfer operations
- Original unencrypted files are never transferred

---
Setup Instructions

1. Make all files executable by using commands
   chmod +x setup_keys.sh 
   chmod +x send.sh 
   chmod +x receive.sh 

2. Generate SSH and age keys
Run ./setup_keys.sh on both sender and receiver machines.
Share your age public key with teammates who will send you files.
Add the sender’s SSH public key to the receiver’s ~/.ssh/authorized_keys file.
Never share your private keys.
Test SSH connection from sender’s machine:Bash 
ssh thejesh@your-server-ip

3. Prepare Test Data
mkdir -p test_files
echo "This is a confidential witness statement for testing." > test_files/notes.txt
echo "Sample report content" > test_files/report.pdf

How to Send and Receive Files
From Sender (Shalin):
./send.sh <recipient-age-public-key> <filename> <username@server-ip>

From Receiver (Thejesh):
# Copy the encrypted file
scp shalin@server-ip:notes.txt.age .
# Decrypt the file
./receive.sh notes.txt.age

Potential output

Sender Side 
=== Secure File Sharing Tool ===
Sender     : shalin
Recipient  : thejesh@192.168.1.100
File       : notes.txt
Original checksum : sha256:8f9a7b6c...
Encrypting file with age...
Encrypted file created: notes.txt.age
Transferring encrypted file...
Transfer completed successfully!
Operation logged in transfer.log
Temporary encrypted file cleaned up.
Done! Thejesh can now decrypt and verify the file.


Receiver Side
text=== Secure File Sharing Tool - Receiver ===
Decrypting using age...
Decryption successful: notes.txt

Computing checksum of decrypted file...
Decrypted checksum : sha256:8f9a7b6c...

=== VERIFICATION INSTRUCTIONS ===
Compare this checksum with the one in sender's transfer.log.
If both match → File is authentic and not tampered.
If they don't match → File may be corrupted. Contact sender immediately.

Process completed.
