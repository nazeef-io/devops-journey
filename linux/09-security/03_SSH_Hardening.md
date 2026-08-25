# SSH Hardening

> **Objective:** Learn how to secure SSH servers using industry best practices. This guide covers `sshd_config`, key-based authentication, disabling insecure settings, limiting user access, idle timeouts, login banners, and testing configurations—essential skills for Linux Administrators, DevOps Engineers, and RHCSA/RHCE preparation.

---

# Table of Contents

1. What is SSH Hardening?
2. SSH Security Best Practices
3. SSH Configuration File (`sshd_config`)
4. Disable Root Login
5. Disable Password Authentication
6. Key-based Authentication
7. Change Default SSH Port
8. AllowUsers / DenyUsers
9. Idle Timeout
10. Login Banner
11. Fail Login Limits
12. Restart SSH Service
13. Testing Configuration
14. Enterprise Use Cases
15. Hands-on Labs
16. Troubleshooting
17. Interview Questions
18. Quick Revision

---

# 1. What is SSH Hardening?

**SSH Hardening** is the process of securing an SSH server against unauthorized access, brute-force attacks, and common security threats.

The default SSH configuration is functional but may not be secure enough for production environments.

Hardening involves:

- Disabling unnecessary features
- Restricting access
- Using SSH keys
- Reducing attack surface
- Monitoring login attempts

---

## Why Harden SSH?

Without hardening:

- Root login may be enabled
- Password attacks are possible
- Weak passwords can be guessed
- Unused accounts can log in
- Bots continuously scan port 22

With hardening:

- Only authorized users can connect
- Brute-force attacks become much harder
- SSH access is limited and monitored

---

# 2. SSH Security Best Practices

Recommended practices:

- Disable root login
- Use SSH keys instead of passwords
- Disable password authentication (when keys are configured)
- Allow only required users
- Change the default SSH port (optional)
- Configure idle session timeout
- Display a legal login banner
- Limit failed login attempts
- Keep OpenSSH updated
- Use Firewalld and Fail2Ban for additional protection

---

# 3. SSH Configuration File (`sshd_config`)

The SSH server configuration file is:

```bash
/etc/ssh/sshd_config
```

Edit it using:

```bash
sudo vi /etc/ssh/sshd_config
```

Common directives:

```text
Port 22
PermitRootLogin no
PasswordAuthentication no
PubkeyAuthentication yes
AllowUsers devops admin
LoginGraceTime 30
MaxAuthTries 3
ClientAliveInterval 300
ClientAliveCountMax 2
Banner /etc/issue.net
```

After any changes:

```bash
sudo systemctl restart sshd
```

---

# 4. Disable Root Login

Allowing direct root login increases security risks.

Disable it:

```text
PermitRootLogin no
```

Restart SSH:

```bash
sudo systemctl restart sshd
```

Verify:

```bash
ssh root@server-ip
```

Expected result:

```text
Permission denied
```

---

# 5. Disable Password Authentication

Using passwords allows brute-force attacks.

Disable password authentication after confirming SSH key authentication works.

```text
PasswordAuthentication no
```

Enable key authentication:

```text
PubkeyAuthentication yes
```

Restart:

```bash
sudo systemctl restart sshd
```

> **Warning:** Test SSH key login before disabling password authentication to avoid locking yourself out.

---

# 6. Key-based Authentication

SSH keys are much more secure than passwords.

---

## Generate SSH Key Pair

On the client:

```bash
ssh-keygen -t ed25519
```

or

```bash
ssh-keygen -t rsa -b 4096
```

---

## Copy Public Key

```bash
ssh-copy-id user@server-ip
```

Or manually:

```bash
cat ~/.ssh/id_ed25519.pub >> ~/.ssh/authorized_keys
```

---

## Test Login

```bash
ssh user@server-ip
```

You should log in without entering the server password.

---

# 7. Change Default SSH Port

Changing the SSH port does **not** replace proper security measures but can reduce automated scans.

Example:

```text
Port 2222
```

Open the new port in Firewalld:

```bash
sudo firewall-cmd --permanent --add-port=2222/tcp
sudo firewall-cmd --reload
```

Restart SSH:

```bash
sudo systemctl restart sshd
```

Connect:

```bash
ssh -p 2222 user@server-ip
```

---

# 8. AllowUsers / DenyUsers

Restrict who can log in.

---

## Allow Specific Users

```text
AllowUsers devops admin
```

Only listed users can connect.

---

## Deny Users

```text
DenyUsers guest test
```

Blocked users cannot log in.

---

## Allow Groups

```text
AllowGroups sshusers
```

---

## Deny Groups

```text
DenyGroups interns
```

---

# 9. Idle Timeout

Disconnect inactive SSH sessions.

Configuration:

```text
ClientAliveInterval 300
ClientAliveCountMax 2
```

Meaning:

- Check every **300 seconds**
- Disconnect after **2 missed responses**

Maximum idle time:

```text
600 seconds (10 minutes)
```

---

# 10. Login Banner

Display a legal warning before login.

Create banner:

```bash
sudo vi /etc/issue.net
```

Example:

```text
**************************************************
WARNING!

Authorized users only.

All activities are monitored and logged.

Unauthorized access is prohibited.
**************************************************
```

Enable:

```text
Banner /etc/issue.net
```

Restart:

```bash
sudo systemctl restart sshd
```

---

# 11. Fail Login Limits

