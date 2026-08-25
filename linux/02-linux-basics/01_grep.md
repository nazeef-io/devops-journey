# grep - Global Regular Expression Print

> **Objective:** Learn how to use the `grep` command to search text efficiently in Linux. This is one of the most frequently used commands by Linux Administrators, DevOps Engineers, and SREs.

---

# Table of Contents

1. What is grep?
2. Basic Syntax
3. Regular Expressions
4. Search in Files
5. Recursive Search
6. Invert Match
7. Count Matches
8. Display Line Numbers
9. Case-Insensitive Search
10. Multiple Patterns
11. Common Options
12. Enterprise Use Cases
13. Hands-on Labs
14. Troubleshooting
15. Interview Questions
16. Quick Revision

---

# 1. What is grep?

`grep` stands for:

> **Global Regular Expression Print**

It is a command-line utility used to **search text for matching patterns**.

It searches:

- Files
- Directories
- Logs
- Configuration files
- Command output

and prints only the matching lines.

---

## Why grep?

Without grep:

You would have to open huge files manually.

Example:

```
/var/log/messages
```

may contain thousands of lines.

Instead:

```bash
grep "error" /var/log/messages
```

Instantly displays only error lines.

---

## Common Uses

- Search logs
- Find configuration values
- Search source code
- Filter command output
- Troubleshoot services
- Monitor applications

---

# 2. Basic Syntax

```bash
grep [OPTIONS] PATTERN FILE
```

Example

```bash
grep root /etc/passwd
```

Output

```text
root:x:0:0:root:/root:/bin/bash
```

---

## Search Multiple Files

```bash
grep root file1 file2
```

---

## Search Command Output

```bash
ps -ef | grep nginx
```

---

## Search Running Services

```bash
systemctl list-units | grep ssh
```

---

# 3. Regular Expressions

`grep` supports Regular Expressions (Regex).

---

## Match Beginning (^)

```bash
grep "^root" /etc/passwd
```

Matches:

```
root:x:0:0
```

---

## Match End ($)

```bash
grep "bash$" /etc/passwd
```

Matches:

```
/bin/bash
```

---

## Any Character (.)

```bash
grep "r..t" file.txt
```

Matches

```
root

rest

rust
```

---

## Zero or More (*)

```bash
grep "ab*" file.txt
```

Matches

```
a

ab

abb

abbbb
```

---

## Character Class

```bash
grep "[0-9]" file.txt
```

Matches lines containing digits.

---

## Alphabet

```bash
grep "[A-Z]" file.txt
```

---

# 4. Search in Files

Create a file

```bash
cat > users.txt
```

Example

```
john

alice

bob

developer
```

Search

```bash
grep alice users.txt
```

Output

```
alice
```

---

## Search Multiple Files

```bash
grep root *.conf
```

---

# 5. Recursive Search

Search every file inside a directory.

```bash
grep -r "Listen" /etc/httpd/
```

or

```bash
grep -R "Listen" /etc/httpd/
```

Useful for:

- Apache
- Nginx
- Kubernetes manifests
- YAML files
- Source code

---

# 6. Invert Match

Show lines **NOT** matching.

```bash
grep -v root /etc/passwd
```

Output

Everything except root.

---

Example

Input

```
apple

banana

orange
```

```bash
grep -v banana fruits.txt
```

Output

```
apple

orange
```

---

# 7. Count Matches

Use

```bash
grep -c error logfile.log
```

Output

```
42
```

Useful for monitoring log files.

---

# 8. Display Line Numbers

```bash
grep -n ssh /etc/services
```

Example

```
25:ssh
```

Very useful when editing files.

---

# 9. Case-Insensitive Search

Ignore uppercase/lowercase.

```bash
grep -i root file.txt
```

Matches

```
Root

ROOT

root

RoOt
```

---

# 10. Multiple Patterns

Using `-e`

```bash
grep -e error -e warning logfile.log
```

---

Using Regex

```bash
grep "error\|warning" logfile.log
```

---

Extended Regex

```bash
grep -E "error|warning" logfile.log
```

---

# 11. Common Options

| Option | Description |
|---------|-------------|
| `-i` | Ignore case |
| `-r` | Recursive search |
| `-R` | Recursive including symlinks |
| `-n` | Show line numbers |
| `-v` | Invert match |
| `-c` | Count matches |
| `-w` | Match whole word |
| `-l` | Show filenames only |
| `-L` | Show files without matches |
| `-o` | Print only matched text |
| `-A N` | Show N lines after match |
| `-B N` | Show N lines before match |
| `-C N` | Show context before and after |
| `-E` | Extended regular expressions |
| `--color=auto` | Highlight matches |

