
# PAM (Pluggable Authentication Modules)

> **Objective:** Learn how PAM works in Linux, understand its architecture, authentication flow, common PAM modules, configuration files, and prepare for RHCSA/RHCE and Linux Administrator interviews.

---

# Table of Contents

1. What is PAM?
2. Why PAM?
3. PAM Architecture
4. PAM Flow
5. PAM Configuration Files
6. PAM Modules
7. Common PAM Modules
8. Authentication Flow
9. Useful Commands
10. Hands-on Labs
11. Troubleshooting
12. Interview Questions
13. Quick Revision

---

# 1. What is PAM?

**PAM** stands for:

> **Pluggable Authentication Modules**

PAM is a framework that allows Linux applications to authenticate users using a common authentication mechanism.

Instead of each application implementing its own authentication system, applications use PAM.

Examples of applications using PAM:

- login
- ssh
- sudo
- su
- gdm
- passwd

---

# Why PAM?

Without PAM:

```text
SSH

↓

Own Authentication Code

Login

↓

Own Authentication Code

sudo

↓

Own Authentication Code
```

Every application would have to manage authentication separately.

---

With PAM:

```text
SSH

↓

PAM

↓

Authentication Modules

↓

User Database

-------------------------

Login

↓

PAM

↓

Authentication Modules

↓

User Database
```

All applications use the same authentication framework.

---

# Advantages

- Centralized authentication
- Easier administration
- Flexible
- Secure
- Modular
- Supports password policies
- Supports account lockout

---

# 2. PAM Architecture

```text
Application

↓

PAM Library

↓

PAM Configuration

↓

PAM Modules

↓

Authentication Result
```

Example:

```text
SSH Login

↓

PAM

↓

pam_unix.so

↓

Password Verification

↓

Access Granted
```

---

# PAM Components

| Component | Purpose |
|------------|----------|
| Application | ssh, login, sudo |
| PAM Library | Reads PAM configuration |
| PAM Modules | Perform authentication |
| Configuration Files | Control module behavior |

---

# 3. PAM Flow

Example:

```text
User

↓

SSH Login

↓

PAM

↓

Read /etc/pam.d/sshd

↓

Execute Modules

↓

Authentication Successful

↓

User Login
```

---

# 4. PAM Configuration Files

Main directory:

```text
/etc/pam.d/
```

---

List files:

```bash
ls /etc/pam.d/
```

Example:

```text
login

sshd

sudo

passwd

system-auth

password-auth
```

Each application has its own PAM configuration file.

---

Example:

SSH

```text
/etc/pam.d/sshd
```

---

sudo

```text
/etc/pam.d/sudo
```

---

login

```text
/etc/pam.d/login
```

---

# PAM Configuration Syntax

Example:

```text
auth required pam_unix.so
```

Fields:

| Field | Meaning |
|---------|----------|
| auth | Module type |
| required | Control flag |
| pam_unix.so | Module |

---

# PAM Module Types

| Type | Purpose |
|--------|----------|
| auth | Verify identity |
| account | Check account validity |
| password | Password management |
| session | Session setup |

---

# Control Flags

| Flag | Meaning |
|-------|----------|
| required | Must succeed |
| requisite | Stop immediately on failure |
| sufficient | Success ends authentication |
| optional | Optional module |

---

# 5. PAM Modules

PAM modules are shared libraries.

Location:

```text
/usr/lib64/security/
```

(or `/usr/lib/security/` depending on the distribution)

List modules:

```bash
ls /usr/lib64/security/
```

---

# 6. Common PAM Modules

---

## pam_unix.so

The standard Linux authentication module.

Responsibilities:

- Password verification
- Password change
- Account validation

Example:

```text
auth required pam_unix.so
```

---

## pam_pwquality.so

Checks password strength.

Used for:

- Minimum length
- Complexity
- Special characters
- Numbers
- Uppercase
- Lowercase

Configuration:

```text
/etc/security/pwquality.conf
```

Example:

```text
password required pam_pwquality.so
```

---

## pam_faillock.so

Locks user accounts after multiple failed login attempts.

Protects against brute-force attacks.

Configuration:

```text
/etc/security/faillock.conf
```

Example:

```text
auth required pam_faillock.so
```

View failed attempts:

```bash
faillock
```

Reset:

```bash
sudo faillock --user john --reset
```

---

## pam_limits.so

Controls resource limits.

Examples:

- Maximum processes
- Maximum open files
- Maximum memory

