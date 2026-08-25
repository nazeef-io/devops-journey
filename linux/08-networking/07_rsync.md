# 07_rsync.md

# rsync (Remote Sync & Backup)

> **Objective:** Learn how to use `rsync` for local and remote backups, understand incremental synchronization, archive mode, exclude patterns, troubleshooting, and enterprise backup strategies.

---

# Table of Contents

1. What is rsync?
2. Why Use rsync?
3. How rsync Works
4. Local Backup
5. Remote Backup
6. Incremental Synchronization
7. Archive Mode
8. Exclude Patterns
9. Useful rsync Options
10. Hands-on Labs
11. Troubleshooting
12. Interview Questions
13. Quick Revision

---

# 1. What is rsync?

`rsync` (Remote Synchronization) is a fast and efficient command-line tool used to copy and synchronize files between directories or systems.

It works for:

- Local backups
- Remote backups
- Directory synchronization
- Incremental file transfers
- Scheduled backups

Unlike `cp`, `rsync` transfers **only the changed parts of files**, making it much faster.

---

# Why Use rsync?

- Fast file synchronization
- Incremental backups
- Preserves file permissions
- Secure remote transfers using SSH
- Saves bandwidth
- Ideal for automation

---

# How rsync Works

```text
Source Directory
        │
        │
   Compare Files
        │
        ▼
Only Changed Files
        │
        ▼
Destination Directory
```

If a file has not changed, `rsync` skips it.

---

# Basic Syntax

```bash
rsync [OPTIONS] SOURCE DESTINATION
```

Example:

```bash
rsync file.txt /backup/
```

---

# 2. Local Backup

Copy a file:

```bash
rsync file.txt /backup/
```

Copy a directory:

```bash
rsync -r project/ /backup/
```

---

## Important: Trailing Slash (`/`)

Consider these examples:

### Copy the directory itself

```bash
rsync -av project /backup/
```

Result:

```text
/backup/project
```

---

### Copy only the contents

```bash
rsync -av project/ /backup/
```

Result:

```text
/backup/
    file1
    file2
```

The trailing slash changes the behavior.

---

# 3. Remote Backup

Copy a file to a remote server:

```bash
rsync -av file.txt user@192.168.1.100:/backup/
```

Copy a directory:

```bash
rsync -av project/ user@192.168.1.100:/backup/
```

---

Copy from remote to local:

```bash
rsync -av user@192.168.1.100:/backup/ .
```

---

Use a custom SSH port:

```bash
rsync -av -e "ssh -p 2222" project/ user@192.168.1.100:/backup/
```

---

# 4. Incremental Synchronization

One of rsync's biggest advantages is **incremental sync**.

During subsequent runs:

- Unchanged files are skipped.
- Only new or modified files are copied.

Example:

First run:

```text
100 files copied
```

Second run:

```text
2 files copied
98 files skipped
```

This makes rsync much faster than copying everything every time.

---

# 5. Archive Mode

Archive mode (`-a`) is the most commonly used option.

```bash
rsync -a source/ destination/
```

`-a` preserves:

- Directory structure
- Permissions
- Ownership
- Timestamps
- Symbolic links
- Device files

Think of `-a` as **"copy everything while preserving metadata."**

---

# Common Options

| Option | Meaning |
|---------|---------|
| `-a` | Archive mode |
| `-v` | Verbose output |
| `-h` | Human-readable sizes |
| `-r` | Recursive copy |
| `-z` | Compress data during transfer |
| `--delete` | Delete files not present in source |
| `--progress` | Show transfer progress |

Example:

```bash
rsync -avh --progress project/ /backup/
```

---

# 6. Exclude Patterns

Sometimes you don't want to copy certain files.

Example:

```bash
rsync -av --exclude "*.log" project/ /backup/
```

Ignore `.tmp` files:

```bash
rsync -av --exclude "*.tmp" project/ /backup/
```

Ignore multiple directories:

```bash
rsync -av \
--exclude cache \
--exclude node_modules \
project/ /backup/
```

---

## Exclude Using a File

Create:

```text
exclude.txt
```

Contents:

```text
*.log
*.tmp
cache/
node_modules/
```

Run:

```bash
rsync -av --exclude-from=exclude.txt project/ /backup/
```

---

# Useful rsync Commands

