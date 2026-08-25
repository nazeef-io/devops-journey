 # Linux Users and Groups

> **Objective:** Learn Linux user and group management, understand important system files, manage users and groups using command-line tools, and prepare for RHCSA/RHCE and Linux Administrator interviews.

---

# Table of Contents

1. Introduction
2. Linux User Types
3. Important User Files
4. User Management Commands
5. Group Management
6. Primary vs Secondary Groups
7. Useful Commands
8. Hands-on Labs
9. Troubleshooting
10. Interview Questions
11. Quick Revision

---

# 1. Introduction

Linux is a **multi-user operating system**, allowing multiple users to work on the same machine simultaneously.

Every user has:

- Username
- User ID (UID)
- Primary Group (GID)
- Home Directory
- Login Shell
- Password

Example:

```
root
john
developer
mysql
apache
```

---

# 2. Linux User Types

Linux has three main types of users.

## Root User

- Superuser with full system privileges.
- Can access and modify any file.
- UID = **0**

Example:

```bash
whoami
```

Output:

```text
root
```

---

## Regular User

- Created for human users.
- Limited permissions.
- Cannot modify system files without `sudo`.

Example:

```text
john
devops
ubuntu
```

---

## System User

Used by services and applications.

Examples:

```text
mysql
apache
nginx
postfix
```

These users usually:

- Have no login shell.
- Do not log in interactively.
- Run background services.

---

# 3. Important User Files

Linux stores user and group information in the `/etc` directory.

---

## /etc/passwd

Stores basic user account information.

View:

```bash
cat /etc/passwd
```

Example:

```text
john:x:1001:1001:John Doe:/home/john:/bin/bash
```

Fields:

| Field | Description |
|--------|-------------|
| john | Username |
| x | Password placeholder (actual password is in `/etc/shadow`) |
| 1001 | UID |
| 1001 | GID |
| John Doe | Comment (GECOS) |
| /home/john | Home directory |
| /bin/bash | Default shell |

---

## /etc/shadow

Stores encrypted passwords and password aging information.

View (requires root):

```bash
sudo cat /etc/shadow
```

Example:

```text
john:$6$abcd1234...:19800:0:90:7:::
```

Contains:

- Encrypted password
- Last password change
- Minimum password age
- Maximum password age
- Warning days

> **Note:** Never edit this file manually.

---

## /etc/group

Stores group information.

View:

```bash
cat /etc/group
```

Example:

```text
developers:x:1002:john,alice
```

Fields:

| Field | Description |
|--------|-------------|
| developers | Group name |
| x | Password placeholder |
| 1002 | Group ID (GID) |
| john,alice | Group members |

---

## /etc/gshadow

Stores secure group information.

View:

```bash
sudo cat /etc/gshadow
```

Contains:

- Encrypted group passwords
- Group administrators
- Group members

---

# 4. User Management Commands

---

## Display Current User

```bash
whoami
```

Example Output:

```text
john
```

---

## Display User Information

```bash
id john
```

Example:

```text
uid=1001(john)
gid=1001(john)
groups=1001(john),10(wheel)
```

---

## Show Logged-in Users

```bash
who
```

Example:

```text
john pts/0
developer pts/1
```

---

## Display Logged-in Users and Activity

```bash
w
```

Shows:

- Logged-in users
- Login time
- Current command
- Load average

---

## Display User's Groups

```bash
groups john
```

Example:

```text
john : john wheel developers
```

---

## Create User

Basic:

```bash
sudo useradd john
```

Create home directory:

```bash
sudo useradd -m john
```

Specify shell:

```bash
sudo useradd -s /bin/bash john
```

Create with custom home:

```bash
sudo useradd -d /home/developer john
```

---

## Set Password

```bash
sudo passwd john
```

---

## Lock User

```bash
sudo passwd -l john
```

---

## Unlock User

```bash
sudo passwd -u john
```

---

## Modify User

Change shell:

```bash
sudo usermod -s /bin/bash john
```

Rename user:

```bash
sudo usermod -l developer john
```

Move home directory:

```bash
sudo usermod -d /home/developer -m developer
```

---

## Delete User

Delete user only:

```bash
sudo userdel john
```

Delete user and home directory:

```bash
sudo userdel -r john
```

---

# 5. Group Management

Groups simplify permission management.

---

## Create Group

```bash
sudo groupadd developers
```

---

## Delete Group

```bash
sudo groupdel developers
```

---

## Add User to Group

```bash
sudo usermod -aG developers john
```

> **Important:** Always use `-aG`. Omitting `-a` can remove the user from existing supplementary groups.

---

## Remove User from Group

