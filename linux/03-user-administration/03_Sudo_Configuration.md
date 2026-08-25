

# Sudo Configuration

> **Objective:** Learn how `sudo` works, configure privileged access securely, understand the `sudoers` file, use the `wheel` group, configure passwordless and command-specific sudo, monitor sudo logs, and prepare for RHCSA/RHCE and Linux Administrator interviews.

---

# Table of Contents

1. What is sudo?
2. Why Use sudo?
3. How sudo Works
4. The sudoers File
5. visudo
6. Wheel Group
7. Passwordless sudo
8. Command-Specific sudo
9. Sudo Logs
10. Useful Commands
11. Hands-on Labs
12. Troubleshooting
13. Interview Questions
14. Quick Revision

---

# 1. What is sudo?

**sudo** stands for:

> **SuperUser DO**

It allows a permitted user to execute commands with the privileges of another user (typically the **root** user).

Instead of logging in as root, users temporarily gain elevated privileges only when needed.

Example:

```bash
sudo dnf update
```

---

# Why use sudo instead of root?

Instead of:

```text
Login as root
```

Linux recommends:

```text
Login as normal user

↓

Run sudo when needed
```

This is much safer.

---

# How sudo Works

```text
Normal User

↓

sudo command

↓

sudo checks /etc/sudoers

↓

Permission Granted?

↓

YES

↓

Run as Root
```

---

# Check Current User

```bash
whoami
```

---

# Run Command as Root

```bash
sudo whoami
```

Output

```text
root
```

---

# 2. Why Use sudo?

Advantages:

- Better security
- Least privilege principle
- Audit logging
- No direct root login
- Easier administration
- Prevents accidental system damage

---

## Example

Without sudo:

```text
Everyone logs in as root
```

Problems:

- No accountability
- Dangerous
- Easy to damage the system

With sudo:

```text
john

↓

sudo reboot
```

Logs show exactly who executed the command.

---

# 3. The sudoers File

The main configuration file is:

```text
/etc/sudoers
```

It defines:

- Who can use sudo
- Which commands can be executed
- Whether a password is required
- Which hosts the rules apply to

---

## View the File

```bash
sudo cat /etc/sudoers
```

Do **not** edit it directly with editors like `vi` or `nano`.

---

# sudoers Entry Format

```text
user host=(run_as) command
```

Example:

```text
john ALL=(ALL) ALL
```

Meaning:

| Field | Meaning |
|--------|----------|
| john | Username |
| ALL | Any host |
| (ALL) | Run as any user |
| ALL | Any command |

---

# Common Examples

Allow full sudo access:

```text
john ALL=(ALL) ALL
```

Allow running only as root:

```text
john ALL=(root) ALL
```

---

# Include Directory

Many systems also use:

```text
/etc/sudoers.d/
```

This allows administrators to create separate configuration files instead of editing `/etc/sudoers`.

Example:

```bash
sudo ls /etc/sudoers.d/
```

---

# 4. visudo

Always edit sudo configuration using:

```bash
sudo visudo
```

---

## Why visudo?

It:

- Checks syntax before saving
- Prevents multiple administrators from editing simultaneously
- Prevents invalid configurations that could lock you out

---

Example:

```bash
sudo visudo
```

---

# 5. Wheel Group

On RHEL, CentOS, Rocky Linux, and AlmaLinux, administrative users are commonly members of the:

```text
wheel
```

group.

---

## Check Membership

```bash
groups john
```

Example:

```text
john wheel developers
```

---

## Add User to Wheel

```bash
sudo usermod -aG wheel john
```

---

## Verify

```bash
id john
```

Output:

```text
groups=1001(john),10(wheel)
```

---

# Wheel Rule

Inside `/etc/sudoers`:

```text
%wheel ALL=(ALL) ALL
```

Meaning:

Every member of the **wheel** group can use sudo.

---

# 6. Passwordless sudo

Normally:

```bash
sudo dnf update
```

asks for a password.

---

Passwordless sudo allows execution without entering a password.

Configuration:

```text
john ALL=(ALL) NOPASSWD: ALL
```

Now:

```bash
sudo reboot
```

runs immediately.

---

## Group Passwordless sudo

```text
%wheel ALL=(ALL) NOPASSWD: ALL
```

---

## Security Warning

Passwordless sudo should only be granted to trusted administrators or automation accounts.

---

# 7. Command-Specific sudo

Sometimes users should run only specific commands.

Example:

Allow only restarting Apache:

```text
john ALL=(ALL) /usr/bin/systemctl restart httpd
```

Now:

Allowed:

```bash
sudo systemctl restart httpd
```

Not allowed:

