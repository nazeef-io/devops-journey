# cut Command

> **Objective:** Learn how to use the `cut` command to extract specific columns, fields, characters, or bytes from text files and command output. It is commonly used in shell scripting, log parsing, and Linux administration.

---

# Table of Contents

1. What is cut?
2. Basic Syntax
3. Field Selection
4. Delimiter
5. Character Selection
6. Byte Selection
7. Common Options
8. Enterprise Use Cases
9. Hands-on Labs
10. Troubleshooting
11. Interview Questions
12. Quick Revision

---

# 1. What is cut?

The **cut** command is a Linux utility used to **extract specific portions of text** from each line of a file or command output.

It can extract:

- Fields
- Characters
- Bytes

Unlike `grep`, which searches text, `cut` **extracts** selected data.

---

## Why Use cut?

Imagine you have:

```text
john:x:1000:1000:John:/home/john:/bin/bash
```

You only want the username.

Instead of manually editing:

```bash
cut -d ":" -f1 /etc/passwd
```

Output:

```text
root
daemon
bin
sys
john
```

---

# 2. Basic Syntax

```bash
cut [OPTION]... [FILE]
```

General syntax:

```bash
cut -d "delimiter" -f fields file
```

---

## Example

File:

```text
apple,red
banana,yellow
grape,purple
```

Command:

```bash
cut -d "," -f1 fruits.txt
```

Output:

```text
apple
banana
grape
```

---

# 3. Field Selection

A **field** is a column separated by a delimiter.

Example file:

```text
John:Developer:50000
Alice:Manager:70000
Bob:Engineer:60000
```

---

## Extract First Field

```bash
cut -d ":" -f1 employees.txt
```

Output:

```text
John
Alice
Bob
```

---

## Extract Second Field

```bash
cut -d ":" -f2 employees.txt
```

Output:

```text
Developer
Manager
Engineer
```

---

## Extract Multiple Fields

```bash
cut -d ":" -f1,2 employees.txt
```

Output:

```text
John:Developer
Alice:Manager
Bob:Engineer
```

---

## Extract Field Range

```bash
cut -d ":" -f2-3 employees.txt
```

Output:

```text
Developer:50000
Manager:70000
Engineer:60000
```

---

## Extract From Field 3 Onward

```bash
cut -d ":" -f3-
```

---

# 4. Delimiter

The delimiter specifies how fields are separated.

Option:

```bash
-d
```

---

## Colon Delimiter

```bash
cut -d ":" -f1 /etc/passwd
```

---

## Comma Delimiter

```bash
cut -d "," -f2 fruits.txt
```

---

## Space Delimiter

```bash
cut -d " " -f1 names.txt
```

---

## Tab Delimiter

```bash
cut -f2 file.txt
```

By default, `cut` assumes **tab** as the delimiter if `-d` is not specified.

---

# 5. Character Selection

Extract characters instead of fields.

Option:

```bash
-c
```

---

Example file:

```text
Linux
Ubuntu
CentOS
```

---

## First Character

```bash
cut -c1 file.txt
```

Output:

```text
L
U
C
```

---

## First Five Characters

```bash
cut -c1-5 file.txt
```

Output:

```text
Linux
Ubunt
CentO
```

---

## Characters 3 to 6

```bash
cut -c3-6 file.txt
```

---

## Multiple Characters

```bash
cut -c1,3,5 file.txt
```

---

# 6. Byte Selection

Extract bytes using:

```bash
-b
```

Example:

```bash
cut -b1-5 file.txt
```

For plain ASCII text, byte selection behaves similarly to character selection.

> **Note:** With UTF-8 or other multibyte encodings, `-b` may split characters because it operates on bytes rather than characters.

---

# Difference Between -b and -c

| Option | Extracts |
|----------|----------|
| `-c` | Characters |
| `-b` | Bytes |

---

# 7. Common Options

| Option | Description |
|----------|-------------|
| `-d` | Specify delimiter |
| `-f` | Select fields |
| `-c` | Select characters |
| `-b` | Select bytes |
| `--complement` | Select everything except specified fields/characters |
| `-s` | Suppress lines without delimiter |
| `--output-delimiter` | Change output delimiter |

---

## Examples

Suppress lines without delimiter:

```bash
cut -d ":" -f1 -s file.txt
```