---

## Examples

Whole word

```bash
grep -w root /etc/passwd
```

Only matching text

```bash
grep -o root /etc/passwd
```

Show filename only

```bash
grep -l nginx *.conf
```

Show two lines after match

```bash
grep -A2 ERROR app.log
```

Show two lines before

```bash
grep -B2 ERROR app.log
```

Show both before and after

```bash
grep -C2 ERROR app.log
```

---

# 12. Enterprise Use Cases

## Check Failed SSH Logins

```bash
grep "Failed password" /var/log/secure
```

---

## Find Listening Port

```bash
ss -tulpn | grep 80
```

---

## Find Apache Configuration

```bash
grep -r "DocumentRoot" /etc/httpd/
```

---

## Search Kubernetes YAML

```bash
grep image deployment.yaml
```

---

## Check Docker Containers

```bash
docker ps | grep nginx
```

---

## Monitor Jenkins Logs

```bash
grep ERROR jenkins.log
```

---

## Find Environment Variable

```bash
env | grep JAVA_HOME
```

---

## Search Cron Jobs

```bash
grep backup /etc/crontab
```

---

## Find Running Processes

```bash
ps -ef | grep java
```

---

# 13. Hands-on Labs

## Lab 1

Search for root user.

```bash
grep root /etc/passwd
```

---

## Lab 2

Ignore case.

```bash
grep -i root /etc/passwd
```

---

## Lab 3

Show line numbers.

```bash
grep -n bash /etc/passwd
```

---

## Lab 4

Count matches.

```bash
grep -c bash /etc/passwd
```

---

## Lab 5

Recursive search.

```bash
grep -r ssh /etc/
```

---

## Lab 6

Find all running SSH processes.

```bash
ps -ef | grep ssh
```

---

## Lab 7

Search for failed SSH logins.

```bash
grep "Failed password" /var/log/secure
```

*(On Debian/Ubuntu, use `/var/log/auth.log` instead.)*

---

## Lab 8

Search multiple patterns.

```bash
grep -E "error|warning" app.log
```

---

## Lab 9

Print only matching words.

```bash
grep -o root /etc/passwd
```

---

# 14. Troubleshooting

## No Output

Possible causes:

- Pattern doesn't exist.
- Wrong filename.
- Incorrect case.

Try:

```bash
grep -i pattern file
```

---

## Permission Denied

Use:

```bash
sudo grep pattern file
```

---

## Too Many Results

Limit results:

```bash
grep -m 5 error logfile
```

---

## Recursive Search is Slow

Restrict file types:

```bash
grep -r --include="*.conf" Listen /etc
```

---

# 15. Interview Questions

### What does grep stand for?

**Global Regular Expression Print**

---

### What is grep used for?

Searching text for matching patterns in files or command output.

---

### Search recursively.

```bash
grep -r pattern directory
```

---

### Ignore case.

```bash
grep -i pattern file
```

---

### Show line numbers.

```bash
grep -n pattern file
```

---

### Count matching lines.

```bash
grep -c pattern file
```

---

### Invert a search.

```bash
grep -v pattern file
```

---

### Search multiple patterns.

```bash
grep -E "error|warning" file
```

---

### Show only matching text.

```bash
grep -o pattern file
```

---

### Difference between `grep -r` and `grep -R`?

- `-r` searches recursively and typically skips following symbolic links to directories.
- `-R` searches recursively **and follows symbolic links**.

---

### Difference between `grep` and `egrep`?

Historically:

- `grep` → Basic Regular Expressions (BRE)
- `egrep` → Extended Regular Expressions (ERE)

Today, `egrep` is deprecated on many systems.

Use:

```bash
grep -E
```

instead.

---

# 16. Quick Revision

| Task | Command |
|------|----------|
| Search text | `grep pattern file` |
| Ignore case | `grep -i` |
| Recursive search | `grep -r` |
| Show line numbers | `grep -n` |
| Count matches | `grep -c` |
| Invert match | `grep -v` |
| Whole word | `grep -w` |
| Multiple patterns | `grep -E` |
| Show filename only | `grep -l` |
| Print matched text only | `grep -o` |
| After context | `grep -A` |
| Before context | `grep -B` |
| Context before & after | `grep -C` |
| Highlight matches | `grep --color=auto` |

---

# Summary

- `grep` is one of the most important Linux commands for searching text.
- It supports **basic and extended regular expressions**.
- It is widely used for **log analysis, troubleshooting, configuration management, process inspection, and automation**.
- Mastering `grep` is essential for Linux, DevOps, and RHCSA/RHCE interviews.