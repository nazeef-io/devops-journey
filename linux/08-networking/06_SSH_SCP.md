# 06_SSH_SCP.md

# SSH & SCP (Secure Shell)

> **Objective:** Learn SSH architecture, authentication methods, key-based authentication, SSH server configuration, SSH hardening, SCP, troubleshooting, hands-on labs, and interview questions from a Linux Administrator/DevOps perspective.

---

# Table of Contents

1. What is SSH?
2. SSH Architecture
3. SSH Authentication
4. Password Authentication
5. Key-Based Authentication
6. SSH Server Configuration (`sshd_config`)
7. SSH Hardening
8. SCP (Secure Copy)
9. Useful SSH Commands
10. Hands-on Labs
11. Troubleshooting
12. Interview Questions
13. Quick Revision

---

# 1. What is SSH?

SSH (Secure Shell) is a secure network protocol used to remotely access and manage Linux servers.

SSH encrypts all communication between the client and server.

Default Port:

```text
22
```

---

## Why Use SSH?

- Remote server management
- Secure communication
- File transfer
- Remote command execution
- Automation (Ansible, Git, CI/CD)

---

## SSH Example

```text
Administrator PC
        │
        │ SSH (Encrypted)
        ▼
Linux Server
```

---

# 2. SSH Architecture

SSH follows a **Client-Server** model.

```text
+-------------+          SSH (TCP Port 22)          +-------------+
| SSH Client  |  ------------------------------->   | SSH Server  |
| (ssh)       |                                     | (sshd)      |
+-------------+                                     +-------------+
```

### Components

| Component | Description |
|----------|-------------|
| SSH Client | Initiates the connection |
| SSH Server (`sshd`) | Accepts SSH connections |
| Port 22 | Default SSH port |

---

## Check SSH Service

```bash
systemctl status sshd
```

Start SSH:

```bash
sudo systemctl start sshd
```

Enable SSH at boot:

```bash
sudo systemctl enable sshd
```

Restart SSH:

```bash
sudo systemctl restart sshd
```

---

# 3. SSH Authentication

SSH supports two authentication methods:

## Password Authentication

The user enters a username and password.

Example:

```bash
ssh user@192.168.1.100
```

The server asks for the password.

---

## Key-Based Authentication

Uses a **public/private key pair** instead of passwords.

This is the preferred method for:

- DevOps
- Cloud
- Automation
- Production Servers

Advantages:

- More secure
- Faster login
- No password typing
- Supports automation

---

# Password Authentication

Connect to a remote server:

```bash
ssh user@192.168.1.100
```

Connect using a different port:

```bash
ssh -p 2222 user@192.168.1.100
```

---

# 4. Key-Based Login

## Step 1 – Generate SSH Keys

```bash
ssh-keygen
```

Default location:

```text
~/.ssh/
```

Files created:

```text
id_rsa       → Private Key
id_rsa.pub   → Public Key
```

---

## Step 2 – Copy Public Key

```bash
ssh-copy-id user@192.168.1.100
```

Or manually:

```bash
cat ~/.ssh/id_rsa.pub
```

Append it to:

```text
~/.ssh/authorized_keys
```

on the remote server.

---

## Step 3 – Login Without Password

```bash
ssh user@192.168.1.100
```

No password is required.

---

## SSH Key Diagram

```text
Local Machine

id_rsa
(Private Key)
        │
        │
SSH Authentication
        │
        ▼

Remote Server

authorized_keys
(Public Key)
```

---

# 5. SSH Server Configuration

SSH server configuration file:

```text
/etc/ssh/sshd_config
```

View it:

```bash
sudo vi /etc/ssh/sshd_config
```

Restart after changes:

```bash
sudo systemctl restart sshd
```

---

## Common Settings

### Change Port

```text
Port 2222
```

---

### Disable Root Login

```text
PermitRootLogin no
```

---

### Disable Password Authentication

```text
PasswordAuthentication no
```

---

### Enable Public Key Authentication

```text
PubkeyAuthentication yes
```

---

### Limit Users

```text
AllowUsers devops admin
```

---

### Maximum Login Attempts

```text
MaxAuthTries 3
```

---

# 6. SSH Hardening

SSH Hardening improves server security.

Recommended settings:

```text
PermitRootLogin no
PasswordAuthentication no
PubkeyAuthentication yes
MaxAuthTries 3
ClientAliveInterval 300
ClientAliveCountMax 2
```

---

## Best Practices

