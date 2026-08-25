# sed Command (Stream Editor)

> **Objective:** Learn the `sed` (Stream Editor) command to search, replace, insert, delete, and modify text in files and command output. `sed` is one of the most important Linux text-processing tools for System Administrators, DevOps Engineers, and Automation Engineers.

---

# Table of Contents

1. What is sed?
2. sed Syntax
3. Search and Replace
4. Delete Lines
5. Insert Lines
6. Append Lines
7. Replace Specific Occurrences
8. In-place Editing (`-i`)
9. Using Regular Expressions
10. Common Options
11. Enterprise Use Cases
12. Hands-on Labs
13. Troubleshooting
14. Interview Questions
15. Quick Revision

---

# 1. What is sed?

**sed** stands for:

> **Stream Editor**

It is a non-interactive text editor used to:

- Search text
- Replace text
- Delete lines
- Insert new lines
- Append text
- Modify configuration files
- Process command output

Unlike editors such as **vim** or **nano**, `sed` performs operations directly from the command line and is widely used in shell scripts and automation.

---

## Why use sed?

Suppose you have a configuration file:

```text
PORT=8080
```

Change it to:

```text
PORT=9090
```

Command:

```bash
sed 's/8080/9090/' config.txt
```

---

## Common Uses

- Edit configuration files
- Replace IP addresses
- Update environment variables
- Clean log files
- Modify YAML and JSON files
- Automate repetitive text changes

---

# 2. sed Syntax

Basic syntax:

```bash
sed 'command' file
```

General syntax:

```bash
sed 's/old/new/' file
```

Where:

- `s` = substitute
- `old` = text to find
- `new` = replacement text

---

## Example

File:

```text
Linux is awesome.
```

Command:

```bash
sed 's/Linux/Ubuntu/' file.txt
```

Output:

```text
Ubuntu is awesome.
```

> By default, `sed` prints the modified output to the terminal without changing the original file.

---

# 3. Search and Replace

Replace the first occurrence on each line:

```bash
sed 's/apple/orange/' fruits.txt
```

Input:

```text
apple banana apple
```

Output:

```text
orange banana apple
```

---

## Replace All Occurrences

Use the `g` (global) flag.

```bash
sed 's/apple/orange/g' fruits.txt
```

Output:

```text
Command:
orange banana orange
```

---

## Change Delimiter

Useful when replacing file paths.

Instead of:

```bash
sed 's/\/usr\/bin/\/opt\/bin/'
```

Use:

```bash
sed 's|/usr/bin|/opt/bin|'
```

---

# 4. Delete Lines

Delete a specific line.

Delete line 3:

```bash
sed '3d' file.txt
```

---

Delete a range of lines:

```bash
sed '5,10d' file.txt
```

Deletes lines 5 through 10.

---

Delete blank lines:

```bash
sed '/^$/d' file.txt
```

---

Delete lines containing "ERROR":

```bash
sed '/ERROR/d' logfile.log
```

---

# 5. Insert Lines

Insert text **before** a specific line.

Insert before line 2:

```bash
sed '2i New Line' file.txt
```

Input:

```text
Line1
Line2
Line3
```

Output:

```text
Line1
New Line
Line2
Line3
```

---

Insert before a matching pattern:

```bash
sed '/nginx/i Managed by DevOps' nginx.conf
```

---

# 6. Append Lines

Append text **after** a line.

Append after line 2:

```bash
sed '2a New Line' file.txt
```

Output:

```text
Line1
Line2
New Line
Line3
```

---

Append after matching text:

```bash
sed '/Listen 80/a ServerAdmin admin@example.com' httpd.conf
```

---

# 7. Replace Specific Occurrences

Replace only the **second occurrence**:

```bash
sed 's/apple/orange/2' fruits.txt
```

Input:

```text
apple apple apple
```

Output:

```text
apple orange apple
```

---

Replace only the **third occurrence**:

```bash
sed 's/apple/orange/3'
```

---

Replace on a specific line only:

```bash
sed '5s/error/warning/' logfile.log
```

---

Replace within a line range:

```bash
sed '10,20s/http/https/g' config.txt
```

---

# 8. In-place Editing (-i)

Normally, `sed` only prints changes.

To modify the file directly:

```bash
sed -i 's/8080/9090/g' config.txt
```

---

## Create a Backup Before Editing

```bash
sed -i.bak 's/http/https/g' config.txt
```

This modifies `config.txt` and creates:

```text
config.txt.bak
```

---

# 9. Using Regular Expressions

## Match Beginning of Line

```bash
sed 's/^root/admin/'
```

---

## Match End of Line

```bash
sed 's/bash$/zsh/'
```

---

## Replace Digits

```bash
sed 's/[0-9]/X/g'
```

---

## Replace Multiple Spaces

```bash
sed 's/  */ /g'
```

---

## Remove Leading Spaces

```bash
sed 's/^ *//'
```

---

## Remove Trailing Spaces

```bash
sed 's/ *$//'
```

---

## Replace Entire Line

```bash
sed 's/.*/Linux/'
```

---