Basic copy:

```bash
rsync file.txt /backup/
```

Recursive copy:

```bash
rsync -r project/ /backup/
```

Archive mode:

```bash
rsync -av project/ /backup/
```

Show progress:

```bash
rsync -av --progress project/ /backup/
```

Compress during transfer:

```bash
rsync -avz project/ user@server:/backup/
```

Delete removed files:

```bash
rsync -av --delete source/ destination/
```

Dry run (preview changes):

```bash
rsync -av --dry-run source/ destination/
```

---

# Hands-on Labs

## Lab 1 – Local Backup

Create directories:

```bash
mkdir source backup
```

Create a file:

```bash
echo "Hello Linux" > source/file1.txt
```

Copy it:

```bash
rsync -av source/ backup/
```

Verify:

```bash
ls backup
```

---

## Lab 2 – Incremental Sync

Modify the file:

```bash
echo "New Line" >> source/file1.txt
```

Run:

```bash
rsync -av source/ backup/
```

Observe that only the modified file is transferred.

---

## Lab 3 – Archive Mode

Copy while preserving permissions:

```bash
rsync -a source/ backup/
```

Check permissions:

```bash
ls -l backup
```

---

## Lab 4 – Exclude Log Files

Create:

```bash
touch source/app.log
```

Run:

```bash
rsync -av --exclude "*.log" source/ backup/
```

Verify that `app.log` is not copied.

---

## Lab 5 – Dry Run

Preview synchronization:

```bash
rsync -av --dry-run source/ backup/
```

No files will actually be copied.

---

## Lab 6 – Remote Backup

Copy to another Linux server:

```bash
rsync -av source/ user@192.168.1.100:/backup/
```

---

## Lab 7 – Delete Extra Files

Delete a file in `source` and synchronize:

```bash
rsync -av --delete source/ backup/
```

Observe that the deleted file is also removed from the backup.

> **Warning:** `--delete` permanently removes files from the destination that don't exist in the source.

---

# Troubleshooting

## Command Not Found

Install rsync:

```bash
sudo dnf install rsync
```

Ubuntu:

```bash
sudo apt install rsync
```

---

## Permission Denied

Check:

- File permissions
- Directory permissions
- SSH authentication (for remote transfers)

---

## SSH Connection Failed

Verify:

```bash
ssh user@SERVER_IP
```

If SSH doesn't work, rsync over SSH won't work either.

---

## Files Not Updating

Use:

```bash
rsync -av --progress
```

to verify changes are being detected.

---

## Verify Synchronization

Compare directories:

```bash
diff -r source backup
```

---

# Interview Questions

### What is rsync?

`rsync` is a tool used to synchronize files and directories efficiently between local or remote systems.

---

### Why is rsync faster than cp?

Because `rsync` transfers only changed portions of files instead of copying everything again.

---

### What is archive mode?

Archive mode (`-a`) preserves:

- Permissions
- Ownership
- Timestamps
- Symbolic links
- Directory structure

---

### Which option shows progress?

```bash
--progress
```

---

### How do you perform a remote backup?

```bash
rsync -av project/ user@server:/backup/
```

---

### What does `--delete` do?

It deletes files in the destination that no longer exist in the source.

---

### What does `--dry-run` do?

It simulates synchronization without making any changes.

---

### How do you exclude log files?

```bash
rsync -av --exclude "*.log"
```

---

### Difference between `cp` and `rsync`?

| cp | rsync |
|----|--------|
| Copies everything | Copies only changes |
| No synchronization | Incremental synchronization |
| No remote copy | Supports remote copy over SSH |
| No compression | Supports compression |

---

### Which protocol does rsync commonly use for remote transfers?

SSH.

---

# Quick Revision

- **rsync** → File synchronization and backup tool.
- **Basic Syntax** → `rsync [OPTIONS] SOURCE DESTINATION`
- **Archive Mode** → `-a`
- **Verbose** → `-v`
- **Human-readable** → `-h`
- **Compression** → `-z`
- **Show Progress** → `--progress`
- **Preview Changes** → `--dry-run`
- **Delete Extra Files** → `--delete`
- **Exclude Files** → `--exclude`
- **Remote Copy** → `user@server:/path`
- **Key Advantage** → Incremental synchronization (copies only changed data).