- Disable root login
- Use SSH keys
- Disable password login
- Change default port (optional)
- Use Firewalld
- Keep OpenSSH updated
- Restrict user access
- Use Fail2Ban (optional)

---

# 7. SCP (Secure Copy)

SCP securely transfers files over SSH.

---

## Copy Local File to Remote Server

```bash
scp file.txt user@192.168.1.100:/home/user/
```

---

## Copy Remote File to Local Machine

```bash
scp user@192.168.1.100:/home/user/file.txt .
```

---

## Copy Directory

```bash
scp -r project/ user@192.168.1.100:/home/user/
```

---

## Copy Using Different Port

```bash
scp -P 2222 file.txt user@192.168.1.100:/home/user/
```

---

# Useful SSH Commands

SSH login:

```bash
ssh user@server
```

Verbose mode:

```bash
ssh -v user@server
```

Generate keys:

```bash
ssh-keygen
```

Copy public key:

```bash
ssh-copy-id user@server
```

View SSH configuration:

```bash
cat /etc/ssh/sshd_config
```

Check SSH service:

```bash
systemctl status sshd
```

Restart SSH:

```bash
systemctl restart sshd
```

---

# Hands-on Labs

## Lab 1

Check SSH service.

```bash
systemctl status sshd
```

---

## Lab 2

Connect to another Linux machine.

```bash
ssh user@192.168.1.100
```

---

## Lab 3

Generate SSH keys.

```bash
ssh-keygen
```

Verify:

```bash
ls ~/.ssh
```

---

## Lab 4

Copy public key.

```bash
ssh-copy-id user@192.168.1.100
```

Login again.

No password should be required.

---

## Lab 5

Edit `sshd_config`.

Change:

```text
PermitRootLogin no
```

Restart SSH:

```bash
sudo systemctl restart sshd
```

---

## Lab 6

Copy a file to another machine.

```bash
scp notes.txt user@192.168.1.100:/home/user/
```

---

## Lab 7

Copy a file from another machine.

```bash
scp user@192.168.1.100:/home/user/file.txt .
```

---

## Lab 8

Copy an entire directory.

```bash
scp -r project user@192.168.1.100:/home/user/
```

---

# Troubleshooting

## SSH Connection Refused

Check SSH service:

```bash
systemctl status sshd
```

---

## Cannot Reach Server

Check network:

```bash
ping SERVER_IP
```

---

## Permission Denied

- Verify username
- Check password
- Verify SSH key
- Check permissions

---

## Check SSH Port

```bash
ss -tln | grep 22
```

---

## Check Firewall

```bash
firewall-cmd --list-services
```

---

## Debug SSH Connection

```bash
ssh -v user@server
```

---

# Interview Questions

### What is SSH?

SSH (Secure Shell) is a secure protocol used for remote administration and secure communication between systems.

---

### What is the default SSH port?

```text
22
```

---

### Which service provides SSH?

```text
sshd
```

---

### Which file configures the SSH server?

```text
/ etc/ssh/sshd_config
```

*(Remove the space after `/` when using the path: `/etc/ssh/sshd_config`.)*

---

### Difference between Password Authentication and Key-Based Authentication?

| Password | Key-Based |
|----------|-----------|
| Uses password | Uses SSH keys |
| Less secure | More secure |
| Manual login | Supports automation |

---

### How do you generate SSH keys?

```bash
ssh-keygen
```

---

### How do you copy your public key to a remote server?

```bash
ssh-copy-id user@server
```

---

### How do you disable root login?

```text
PermitRootLogin no
```

---

### How do you disable password authentication?

```text
PasswordAuthentication no
```

---

### What is SCP?

SCP (Secure Copy) securely transfers files between systems using SSH.

---

### Difference between SSH and SCP?

- **SSH** → Remote login and command execution.
- **SCP** → Secure file transfer over SSH.

---

# Quick Revision

- **SSH** → Secure remote access.
- **Default Port** → 22.
- **SSH Server** → `sshd`.
- **SSH Client** → `ssh`.
- **Generate Keys** → `ssh-keygen`.
- **Copy Public Key** → `ssh-copy-id`.
- **Server Config** → `/etc/ssh/sshd_config`.
- **Restart SSH** → `systemctl restart sshd`.
- **Disable Root Login** → `PermitRootLogin no`.
- **Disable Password Login** → `PasswordAuthentication no`.
- **SCP** → Secure file transfer.
- **Verbose Debugging** → `ssh -v`.
- **Check Listening Port** → `ss -tln | grep 22`.