Limit authentication attempts.

```text
MaxAuthTries 3
```

Login timeout:

```text
LoginGraceTime 30
```

Meaning:

- Maximum **3 failed attempts**
- Connection closed after **30 seconds** if authentication is not completed

For stronger protection against brute-force attacks, consider using **Fail2Ban** in addition to these settings.

---

# 12. Restart SSH Service

After modifying `sshd_config`, restart the SSH service.

RHEL/CentOS:

```bash
sudo systemctl restart sshd
```

Ubuntu:

```bash
sudo systemctl restart ssh
```

Check status:

```bash
systemctl status sshd
```

---

# 13. Testing Configuration

Before restarting SSH:

Validate the configuration:

```bash
sudo sshd -t
```

No output means the configuration syntax is valid.

---

## Test Connection

```bash
ssh user@server-ip
```

If using a custom port:

```bash
ssh -p 2222 user@server-ip
```

---

## Verify Listening Port

```bash
ss -tulnp | grep ssh
```

or

```bash
ss -tulnp | grep 2222
```

---

# 14. Enterprise Use Cases

### Disable Root Login

```text
PermitRootLogin no
```

---

### Deploy SSH Keys for DevOps Team

```bash
ssh-copy-id devops@server
```

---

### Restrict Access

```text
AllowUsers devops admin
```

---

### Configure Idle Timeout

```text
ClientAliveInterval 300
ClientAliveCountMax 2
```

---

### Secure Production Servers

```text
PasswordAuthentication no
PubkeyAuthentication yes
```

---

### Add Security Banner

```text
Banner /etc/issue.net
```

---

# 15. Hands-on Labs

## Lab 1

View SSH configuration.

```bash
sudo vi /etc/ssh/sshd_config
```

---

## Lab 2

Validate configuration.

```bash
sudo sshd -t
```

---

## Lab 3

Disable root login.

```text
PermitRootLogin no
```

Restart SSH.

---

## Lab 4

Generate SSH keys.

```bash
ssh-keygen -t ed25519
```

---

## Lab 5

Copy the public key.

```bash
ssh-copy-id user@server-ip
```

---

## Lab 6

Disable password authentication.

```text
PasswordAuthentication no
```

Restart SSH and verify key-based login works.

---

## Lab 7

Change SSH port.

```text
Port 2222
```

Open it in Firewalld and restart SSH.

---

## Lab 8

Allow only one user.

```text
AllowUsers devops
```

---

## Lab 9

Configure idle timeout.

```text
ClientAliveInterval 300
ClientAliveCountMax 2
```

---

# 16. Troubleshooting

## SSH Won't Start

Check syntax:

```bash
sudo sshd -t
```

---

## Connection Refused

Check:

```bash
systemctl status sshd
```

Verify the port:

```bash
ss -tulnp | grep ssh
```

---

## Cannot Connect After Changing Port

Ensure:

- Firewalld allows the new port
- SELinux permits the new port (use `semanage port` if required)
- The SSH client uses the correct port

Example:

```bash
ssh -p 2222 user@server-ip
```

---

## Locked Out After Disabling Passwords

Use console access or another active SSH session to re-enable authentication.

Always test key-based authentication before disabling passwords.

---

# 17. Interview Questions

### What is SSH Hardening?

The process of securing an SSH server by reducing attack surfaces and enforcing secure authentication and access controls.

---

### Where is the SSH server configuration file?

```bash
/etc/ssh/sshd_config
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

### How do you enable key authentication?

```text
PubkeyAuthentication yes
```

---

### Which command validates `sshd_config`?

```bash
sshd -t
```

---

### How do you restart SSH?

RHEL:

```bash
systemctl restart sshd
```

Ubuntu:

```bash
systemctl restart ssh
```

---

### What does `AllowUsers` do?

Restricts SSH access to the specified users only.

---

### Why use SSH keys instead of passwords?

SSH keys are much stronger than passwords and are resistant to brute-force password guessing.

---

### Why configure an idle timeout?

To automatically disconnect inactive sessions, reducing the risk of unattended authenticated connections.

---

# 18. Quick Revision

| Task | Configuration / Command |
|------|--------------------------|
| Config file | `/etc/ssh/sshd_config` |
| Test configuration | `sshd -t` |
| Restart SSH | `systemctl restart sshd` |
| Disable root login | `PermitRootLogin no` |
| Disable passwords | `PasswordAuthentication no` |
| Enable keys | `PubkeyAuthentication yes` |
| Change port | `Port 2222` |
| Allow users | `AllowUsers user1 user2` |
| Deny users | `DenyUsers user1` |
| Idle timeout | `ClientAliveInterval 300` |
| Max failed attempts | `MaxAuthTries 3` |
| Login banner | `Banner /etc/issue.net` |
| Generate key | `ssh-keygen -t ed25519` |
| Copy key | `ssh-copy-id user@server` |

---

# Summary

- **SSH Hardening** secures remote access by reducing attack surfaces and enforcing secure authentication.
- Best practices include disabling **root login**, using **SSH key-based authentication**, disabling **password authentication**, restricting users with **AllowUsers**, setting **idle timeouts**, displaying a **login banner**, and limiting failed login attempts.
- Always validate changes with `sshd -t` before restarting the SSH service.
- SSH hardening is a fundamental requirement for production Linux servers and a common topic in Linux administration, DevOps, cloud security, and RHCSA/RHCE interviews.