```bash
sudo systemctl stop firewalld
```

---

## Multiple Commands

```text
john ALL=(ALL) \
/usr/bin/systemctl restart httpd,\
/usr/bin/systemctl status httpd
```

---

## Useful for

- Junior administrators
- Developers
- DevOps engineers
- Support teams

---

# 8. Sudo Logs

Every sudo command is logged.

---

## View Logs

On RHEL:

```bash
sudo journalctl -u sudo
```

or search the system journal:

```bash
sudo journalctl | grep sudo
```

On some distributions, sudo activity may also appear in:

```text
/var/log/secure
```

or

```text
/var/log/auth.log
```

depending on the operating system and logging configuration.

---

## Example Log

```text
john : TTY=pts/0 ;
PWD=/home/john ;
COMMAND=/usr/bin/dnf update
```

---

## Why Logs Matter

Logs help:

- Track administrative actions
- Audit changes
- Investigate security incidents
- Meet compliance requirements

---

# Useful Commands

Check sudo privileges

```bash
sudo -l
```

Edit sudoers

```bash
sudo visudo
```

Current user

```bash
whoami
```

Run command as root

```bash
sudo command
```

Check wheel membership

```bash
groups username
```

---

# Hands-on Labs

## Lab 1

Check current user.

```bash
whoami
```

Run:

```bash
sudo whoami
```

Expected:

```text
root
```

---

## Lab 2

Display your sudo privileges.

```bash
sudo -l
```

---

## Lab 3

Add a user to the wheel group.

```bash
sudo usermod -aG wheel devops
```

Verify:

```bash
groups devops
```

---

## Lab 4

Open sudoers safely.

```bash
sudo visudo
```

Observe the configuration.

Do not make unnecessary changes.

---

## Lab 5

Create a file inside `/etc/sudoers.d/`.

Example:

```bash
sudo visudo -f /etc/sudoers.d/devops
```

Add:

```text
devops ALL=(ALL) ALL
```

Save and verify.

---

## Lab 6

Configure passwordless sudo.

```text
devops ALL=(ALL) NOPASSWD: ALL
```

Test:

```bash
sudo reboot
```

(Do this only in a lab environment.)

---

## Lab 7

Allow only restarting Apache.

```text
devops ALL=(ALL) /usr/bin/systemctl restart httpd
```

Test:

```bash
sudo systemctl restart httpd
```

Try another command and verify it is denied.

---

# Troubleshooting

## User Cannot Use sudo

Check:

```bash
groups username
```

Ensure the user belongs to the **wheel** group or has an appropriate sudoers entry.

---

## "User is not in the sudoers file"

Verify:

```bash
sudo visudo
```

or check `/etc/sudoers.d/`.

---

## Syntax Error

Always edit using:

```bash
visudo
```

It validates the configuration before saving.

---

## Command Denied

Check:

```bash
sudo -l
```

Ensure the command is explicitly allowed.

---

# Interview Questions

### What is sudo?

`sudo` allows authorized users to execute commands with elevated privileges, usually as the root user.

---

### What does sudo stand for?

**SuperUser DO**

---

### Which file controls sudo permissions?

```text
/etc/sudoers
```

---

### Why should you use `visudo` instead of editing `/etc/sudoers` directly?

Because `visudo` performs syntax validation and prevents configuration errors that could block administrative access.

---

### Which group usually has administrative privileges on RHEL?

```text
wheel
```

---

### How do you add a user to the wheel group?

```bash
sudo usermod -aG wheel username
```

---

### How do you allow passwordless sudo?

```text
username ALL=(ALL) NOPASSWD: ALL
```

---

### How do you allow a user to run only one command?

Example:

```text
username ALL=(ALL) /usr/bin/systemctl restart httpd
```

---

### How do you view the commands a user can run with sudo?

```bash
sudo -l
```

---

### Where are sudo logs stored?

- System journal (`journalctl`)
- `/var/log/secure` (RHEL-based systems)
- `/var/log/auth.log` (Debian/Ubuntu systems)

---

# Quick Revision

- **sudo** → Run commands with elevated privileges
- **Meaning** → SuperUser DO
- **Configuration File** → `/etc/sudoers`
- **Additional Configurations** → `/etc/sudoers.d/`
- **Safe Editor** → `visudo`
- **Admin Group (RHEL)** → `wheel`
- **Add to Wheel** → `usermod -aG wheel`
- **List Privileges** → `sudo -l`
- **Passwordless sudo** → `NOPASSWD`
- **Command Restriction** → Specify command path in `sudoers`
- **Logs** → `journalctl`, `/var/log/secure`, `/var/log/auth.log`