```bash
sudo gpasswd -d john developers
```

---

## View Group Information

```bash
getent group developers
```

Example:

```text
developers:x:1002:john
```

---

# 6. Primary vs Secondary Groups

Every Linux user has:

- One **Primary Group**
- Zero or more **Secondary (Supplementary) Groups**

---

## Primary Group

- Assigned when the user is created.
- Used as the default group for new files created by the user.

Example:

```text
User: john

Primary Group: john
```

---

## Secondary Groups

Provide additional permissions.

Example:

```text
wheel

developers

docker
```

A user can belong to many secondary groups.

View groups:

```bash
groups john
```

---

## Difference

| Primary Group | Secondary Group |
|---------------|-----------------|
| Only one | Multiple allowed |
| Assigned during user creation | Added later |
| Default ownership for new files | Provides extra permissions |

---

# 7. Useful Commands

| Command | Purpose |
|----------|---------|
| `whoami` | Current user |
| `id` | User ID and groups |
| `who` | Logged-in users |
| `w` | Logged-in users with activity |
| `groups` | Show group membership |
| `useradd` | Create user |
| `usermod` | Modify user |
| `userdel` | Delete user |
| `passwd` | Set or change password |
| `groupadd` | Create group |
| `groupdel` | Delete group |
| `gpasswd` | Manage group membership |
| `getent group` | Display group information |

---

# 8. Hands-on Labs

## Lab 1 – Create a User

```bash
sudo useradd -m devops
sudo passwd devops
```

Verify:

```bash
id devops
```

---

## Lab 2 – Create a Group

```bash
sudo groupadd developers
```

Verify:

```bash
getent group developers
```

---

## Lab 3 – Add User to Group

```bash
sudo usermod -aG developers devops
```

Verify:

```bash
groups devops
```

---

## Lab 4 – Lock and Unlock User

Lock:

```bash
sudo passwd -l devops
```

Unlock:

```bash
sudo passwd -u devops
```

---

## Lab 5 – Change User Shell

```bash
sudo usermod -s /bin/bash devops
```

Verify:

```bash
grep devops /etc/passwd
```

---

## Lab 6 – Delete User

```bash
sudo userdel -r devops
```

Verify:

```bash
id devops
```

Expected:

```text
id: 'devops': no such user
```

---

# 9. Troubleshooting

## User Cannot Login

Check:

```bash
id username
```

Verify the login shell:

```bash
grep username /etc/passwd
```

Ensure it is a valid shell (e.g., `/bin/bash`).

---

## User Not in Expected Group

Check:

```bash
groups username
```

If missing:

```bash
sudo usermod -aG groupname username
```

Log out and log back in for group changes to take effect.

---

## Password Not Working

Reset it:

```bash
sudo passwd username
```

---

## Home Directory Missing

Create it:

```bash
sudo mkdir -p /home/username
sudo chown username:username /home/username
```

---

# 10. Interview Questions

### What are the three types of Linux users?

- Root User
- Regular User
- System User

---

### What is the UID of the root user?

```text
0
```

---

### Which file stores user account information?

```text
/etc/passwd
```

---

### Which file stores encrypted passwords?

```text
/etc/shadow
```

---

### Which file stores group information?

```text
/etc/group
```

---

### Which command creates a new user?

```bash
useradd username
```

---

### Which command modifies a user?

```bash
usermod
```

---

### Which command deletes a user?

```bash
userdel
```

---

### What is the difference between `userdel` and `userdel -r`?

- `userdel` removes only the user account.
- `userdel -r` removes the user account **and** the home directory.

---

### What is the difference between a Primary Group and a Secondary Group?

- **Primary Group:** Default group assigned to a user.
- **Secondary Group:** Additional groups providing extra permissions.

---

### Why should you use `usermod -aG` instead of `-G`?

Because `-aG` appends the user to the new group without removing existing supplementary group memberships. Using only `-G` replaces the current supplementary groups.

---

# 11. Quick Revision

- **Root UID** → `0`
- **User Info** → `/etc/passwd`
- **Passwords** → `/etc/shadow`
- **Groups** → `/etc/group`
- **Secure Group Info** → `/etc/gshadow`
- **Current User** → `whoami`
- **User Details** → `id`
- **Logged-in Users** → `who`
- **User Activity** → `w`
- **User Groups** → `groups`
- **Create User** → `useradd`
- **Modify User** → `usermod`
- **Delete User** → `userdel`
- **Change Password** → `passwd`
- **Create Group** → `groupadd`
- **Delete Group** → `groupdel`
- **Add User to Group** → `usermod -aG`
- **Remove User from Group** → `gpasswd -d`