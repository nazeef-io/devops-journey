# Linux File Permissions

> **Objective:** Learn the Linux file permission model, ownership, permission numbers, `chmod`, `chown`, `chgrp`, `umask`, special permissions (SUID, SGID, Sticky Bit), ACL overview, troubleshooting techniques, and enterprise use cases. Understanding file permissions is one of the most important Linux administration skills and is frequently tested in RHCSA/RHCE and DevOps interviews.

---

# Table of Contents

1. Linux Permission Model
2. Read, Write, Execute Permissions
3. Permission Numbers (755, 644, etc.)
4. chmod
5. chown
6. chgrp
7. umask
8. Special Permissions
9. ACL Overview
10. Permission Troubleshooting
11. Enterprise Use Cases
12. Hands-on Labs
13. Interview Questions
14. Quick Revision

---

# 1. Linux Permission Model

Linux controls access to files and directories using a permission model based on three types of users:

- **Owner (User)** – The creator or assigned owner of the file.
- **Group** – Users belonging to the assigned group.
- **Others** – Everyone else on the system.

Every file and directory has:

- Owner
- Group
- Permissions

Display permissions:

```bash
ls -l
```

Example:

```text
-rwxr-xr-- 1 devops developers 1520 Jul 24 deploy.sh
```

Breakdown:

```text
-rwxr-xr--

│
├── File Type (-)
├── Owner Permissions (rwx)
├── Group Permissions (r-x)
└── Others Permissions (r--)
```

---

## File Types

| Symbol | Meaning |
|---------|----------|
| - | Regular File |
| d | Directory |
| l | Symbolic Link |
| c | Character Device |
| b | Block Device |
| p | Named Pipe |
| s | Socket |

---

# 2. Read, Write, Execute

Linux permissions consist of three basic permissions.

## Read (r)

Value:

```text
4
```

For Files:

- View file contents
- Copy files

Example:

```bash
cat notes.txt
```

For Directories:

- List directory contents

```bash
ls directory/
```

---

## Write (w)

Value:

```text
2
```

For Files:

- Edit
- Modify
- Delete (if directory permissions allow)

Example:

```bash
echo "Linux" >> notes.txt
```

For Directories:

- Create files
- Delete files
- Rename files

---

## Execute (x)

Value:

```text
1
```

For Files:

Run executable files or shell scripts.

```bash
./script.sh
```

For Directories:

Allows entering the directory.

```bash
cd project/
```

---

# 3. Permission Numbers (755, 644, etc.)

Permissions are represented using octal numbers.

| Permission | Binary | Value |
|------------|--------|------|
| --- | 000 | 0 |
| --x | 001 | 1 |
| -w- | 010 | 2 |
| -wx | 011 | 3 |
| r-- | 100 | 4 |
| r-x | 101 | 5 |
| rw- | 110 | 6 |
| rwx | 111 | 7 |

---

## Common Permission Values

| Number | Meaning |
|----------|---------|
| 777 | Everyone has full access |
| 775 | Shared directory |
| 755 | Executable file / Directory |
| 750 | Owner & Group only |
| 700 | Owner only |
| 644 | Standard file |
| 640 | Owner + Group |
| 600 | Private file |

Example:

```bash
chmod 755 script.sh
```

Result:

```text
Owner  : rwx
Group  : r-x
Others : r-x
```

---

# 4. chmod

`chmod` changes file or directory permissions.

## Numeric Mode

```bash
chmod 755 file
```

```bash
chmod 644 notes.txt
```

---

## Symbolic Mode

Add execute permission:

```bash
chmod +x script.sh
```

Remove write permission:

```bash
chmod -w file.txt
```

Add write permission to owner:

```bash
chmod u+w file.txt
```

Remove execute from group:

```bash
chmod g-x script.sh
```

Add read permission to others:

```bash
chmod o+r file.txt
```

---

## Recursive Permission Change

```bash
chmod -R 755 project/
```

---

# 5. chown

Changes the owner of a file or directory.

Syntax:

```bash
chown USER FILE
```

Example:

```bash
sudo chown devops file.txt
```

Change owner and group together:

```bash
sudo chown devops:developers file.txt
```

Recursive:

```bash
sudo chown -R devops:developers project/
```

Verify:

```bash
ls -l
```

---

# 6. chgrp

Changes only the group ownership.

Syntax:

```bash
chgrp GROUP FILE
```

Example:

```bash
sudo chgrp developers file.txt
```

Recursive:

```bash
sudo chgrp -R developers project/
```

Verify:

```bash
ls -l
```

---

# 7. umask

`umask` defines the **default permissions** for newly created files and directories.

View current value:

```bash
umask
```

Example:

```text
0022
```

---

## Default Permissions

Files start with:

```text
666
```

Directories start with:

```text
777
```

---

Example:

```text
umask = 022
```

New File:

```text
666 - 022 = 644
```

New Directory:

```text
777 - 022 = 755
```

---

Temporarily change umask:

```bash
umask 027
```

---

# 8. Special Permissions

## SUID (Set User ID)

Numeric value:

```text
4000
```

When an executable has the SUID bit set, it runs with the permissions of its owner.

Set SUID:

```bash
chmod u+s program
```

or

```bash
chmod 4755 program
```

Example:

```bash
ls -l /usr/bin/passwd
```

Output:

```text
-rwsr-xr-x
```

---

## SGID (Set Group ID)

Numeric value:

```text
2000
```