Configuration:

```text
/etc/security/limits.conf
```

Example:

```text
session required pam_limits.so
```

---

# Other Common PAM Modules

| Module | Purpose |
|----------|----------|
| pam_unix.so | Standard authentication |
| pam_pwquality.so | Password complexity |
| pam_faillock.so | Account lockout |
| pam_limits.so | Resource limits |
| pam_env.so | Environment variables |
| pam_nologin.so | Disable logins during maintenance |

---

# 7. Authentication Flow

Example:

User enters password

↓

```text
SSH

↓

PAM

↓

pam_unix.so

↓

Correct Password?

↓

YES

↓

pam_faillock.so

↓

Account Locked?

↓

NO

↓

pam_limits.so

↓

Session Created

↓

Login Successful
```

---

# Useful Commands

View PAM directory

```bash
ls /etc/pam.d/
```

View SSH PAM configuration

```bash
cat /etc/pam.d/sshd
```

View login configuration

```bash
cat /etc/pam.d/login
```

View password quality

```bash
cat /etc/security/pwquality.conf
```

View account lockouts

```bash
faillock
```

Reset failed attempts

```bash
sudo faillock --user username --reset
```

---

# Hands-on Labs

## Lab 1

View PAM configuration.

```bash
ls /etc/pam.d/
```

---

## Lab 2

Open SSH PAM configuration.

```bash
cat /etc/pam.d/sshd
```

Identify:

- auth
- account
- password
- session

---

## Lab 3

View password quality configuration.

```bash
cat /etc/security/pwquality.conf
```

Find:

- minlen
- minclass

---

## Lab 4

Check failed login attempts.

```bash
faillock
```

Reset:

```bash
sudo faillock --user john --reset
```

---

## Lab 5

View limits configuration.

```bash
cat /etc/security/limits.conf
```

---

## Lab 6

View PAM configuration for sudo.

```bash
cat /etc/pam.d/sudo
```

---

# Troubleshooting

## User Cannot Login

Check:

```bash
cat /etc/pam.d/login
```

---

## Password Too Weak

Review:

```bash
cat /etc/security/pwquality.conf
```

---

## Account Locked

View:

```bash
faillock
```

Reset:

```bash
sudo faillock --user username --reset
```

---

## SSH Authentication Failed

Check:

```bash
cat /etc/pam.d/sshd
```

---

## Resource Limits Not Working

Review:

```bash
cat /etc/security/limits.conf
```

Ensure `pam_limits.so` is enabled in the appropriate PAM configuration.

---

# Interview Questions

### What is PAM?

PAM (Pluggable Authentication Modules) is a framework that provides centralized authentication for Linux applications.

---

### Why do we use PAM?

- Centralized authentication
- Modular design
- Better security
- Easy administration
- Supports password policies and account lockout

---

### Where are PAM configuration files stored?

```text
/etc/pam.d/
```

---

### Which module performs standard password authentication?

```text
pam_unix.so
```

---

### Which module enforces password complexity?

```text
pam_pwquality.so
```

---

### Which module locks accounts after failed login attempts?

```text
pam_faillock.so
```

---

### Which module controls resource limits?

```text
pam_limits.so
```

---

### What are the four PAM module types?

- auth
- account
- password
- session

---

### What is the difference between `required` and `requisite`?

- **required** → The module must succeed, but PAM continues processing other modules before reporting failure.
- **requisite** → The module must succeed; if it fails, PAM stops immediately and returns a failure.

---

### Which file configures password quality?

```text
/etc/security/pwquality.conf
```

---

### Which file configures resource limits?

```text
/etc/security/limits.conf
```

---

# Quick Revision

- **PAM** → Pluggable Authentication Modules
- **Configuration Directory** → `/etc/pam.d/`
- **Authentication Module** → `pam_unix.so`
- **Password Policy Module** → `pam_pwquality.so`
- **Account Lockout Module** → `pam_faillock.so`
- **Resource Limits Module** → `pam_limits.so`
- **Password Quality Config** → `/etc/security/pwquality.conf`
- **Failed Login Config** → `/etc/security/faillock.conf`
- **Resource Limits Config** → `/etc/security/limits.conf`
- **Module Types** → `auth`, `account`, `password`, `session`
- **Common Control Flags** → `required`, `requisite`, `sufficient`, `optional`
- **View Lockouts** → `faillock`
- **Reset Lockout** → `faillock --user <username> --reset`