# 10. Common Options

| Option | Description |
|---------|-------------|
| `-i` | Edit file in place |
| `-i.bak` | Edit and create backup |
| `-n` | Suppress automatic printing |
| `-e` | Execute multiple commands |
| `-f` | Read commands from script file |
| `-E` | Use extended regular expressions (GNU/BSD sed) |

---

## Examples

Edit file:

```bash
sed -i 's/dev/prod/' config.txt
```

---

Multiple commands:

```bash
sed -e 's/http/https/' -e '/DEBUG/d' file.txt
```

---

Print matching lines only:

```bash
sed -n '/ERROR/p' logfile.log
```

---

Use commands from file:

```bash
sed -f script.sed file.txt
```

---

# 11. Enterprise Use Cases

## Update Configuration Files

```bash
sed -i 's/8080/9090/' server.conf
```

---

## Replace Environment Variables

```bash
sed -i 's/ENV=dev/ENV=prod/' .env
```

---

## Update Kubernetes YAML

```bash
sed -i 's/nginx:1.20/nginx:1.25/' deployment.yaml
```

---

## Remove Blank Lines

```bash
sed '/^$/d' config.txt
```

---

## Remove Comment Lines

```bash
sed '/^#/d' config.txt
```

---

## Replace IP Addresses

```bash
sed -i 's/192.168.1.10/10.0.0.10/' hosts
```

---

## Modify Apache Configuration

```bash
sed -i 's/Listen 80/Listen 8080/' httpd.conf
```

---

## Process Log Files

```bash
sed '/DEBUG/d' application.log
```

---

# 12. Hands-on Labs

## Lab 1

Create a file:

```text
Linux
Ubuntu
CentOS
```

Replace Linux:

```bash
sed 's/Linux/RHEL/' file.txt
```

---

## Lab 2

Replace all occurrences.

```bash
sed 's/apple/orange/g' fruits.txt
```

---

## Lab 3

Delete blank lines.

```bash
sed '/^$/d' file.txt
```

---

## Lab 4

Delete line 5.

```bash
sed '5d' file.txt
```

---

## Lab 5

Insert text before line 2.

```bash
sed '2i New Line' file.txt
```

---

## Lab 6

Append text after line 3.

```bash
sed '3a End of Section' file.txt
```

---

## Lab 7

Edit a file in place.

```bash
sed -i 's/dev/prod/' config.txt
```

---

## Lab 8

Create a backup while editing.

```bash
sed -i.bak 's/http/https/' config.txt
```

---

## Lab 9

Print only matching lines.

```bash
sed -n '/ERROR/p' logfile.log
```

---

# 13. Troubleshooting

## File Not Modified

Problem:

```bash
sed 's/dev/prod/' config.txt
```

Reason:

`sed` prints to the terminal by default.

Solution:

```bash
sed -i 's/dev/prod/' config.txt
```

---

## Wrong Delimiter

Instead of escaping many `/` characters:

```bash
sed 's|/usr/bin|/opt/bin|'
```

---

## Nothing Replaced

Check:

- Correct spelling
- Correct case
- Pattern exists

---

## Backup Missing

Use:

```bash
sed -i.bak
```

before editing important files.

---

# 14. Interview Questions

### What is `sed`?

`sed` (Stream Editor) is a command-line tool used to search, replace, insert, delete, and transform text.

---

### What does the `s` command mean?

`s` stands for **substitute**.

---

### Replace all occurrences of a word.

```bash
sed 's/old/new/g'
```

---

### Edit a file in place.

```bash
sed -i 's/old/new/' file
```

---

### Delete line 10.

```bash
sed '10d' file
```

---

### Delete blank lines.

```bash
sed '/^$/d' file
```

---

### Insert text before line 5.

```bash
sed '5i New Text' file
```

---

### Append text after line 5.

```bash
sed '5a New Text' file
```

---

### Print only matching lines.

```bash
sed -n '/pattern/p' file
```

---

### Difference between `sed` and `awk`?

| sed | awk |
|------|-----|
| Stream editor | Text-processing language |
| Best for editing text | Best for extracting, filtering, and calculations |
| Replace, insert, delete | Fields, conditions, reports |

---

# 15. Quick Revision

| Task | Command |
|------|----------|
| Search & replace | `s/old/new/` |
| Replace all | `s/old/new/g` |
| Delete line | `Nd` |
| Delete blank lines | `/^$/d` |
| Insert before line | `Ni` |
| Append after line | `Na` |
| Edit in place | `-i` |
| Backup while editing | `-i.bak` |
| Print matching lines | `-n '/pattern/p'` |
| Multiple commands | `-e` |
| Script file | `-f` |
| Extended regex | `-E` |

---

# Summary

- `sed` is a **stream editor** used for non-interactive text editing.
- It excels at **search-and-replace**, **deleting**, **inserting**, and **appending** text.
- It is widely used to automate changes to **configuration files**, **logs**, **scripts**, and **deployment manifests**.
- Mastering `sed` is essential for Linux administration, DevOps automation, shell scripting, and RHCSA/RHCE interview preparation.