On executables:

- Runs with the group owner's permissions.

On directories:

- New files inherit the directory's group.

Set SGID:

```bash
chmod g+s shared/
```

or

```bash
chmod 2775 shared/
```

Example:

```text
drwxr-sr-x
```

---

## Sticky Bit

Numeric value:

```text
1000
```

Prevents users from deleting files owned by others inside a shared directory.

Set Sticky Bit:

```bash
chmod +t shared/
```

or

```bash
chmod 1777 shared/
```

Example:

```text
drwxrwxrwt
```

Common example:

```text
/tmp
```

---

# 9. ACL Overview

ACL (Access Control List) provides more flexible permissions than the traditional Owner-Group-Others model.

Grant a user permissions:

```bash
setfacl -m u:john:rwx file.txt
```

View ACL:

```bash
getfacl file.txt
```

Remove ACL:

```bash
setfacl -b file.txt
```

> **Note:** ACLs are covered in detail in the dedicated ACL section.

---

# 10. Permission Troubleshooting

## Permission Denied

Check permissions:

```bash
ls -l
```

---

## File Not Executable

```bash
chmod +x script.sh
```

---

## Wrong Owner

```bash
sudo chown user file
```

---

## Wrong Group

```bash
sudo chgrp developers file
```

---

## Incorrect umask

Check:

```bash
umask
```

---

## ACL Issues

```bash
getfacl file.txt
```

---

## SELinux Blocking Access

Check context:

```bash
ls -Z
```

View SELinux status:

```bash
sestatus
```

---

# 11. Enterprise Use Cases

## Secure SSH Keys

```bash
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_rsa
```

---

## Apache Web Server

```bash
sudo chown -R apache:apache /var/www/html
chmod -R 755 /var/www/html
```

---

## Shared Team Directory

```bash
chmod 2775 /shared
```

---

## Public Upload Folder

```bash
chmod 1777 /uploads
```

---

## Deployment Script

```bash
chmod +x deploy.sh
```

---

## Shared Project

```bash
sudo chgrp developers project
```

---

# 12. Hands-on Labs

## Lab 1

View file permissions.

```bash
ls -l
```

---

## Lab 2

Create a file and change its permissions.

```bash
touch test.txt
chmod 644 test.txt
```

---

## Lab 3

Make a script executable.

```bash
touch script.sh
chmod +x script.sh
```

---

## Lab 4

Change ownership.

```bash
sudo chown devops test.txt
```

---

## Lab 5

Change group ownership.

```bash
sudo chgrp developers test.txt
```

---

## Lab 6

Check the current umask.

```bash
umask
```

---

## Lab 7

Create an SGID directory.

```bash
mkdir shared
chmod 2775 shared
```

---

## Lab 8

Create a Sticky Bit directory.

```bash
mkdir public
chmod 1777 public
```

---

## Lab 9

View ACL information.

```bash
getfacl test.txt
```

---

# 13. Interview Questions

### What is the Linux permission model?

Linux permissions are based on **Owner**, **Group**, and **Others**, each having Read, Write, and Execute permissions.

---

### What do Read, Write, and Execute mean?

- Read (r) = 4
- Write (w) = 2
- Execute (x) = 1

---

### What does `755` mean?

- Owner = rwx
- Group = r-x
- Others = r-x

---

### Difference between `644` and `755`?

| 644 | 755 |
|------|------|
| Regular file | Executable file or directory |
| No execute permission | Execute permission enabled |

---

### How do you change permissions?

```bash
chmod 755 file
```

---

### How do you change file ownership?

```bash
chown user file
```

---

### How do you change group ownership?

```bash
chgrp group file
```

---

### What is `umask`?

`umask` defines the default permissions assigned to newly created files and directories.

---

### What is SUID?

Allows an executable to run with the owner's privileges.

---

### What is SGID?

- Executables run with the group's privileges.
- Directories cause new files to inherit the parent directory's group.

---

### What is Sticky Bit?

Prevents users from deleting files owned by others in a shared directory.

---

### What is ACL?

ACL (Access Control List) provides more granular permissions than the standard Owner-Group-Others model.

---

# 14. Quick Revision

| Task | Command |
|------|---------|
| View Permissions | `ls -l` |
| Change Permissions | `chmod 755 file` |
| Add Execute | `chmod +x file` |
| Change Owner | `chown user file` |
| Change Group | `chgrp group file` |
| Recursive chmod | `chmod -R 755 dir` |
| Recursive chown | `chown -R user:group dir` |
| Check umask | `umask` |
| Set umask | `umask 022` |
| Set SUID | `chmod 4755 file` |
| Set SGID | `chmod 2775 dir` |
| Set Sticky Bit | `chmod 1777 dir` |
| View ACL | `getfacl file` |

---

# Summary

- Linux file permissions are based on **Owner**, **Group**, and **Others**, with three basic permissions: **Read (4)**, **Write (2)**, and **Execute (1)**.
- The primary commands are **`chmod`** (change permissions), **`chown`** (change owner), **`chgrp`** (change group), and **`umask`** (set default permissions).
- Special permissions (**SUID**, **SGID**, and **Sticky Bit**) provide advanced access control for executables and shared directories.
- **ACLs** extend the standard permission model by allowing specific permissions for individual users and groups.
- Proper file permission management is critical for securing Linux systems and is one of the most common topics in RHCSA/RHCE exams, Linux administration, and DevOps interviews.