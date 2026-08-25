# Linux Password Policies

> **Objective:** Learn how Linux enforces password security, configure password complexity, manage password expiration, lock/unlock user accounts, and prepare for RHCSA/RHCE and Linux Administrator interviews.

---

# Table of Contents

1. Introduction
2. Password Policies
3. Password Complexity
4. Password Files
5. Password Locking
6. Account Locking
7. Password Expiration
8. Security Best Practices
9. Useful Commands
10. Hands-on Labs
11. Troubleshooting
12. Interview Questions
13. Quick Revision

---

# 1. Introduction

A **Password Policy** is a set of security rules that determines how users create and manage passwords.

Good password policies help protect Linux systems against:

- Brute-force attacks
- Dictionary attacks
- Unauthorized access
- Weak passwords

---

# Why Password Policies Matter

Without password policies:

- Users choose weak passwords.
- Passwords may never expire.
- Attackers can guess passwords easily.

A strong password policy improves overall system security.

---

# 2. Password Policies

A typical Linux password policy includes:

- Minimum password length
- Password complexity
- Password expiration
- Password history
- Failed login lockout
- Minimum password age
- Maximum password age
- Warning before password expiration

Example Policy:

| Policy | Value |
|---------|-------|
| Minimum Length | 8 Characters |
| Maximum Age | 90 Days |
| Minimum Age | 7 Days |
| Warning Period | 7 Days |
| Password History | Last 5 Passwords |
| Lock After Failed Attempts | 5 Attempts |

---

# 3. Password Complexity

Linux uses **PAM (Pluggable Authentication Modules)** to enforce password complexity.

On RHEL/CentOS/Rocky Linux, complexity is managed by:

```
pam_pwquality.so
```

Configuration file:

```
/etc/security/pwquality.conf
```

---

## View Configuration

```bash
cat /etc/security/pwquality.conf
```

---

## Common Password Rules

Example:

```text
minlen = 8
minclass = 4
dcredit = -1
ucredit = -1
lcredit = -1
ocredit = -1
```

Explanation:

| Option | Meaning |
|----------|----------|
| minlen | Minimum password length |
| minclass | Minimum character classes |
| dcredit | At least one digit |
| ucredit | At least one uppercase letter |
| lcredit | At least one lowercase letter |
| ocredit | At least one special character |

Example Strong Password:

```text
DevOps@2025
```

Example Weak Password:

```text
12345678
```

---

# 4. Password Files

Linux stores user passwords securely.

---

## /etc/passwd

Contains:

- Username
- UID
- GID
- Home Directory
- Login Shell

Example:

```bash
cat /etc/passwd
```

Output:

```text
john:x:1001:1001::/home/john:/bin/bash
```

The `x` indicates that the password is stored in `/etc/shadow`.

---

## /etc/shadow

Contains:

- Encrypted password
- Password aging
- Expiration details

View:

```bash
sudo cat /etc/shadow
```

Example:

```text
john:$6$abcd123...:19800:7:90:7:::
```

Fields:

| Field | Meaning |
|---------|---------|
| Username | john |
| Encrypted Password | Hash |
| Last Password Change | Days since Jan 1, 1970 |
| Minimum Age | Days |
| Maximum Age | Days |
| Warning Days | Before expiration |

> Never edit `/etc/shadow` manually.

---

# 5. Password Locking

Password locking prevents a user from logging in using a password.

Lock user:

```bash
sudo passwd -l john
```

Verify:

```bash
sudo grep john /etc/shadow
```

Output:

```text
john:!$6$...
```

The `!` means the password is locked.

---

Unlock user:

```bash
sudo passwd -u john
```

---

## Difference Between Locking Password and Deleting User

| Password Lock | User Deletion |
|---------------|---------------|
| User exists | User removed |
| Login disabled | Account removed |
| Files remain | Can remove files (`userdel -r`) |

---

# 6. Account Locking

Account locking is different from password locking.

A user account may be locked after multiple failed login attempts.

Linux commonly uses:

```
pam_faillock.so
```

Configuration:

```text
/etc/security/faillock.conf
```

---

## Check Failed Login Attempts

```bash
faillock
```

Example Output:

```text
Username : john
Failed attempts : 5
```

---

## Reset Failed Attempts

```bash
sudo faillock --user john --reset
```

---

# 7. Password Expiration

Linux can force users to change passwords periodically.

---

## View Password Aging

```bash
chage -l john
```

Example Output:

```text
Last password change
Password expires
Password inactive
Account expires
```

---

## Set Maximum Password Age

90 Days

```bash
sudo chage -M 90 john
```

---

## Set Minimum Password Age

7 Days

```bash
sudo chage -m 7 john
```

---

## Warning Before Expiration

7 Days

```bash
sudo chage -W 7 john
```

---

## Force Password Change

```bash
sudo chage -d 0 john
```

The user must change the password at the next login.

---

## Disable Password Expiration

```bash
sudo chage -M -1 john
```

---

# 8. Security Best Practices

- Use passwords with at least 12 characters.
- Require uppercase, lowercase, numbers, and symbols.
- Disable direct root login over SSH.
- Enable password aging.
- Lock inactive accounts.
- Use SSH key authentication instead of passwords where possible.
- Avoid password reuse.
- Review failed login attempts regularly.
- Apply the principle of least privilege.
- Enable MFA where supported.

---

# 9. Useful Commands

Display password aging:

```bash
chage -l username
```

Lock password:

```bash
passwd -l username
```

Unlock password:

```bash
passwd -u username
```

Reset password:

```bash
passwd username
```

Check failed logins:

```bash
faillock
```

Reset failed attempts:

```bash
faillock --user username --reset
```

View shadow file:

```bash
sudo cat /etc/shadow
```

---

# 10. Hands-on Labs

## Lab 1 – Create User

```bash
sudo useradd john
sudo passwd john
```

---

## Lab 2 – Lock Password

```bash
sudo passwd -l john
```

Verify:

```bash
sudo grep john /etc/shadow
```

Unlock:

```bash
sudo passwd -u john
```

---

## Lab 3 – View Password Aging

```bash
chage -l john
```

---

## Lab 4 – Set Password Expiration

```bash
sudo chage -M 90 john
sudo chage -m 7 john
sudo chage -W 7 john
```

Verify:

```bash
chage -l john
```

---

## Lab 5 – Force Password Change

```bash
sudo chage -d 0 john
```

Login as the user and verify that a password change is required.

---

## Lab 6 – Check Failed Login Attempts

```bash
faillock
```

Reset:

```bash
sudo faillock --user john --reset
```

---

# 11. Troubleshooting

## User Cannot Login

Check if the password is locked:

```bash
sudo grep username /etc/shadow
```

---

## Password Expired

View:

```bash
chage -l username
```

Force a new password:

```bash
passwd username
```

---

## Account Locked

Check:

```bash
faillock
```

Reset:

```bash
sudo faillock --user username --reset
```

---

## Weak Password Rejected

Review password complexity settings:

```bash
cat /etc/security/pwquality.conf
```

---

# 12. Interview Questions

### What is a password policy?

A password policy is a set of security rules that defines how passwords should be created, managed, and expired.

---

### Which file stores encrypted passwords?

```text
/etc/shadow
```

---

### Which file stores password complexity settings?

```text
/etc/security/pwquality.conf
```

---

### Which PAM module enforces password complexity?

```text
pam_pwquality.so
```

---

### How do you lock a user's password?

```bash
passwd -l username
```

---

### How do you unlock a user's password?

```bash
passwd -u username
```

---

### Which command displays password aging information?

```bash
chage -l username
```

---

### How do you force a user to change their password at the next login?

```bash
chage -d 0 username
```

---

### Which command sets the maximum password age?

```bash
chage -M 90 username
```

---

### What is the difference between password locking and account locking?

| Password Locking | Account Locking |
|------------------|-----------------|
| Disables password authentication | Prevents login after failed attempts |
| Uses `passwd -l` | Uses `pam_faillock` / `faillock` |
| User account still exists | User account still exists |

---

### Which command displays failed login attempts?

```bash
faillock
```

---

# 13. Quick Revision

- **Password Hashes** → `/etc/shadow`
- **User Accounts** → `/etc/passwd`
- **Password Complexity** → `/etc/security/pwquality.conf`
- **PAM Module** → `pam_pwquality.so`
- **Lock Password** → `passwd -l`
- **Unlock Password** → `passwd -u`
- **Password Aging** → `chage`
- **View Aging** → `chage -l`
- **Force Password Change** → `chage -d 0`
- **Maximum Age** → `chage -M`
- **Minimum Age** → `chage -m`
- **Warning Days** → `chage -W`
- **Failed Login Attempts** → `faillock`
- **Reset Failed Attempts** → `faillock --user <username> --reset`