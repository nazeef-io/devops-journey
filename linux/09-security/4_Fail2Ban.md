# Fail2Ban

> **Objective:** Learn how to secure Linux servers from brute-force attacks using **Fail2Ban**. This guide covers installation, configuration, jails, SSH protection, ban policies, and troubleshooting. Fail2Ban is widely used in production environments to automatically block malicious IP addresses.

---

# Table of Contents

1. What is Fail2Ban?
2. How Fail2Ban Works
3. Installation
4. Configuration Files
5. Jails
6. Ban Time
7. Find Time
8. Max Retry
9. Protecting SSH
10. Viewing Banned IPs
11. Unbanning an IP
12. Enterprise Use Cases
13. Hands-on Labs
14. Troubleshooting
15. Interview Questions
16. Quick Revision

---

# 1. What is Fail2Ban?

**Fail2Ban** is an intrusion prevention tool that protects Linux servers against brute-force attacks by monitoring log files and automatically blocking suspicious IP addresses.

Instead of permanently blocking traffic, Fail2Ban bans an IP address for a configurable period after too many failed login attempts.

---

## Services Commonly Protected

- SSH
- Apache
- Nginx
- FTP
- Postfix
- Dovecot
- MySQL
- Custom Applications

---

## Why Use Fail2Ban?

Without Fail2Ban:

```text
Attacker
   │
Thousands of Login Attempts
   │
   ▼
SSH Server
```

With Fail2Ban:

```text
Attacker
      │
Failed Login Attempts
      │
      ▼
Fail2Ban
      │
Detects Attack
      │
      ▼
Firewall
      │
Blocks IP
```

---

# 2. How Fail2Ban Works

Fail2Ban continuously monitors log files.

Workflow:

```text
User Login Attempt
        │
        ▼
SSH Log File
        │
        ▼
Fail2Ban Reads Logs
        │
Too Many Failed Attempts?
        │
      Yes
        │
        ▼
Firewall Blocks IP
```

Supported firewalls include:

- Firewalld
- nftables
- iptables

---

# 3. Installation

## RHEL / Rocky / AlmaLinux / CentOS

Enable EPEL repository:

```bash
sudo dnf install epel-release -y
```

Install Fail2Ban:

```bash
sudo dnf install fail2ban fail2ban-firewalld -y
```

---

## Ubuntu

```bash
sudo apt update
sudo apt install fail2ban -y
```

---

## Start the Service

```bash
sudo systemctl start fail2ban
```

Enable on boot:

```bash
sudo systemctl enable fail2ban
```

Check status:

```bash
systemctl status fail2ban
```

---

# 4. Configuration Files

Main configuration:

```text
/etc/fail2ban/jail.conf
```

**Never edit `jail.conf` directly.**

Create a custom configuration:

```text
/etc/fail2ban/jail.local
```

Example:

```ini
[DEFAULT]
bantime = 10m
findtime = 10m
maxretry = 5

[sshd]
enabled = true
```

---

# 5. Jails

A **Jail** is a configuration section that tells Fail2Ban:

- Which service to monitor
- Which log file to read
- Which firewall action to take
- When to ban an IP

Example SSH jail:

```ini
[sshd]
enabled = true
port = ssh
logpath = /var/log/secure
backend = systemd
```

Common jails:

| Jail | Protects |
|------|----------|
| sshd | SSH |
| apache-auth | Apache Authentication |
| nginx-http-auth | Nginx Authentication |
| postfix | Mail Server |
| dovecot | IMAP/POP3 |

---

# 6. Ban Time

`bantime` defines how long an IP remains blocked.

Example:

```ini
bantime = 10m
```

Examples:

```ini
bantime = 1h
bantime = 24h
bantime = 7d
bantime = permanent
```

---

# 7. Find Time

`findtime` specifies the time window during which failed attempts are counted.

Example:

```ini
findtime = 10m
```

Meaning:

If five failed logins occur within 10 minutes, the IP will be banned (assuming `maxretry = 5`).

---

# 8. Max Retry

`maxretry` is the maximum number of failed login attempts allowed.

Example:

```ini
maxretry = 5
```

Example sequence:

```text
Login 1 ❌
Login 2 ❌
Login 3 ❌
Login 4 ❌
Login 5 ❌

↓

IP Address Banned
```

---

# 9. Protecting SSH

Enable SSH protection in `jail.local`:

```ini
[sshd]
enabled = true
port = ssh
backend = systemd
```

Restart Fail2Ban:

```bash
sudo systemctl restart fail2ban
```

Check active jails:

```bash
sudo fail2ban-client status
```

View SSH jail:

```bash
sudo fail2ban-client status sshd
```

Example:

```text
Status for the jail: sshd
Currently failed: 0
Currently banned: 2
```

---

# 10. Viewing Banned IPs

View all jails:

```bash
sudo fail2ban-client status
```

View SSH jail:

```bash
sudo fail2ban-client status sshd
```

Example:

```text
Banned IP list:

192.168.1.50
203.0.113.25
```