---

Complement

```bash
cut -d ":" -f2 --complement file.txt
```

Prints all fields except field 2.

---

Custom Output Delimiter

```bash
cut -d ":" -f1,2 --output-delimiter=","
```

Output:

```text
john,developer
```

---

# 8. Enterprise Use Cases

## Extract Usernames

```bash
cut -d ":" -f1 /etc/passwd
```

---

## List Home Directories

```bash
cut -d ":" -f6 /etc/passwd
```

---

## Show Login Shells

```bash
cut -d ":" -f7 /etc/passwd
```

---

## Extract IP Addresses

```bash
cut -d " " -f1 access.log
```

---

## Parse CSV Files

```bash
cut -d "," -f2 employees.csv
```

---

## Extract Docker Container IDs

```bash
docker ps | cut -c1-12
```

---

## Process Command Output

```bash
ls -l | cut -d " " -f1
```

> **Note:** `ls -l` output contains variable spacing, so `awk` is usually more reliable than `cut` for this task.

---

## Parse Environment Variables

```bash
env | cut -d "=" -f1
```

---

# 9. Hands-on Labs

## Lab 1

Display all usernames.

```bash
cut -d ":" -f1 /etc/passwd
```

---

## Lab 2

Display home directories.

```bash
cut -d ":" -f6 /etc/passwd
```

---

## Lab 3

Display login shells.

```bash
cut -d ":" -f7 /etc/passwd
```

---

## Lab 4

Create CSV file.

```bash
cat > employees.csv
```

```
John,IT,50000
Alice,HR,70000
Bob,Sales,45000
```

Extract names.

```bash
cut -d "," -f1 employees.csv
```

---

## Lab 5

Extract departments.

```bash
cut -d "," -f2 employees.csv
```

---

## Lab 6

Extract salary.

```bash
cut -d "," -f3 employees.csv
```

---

## Lab 7

Character selection.

```bash
echo Linux | cut -c1-3
```

Output:

```text
Lin
```

---

## Lab 8

Extract environment variable names.

```bash
env | cut -d "=" -f1
```

---

# 10. Troubleshooting

## Wrong Delimiter

Problem:

```bash
cut -d "," file.txt
```

No output.

Reason:

The file uses `:` instead of `,`.

Solution:

```bash
cut -d ":" file.txt
```

---

## Empty Output

Check the delimiter:

```bash
cat file.txt
```

Verify field numbers.

---

## Spaces Cause Problems

Example:

```bash
ls -l
```

Multiple spaces make `cut` unreliable.

Use:

```bash
awk
```

instead.

---

## UTF-8 Characters

Use:

```bash
cut -c
```

instead of:

```bash
cut -b
```

when working with multibyte characters.

---

# 11. Interview Questions

### What is the cut command?

The `cut` command extracts selected fields, characters, or bytes from each line of a file or command output.

---

### Which option specifies the delimiter?

```bash
-d
```

---

### Which option selects fields?

```bash
-f
```

---

### Which option selects characters?

```bash
-c
```

---

### Which option selects bytes?

```bash
-b
```

---

### Extract usernames from `/etc/passwd`.

```bash
cut -d ":" -f1 /etc/passwd
```

---

### Display login shells.

```bash
cut -d ":" -f7 /etc/passwd
```

---

### What is the default delimiter?

A **tab** character.

---

### Difference between `-c` and `-b`?

| `-c` | Characters |
|------|------------|
| `-b` | Bytes |

---

### When should you use `awk` instead of `cut`?

When data contains:

- Variable spacing
- Multiple consecutive spaces
- Complex formatting
- Conditional processing

---

# 12. Quick Revision

| Task | Command |
|------|----------|
| Select delimiter | `-d` |
| Select field | `-f` |
| Select characters | `-c` |
| Select bytes | `-b` |
| Suppress non-delimited lines | `-s` |
| Complement selection | `--complement` |
| Change output delimiter | `--output-delimiter` |

---

# Summary

- `cut` extracts **fields, characters, and bytes** from text.
- It is ideal for parsing **CSV files**, **`/etc/passwd`**, and **simple command output**.
- It works best with **consistently delimited data**.
- For more complex text processing involving variable whitespace or conditions, tools like `awk` are usually a better choice.