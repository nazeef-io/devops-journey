# Linux Password Aging

> **Objective:** Learn how Linux manages password expiration using `chage`, enforce password aging policies, force password changes, and prepare for RHCSA/RHCE and Linux Administrator interviews.

---

# Table of Contents

1. What is Password Aging?
2. Why Password Aging?
3. The `chage` Command
4. Maximum Password Age
5. Minimum Password Age
6. Warning Days
7. Force Password Change
8. Disable Password Expiry
9. Useful Commands
10. Hands-on Labs
11. Troubleshooting
12. Interview Questions
13. Quick Revision

---

# 1. What is Password Aging?

**Password Aging** is a Linux security feature that controls **how long a password remains valid** before a user must change it.

It helps organizations:

- Enforce regular password changes
- Reduce the risk of compromised passwords
- Meet security compliance requirements

Password aging information is stored in:

```text
/etc/shadow
```

---

## Why is Password Aging Important?

Without password aging:

- Users may keep the same password for years.
- Stolen passwords remain valid indefinitely.
- Security risks increase.

With password aging:

- Passwords expire after a defined period.
- Users receive warnings before expiration.
- Administrators can force password changes.

---

# Password Aging Parameters

| Parameter | Description |
|------------|-------------|
| Last Password Change | Date the password was last changed |
| Minimum Age | Minimum days before changing again |
| Maximum Age | Maximum days before password expires |
| Warning Days | Days before expiration to warn the user |
| Inactive Days | Disable account after password expires |
| Account Expiry | Date the account expires |

---

# 2. Why Password Aging?

Password aging is commonly required by:

- Banks
- Government organizations
- Healthcare
- Enterprise companies
- PCI-DSS
- ISO 27001

Typical enterprise policy:

| Setting | Value |
|----------|------|
| Maximum Age | 90 Days |
| Minimum Age | 7 Days |
| Warning Days | 7 Days |

---

# 3. The `chage` Command

`chage` stands for:

> **Change Age**

It is used to manage password aging information for user accounts.

Syntax:

```bash
sudo chage [options] username
```

---

## View Password Aging

```bash
sudo chage -l john
```

Example Output:

```text
Last password change                    : Jul 20, 2026
Password expires                        : Oct 18, 2026
Password inactive                       : never
Account expires                         : never
Minimum number of days between changes  : 7
Maximum number of days between changes  : 90
Number of days of warning before expiry : 7
```

---

# 4. Maximum Password Age

The **Maximum Password Age** defines how many days a password remains valid.

After this period, the user must change the password.

---

## Set Maximum Age

90 days

```bash
sudo chage -M 90 john
```

Verify:

```bash
sudo chage -l john
```

Output:

```text
Maximum number of days between password change : 90
```

---

## Remove Maximum Age

```bash
sudo chage -M -1 john
```

This disables password expiration.

---

# 5. Minimum Password Age

The **Minimum Password Age** prevents users from changing their password too frequently.

This helps prevent users from quickly cycling through passwords to reuse old ones.

---

## Set Minimum Age

7 days

```bash
sudo chage -m 7 john
```

Verify:

```bash
sudo chage -l john
```

---

Example:

If the user changes their password today and the minimum age is **7 days**, they cannot change it again until seven days have passed.

---

# 6. Warning Days

Linux can notify users before their password expires.

---

## Set Warning Days

7 days

```bash
sudo chage -W 7 john
```

Verify:

```bash
sudo chage -l john
```

Example Output:

```text
Number of days of warning before password expires : 7
```

---

## Example

Password expires on:

```text
October 30
```

Warning starts on:

```text
October 23
```

---

# 7. Force Password Change

Sometimes administrators want users to change their password immediately.

Example scenarios:

- First login
- Password reset
- Security incident
- Compromised password

---

## Force Password Change

```bash
sudo chage -d 0 john
```

The next time the user logs in:

```text
You are required to change your password immediately.
```

---

## Verify

```bash
sudo chage -l john
```

The "Last password change" field will indicate that the password must be changed at the next login.