---

# 11. Unbanning an IP

Remove a banned IP:

```bash
sudo fail2ban-client set sshd unbanip 192.168.1.50
```

Verify:

```bash
sudo fail2ban-client status sshd
```

---

# 12. Enterprise Use Cases

## Secure SSH Servers

```ini
[sshd]
enabled = true
```

---

## Protect Internet-Facing Servers

Automatically block brute-force attacks on:

- SSH
- Apache
- Nginx

---

## Secure Cloud VMs

Used on:

- AWS EC2
- Azure VM
- Google Compute Engine
- DigitalOcean Droplets

---

## Combine with Firewalld

Fail2Ban automatically adds firewall rules to block attackers.

---

## Internal Bastion Hosts

Protect SSH jump servers from password attacks.

---

# 13. Hands-on Labs

## Lab 1

Install Fail2Ban.

```bash
sudo dnf install fail2ban fail2ban-firewalld -y
```

---

## Lab 2

Start the service.

```bash
sudo systemctl start fail2ban
```

---

## Lab 3

Enable on boot.

```bash
sudo systemctl enable fail2ban
```

---

## Lab 4

Create a custom configuration.

```bash
sudo cp /etc/fail2ban/jail.conf /etc/fail2ban/jail.local
```

Edit:

```bash
sudo vi /etc/fail2ban/jail.local
```

Enable SSH:

```ini
[sshd]
enabled = true
```

---

## Lab 5

Restart Fail2Ban.

```bash
sudo systemctl restart fail2ban
```

---

## Lab 6

Check Fail2Ban status.

```bash
systemctl status fail2ban
```

---

## Lab 7

View active jails.

```bash
fail2ban-client status
```

---

## Lab 8

View banned IPs.

```bash
fail2ban-client status sshd
```

---

## Lab 9

Unban an IP.

```bash
sudo fail2ban-client set sshd unbanip 192.168.1.50
```

---

# 14. Troubleshooting

## Service Won't Start

Check:

```bash
systemctl status fail2ban
```

View logs:

```bash
journalctl -u fail2ban
```

---

## SSH Jail Not Active

Verify:

```bash
fail2ban-client status
```

Ensure:

```ini
[sshd]
enabled = true
```

---

## Wrong Log File

RHEL-based systems:

```text
/var/log/secure
```

Ubuntu:

```text
/var/log/auth.log
```

Verify the correct `logpath` in the jail configuration.

---

## IP Not Being Banned

Check:

- `bantime`
- `findtime`
- `maxretry`
- Firewall service is running
- Correct log file is configured

---

## Configuration Errors

Test the configuration:

```bash
sudo fail2ban-client -d
```

---

# 15. Interview Questions

### What is Fail2Ban?

Fail2Ban is a security tool that monitors log files and automatically blocks IP addresses after repeated failed login attempts.

---

### How does Fail2Ban work?

It scans log files, detects suspicious activity, and updates the firewall to temporarily ban offending IP addresses.

---

### Which service is most commonly protected?

```text
SSH (sshd)
```

---

### What is a Jail?

A jail is a service-specific configuration that defines:

- Log file
- Detection rules
- Firewall action
- Ban policy

---

### What is `bantime`?

The duration an IP remains blocked.

---

### What is `findtime`?

The time period during which failed login attempts are counted.

---

### What is `maxretry`?

The maximum number of failed login attempts allowed before banning an IP.

---

### Where is the custom configuration stored?

```text
/etc/fail2ban/jail.local
```

---

### View active jails.

```bash
fail2ban-client status
```

---

### View banned SSH IPs.

```bash
fail2ban-client status sshd
```

---

### Unban an IP.

```bash
fail2ban-client set sshd unbanip IP_ADDRESS
```

---

# 16. Quick Revision

| Task | Command |
|------|---------|
| Install | `dnf install fail2ban fail2ban-firewalld` |
| Start | `systemctl start fail2ban` |
| Enable | `systemctl enable fail2ban` |
| Status | `systemctl status fail2ban` |
| Restart | `systemctl restart fail2ban` |
| Active jails | `fail2ban-client status` |
| SSH jail | `fail2ban-client status sshd` |
| Unban IP | `fail2ban-client set sshd unbanip IP` |
| View logs | `journalctl -u fail2ban` |
| Test configuration | `fail2ban-client -d` |

---

# Summary

- **Fail2Ban** protects Linux servers by monitoring authentication logs and automatically banning IP addresses that exceed a configurable number of failed login attempts.
- Its behavior is controlled through **jails**, with key settings including **bantime**, **findtime**, and **maxretry**.
- It integrates with **Firewalld**, **iptables**, and **nftables** to enforce bans and is commonly used to secure **SSH**, web servers, and other internet-facing services.
- The recommended practice is to customize settings in **`/etc/fail2ban/jail.local`** rather than editing the default `jail.conf`.
- Fail2Ban is a standard security tool in enterprise Linux environments and a frequent topic in RHCSA/RHCE, Linux Administration, and DevOps interviews.