---

# 8. Disable Password Expiry

Some service accounts should never have password expiration.

Examples:

- mysql
- apache
- backup
- automation accounts

---

## Disable Expiration

```bash
sudo chage -M -1 john
```

---

## Disable Account Expiration

```bash
sudo chage -E -1 john
```

---

## Set Account Expiration Date

Example:

```bash
sudo chage -E 2026-12-31 john
```

After this date, the account cannot be used.

---

# Useful Commands

View password aging

```bash
chage -l username
```

Set maximum age

```bash
sudo chage -M 90 username
```

Set minimum age

```bash
sudo chage -m 7 username
```

Set warning days

```bash
sudo chage -W 7 username
```

Force password change

```bash
sudo chage -d 0 username
```

Disable password expiration

```bash
sudo chage -M -1 username
```

Disable account expiration

```bash
sudo chage -E -1 username
```

---

# Hands-on Labs

## Lab 1 – Create a User

```bash
sudo useradd devops
sudo passwd devops
```

---

## Lab 2 – View Password Aging

```bash
sudo chage -l devops
```

Observe:

- Last password change
- Maximum age
- Minimum age
- Warning days

---

## Lab 3 – Configure Password Aging

```bash
sudo chage -M 90 devops
sudo chage -m 7 devops
sudo chage -W 7 devops
```

Verify:

```bash
sudo chage -l devops
```

---

## Lab 4 – Force Password Change

```bash
sudo chage -d 0 devops
```

Log in as `devops` and verify that a password change is required.

---

## Lab 5 – Disable Password Expiration

```bash
sudo chage -M -1 devops
```

Verify:

```bash
sudo chage -l devops
```

---

## Lab 6 – Set Account Expiration

```bash
sudo chage -E 2026-12-31 devops
```

Verify:

```bash
sudo chage -l devops
```

---

# Troubleshooting

## Password Expired

Check:

```bash
sudo chage -l username
```

Reset:

```bash
sudo passwd username
```

---

## User Cannot Change Password

Check the minimum password age:

```bash
sudo chage -l username
```

If necessary:

```bash
sudo chage -m 0 username
```

---

## Password Never Expires

Check:

```bash
sudo chage -l username
```

If the maximum age is `-1`, password expiration is disabled.

---

## Account Expired

View:

```bash
sudo chage -l username
```

Remove account expiration:

```bash
sudo chage -E -1 username
```

---

# Interview Questions

### What is Password Aging?

Password aging is a Linux security feature that controls how long a password remains valid before it must be changed.

---

### Which file stores password aging information?

```text
/etc/shadow
```

---

### Which command manages password aging?

```bash
chage
```

---

### How do you display password aging information?

```bash
sudo chage -l username
```

---

### How do you set the maximum password age to 90 days?

```bash
sudo chage -M 90 username
```

---

### How do you set the minimum password age to 7 days?

```bash
sudo chage -m 7 username
```

---

### How do you configure a 7-day warning before password expiration?

```bash
sudo chage -W 7 username
```

---

### How do you force a user to change their password at the next login?

```bash
sudo chage -d 0 username
```

---

### How do you disable password expiration?

```bash
sudo chage -M -1 username
```

---

### How do you disable account expiration?

```bash
sudo chage -E -1 username
```

---

### What is the difference between password expiration and account expiration?

| Password Expiration | Account Expiration |
|---------------------|--------------------|
| User must change the password | User cannot log in after the expiry date |
| Controlled with `-M` | Controlled with `-E` |

---

# Quick Revision

- **Password Aging Command** → `chage`
- **Password Aging Data** → `/etc/shadow`
- **View Aging** → `chage -l`
- **Maximum Age** → `chage -M`
- **Minimum Age** → `chage -m`
- **Warning Days** → `chage -W`
- **Force Password Change** → `chage -d 0`
- **Disable Password Expiry** → `chage -M -1`
- **Disable Account Expiry** → `chage -E -1`
- **Set Account Expiry Date** → `chage -E YYYY-MM-DD`