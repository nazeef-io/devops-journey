# 03_sort_uniq.md

# sort & uniq Commands

> **Objective:** Learn how to use the `sort` and `uniq` commands to organize, filter, and analyze text data. These commands are widely used by Linux Administrators, DevOps Engineers, and SREs for log analysis, configuration management, and automation.

---

# Table of Contents

1. What is sort?
2. Basic Syntax
3. Sorting Alphabetically
4. Numeric Sorting
5. Reverse Sorting
6. Sorting by Fields
7. What is uniq?
8. Unique Values
9. sort + uniq Combination
10. Count Duplicate Lines
11. Common Options
12. Enterprise Use Cases
13. Hands-on Labs
14. Troubleshooting
15. Interview Questions
16. Quick Revision

---

# 1. What is sort?

The **sort** command arranges lines of text in a specific order.

It can sort:

- Alphabetically
- Numerically
- Reverse order
- By specific columns (fields)
- By month
- By version number

---

## Why use sort?

Suppose you have:

```
orange
apple
banana
grape
```

Running:

```bash
sort fruits.txt
```

Produces:

```
apple
banana
grape
orange
```

---

# 2. Basic Syntax

```bash
sort [OPTIONS] FILE
```

Example:

```bash
sort fruits.txt
```

---

# 3. Sorting Alphabetically

Create a file:

```text
banana
apple
orange
grape
```

Command:

```bash
sort fruits.txt
```

Output:

```text
apple
banana
grape
orange
```

---

## Ignore Case

```bash
sort -f fruits.txt
```

Without `-f`, uppercase letters are sorted separately from lowercase.

---

# 4. Numeric Sorting

Default sorting is alphabetical.

Example:

```
1
20
3
100
5
```

Command:

```bash
sort numbers.txt
```

Output:

```
1
100
20
3
5
```

This is incorrect for numbers.

Use:

```bash
sort -n numbers.txt
```

Output:

```
1
3
5
20
100
```

---

## Human Readable Numbers

Useful for file sizes.

```bash
sort -h sizes.txt
```

Example:

```
5K
20K
1M
2G
```

---

# 5. Reverse Sorting

Sort in descending order.

```bash
sort -r fruits.txt
```

Output:

```
orange
grape
banana
apple
```

---

## Reverse Numeric Sorting

```bash
sort -nr numbers.txt
```

Output:

```
100
20
5
3
1
```

---

# 6. Sorting by Fields

Suppose a CSV file:

```
John,50000
Alice,70000
Bob,60000
```

Sort by salary:

```bash
sort -t "," -k2 employees.csv
```

Result:

```
John,50000
Bob,60000
Alice,70000
```

---

## Sort by Username

Using `/etc/passwd`:

```bash
sort -t ":" -k1 /etc/passwd
```

---

## Sort by UID

```bash
sort -t ":" -k3 -n /etc/passwd
```

---

# 7. What is uniq?

The **uniq** command removes **adjacent duplicate lines**.

> **Important:** `uniq` only removes duplicates that are **next to each other**.

Example:

```
apple
apple
banana
banana
orange
```

Command:

```bash
uniq fruits.txt
```

Output:

```
apple
banana
orange
```

---

# 8. Unique Values

If duplicates are not adjacent:

```
apple
banana
apple
orange
```

Running:

```bash
uniq fruits.txt
```

Output:

```
apple
banana
apple
orange
```

Duplicates remain because they are not consecutive.

Correct approach:

```bash
sort fruits.txt | uniq
```

Output:

```
apple
banana
orange
```

---

## Show Only Duplicate Lines

```bash
uniq -d file.txt
```

---

## Show Only Unique Lines

```bash
uniq -u file.txt
```

---

# 9. sort + uniq Combination

This is a common Linux pattern.

```bash
sort file.txt | uniq
```

---

## Remove Duplicate Usernames

```bash
cut -d ":" -f1 users.txt | sort | uniq
```

---

## Count Unique IP Addresses

```bash
cut -d " " -f1 access.log | sort | uniq
```

---

# 10. Count Duplicate Lines

Use:

```bash
uniq -c
```

Example:

```
apple
apple
banana
banana
banana
orange
```

Command:

```bash
sort fruits.txt | uniq -c
```

Output:

```
2 apple
3 banana
1 orange
```

---

## Most Frequent Entries

```bash
sort access.log | uniq -c | sort -nr
```

This is commonly used to find:

- Top IP addresses
- Most requested URLs
- Most common errors

---

# 11. Common Options

## sort Options

| Option | Description |
|---------|-------------|
| `-n` | Numeric sort |
| `-r` | Reverse order |
| `-f` | Ignore case |
| `-k` | Sort by field |
| `-t` | Field delimiter |
| `-h` | Human-readable numbers |
| `-u` | Unique output |
| `-V` | Version sort |

---

## uniq Options

| Option | Description |
|---------|-------------|
| `-c` | Count duplicates |
| `-d` | Show duplicates only |
| `-u` | Show unique lines only |
| `-i` | Ignore case |

---

# 12. Enterprise Use Cases

## Sort User Accounts

```bash
sort /etc/passwd
```

---

## Sort by UID

```bash
sort -t ":" -k3 -n /etc/passwd
```

---

## Find Duplicate IP Addresses

```bash
cut -d " " -f1 access.log | sort | uniq -c
```

---

## Top 10 IP Addresses

```bash
cut -d " " -f1 access.log | sort | uniq -c | sort -nr | head
```

---

## Find Duplicate Docker Images

```bash
docker images | sort | uniq
```

---

## Sort Installed Packages

```bash
rpm -qa | sort
```

---

## Sort Environment Variables

```bash
env | sort
```

---

## Sort Running Processes

```bash
ps -ef | sort
```

---

# 13. Hands-on Labs

## Lab 1

Create a file:

```text
banana
apple
orange
grape
```

Sort alphabetically:

```bash
sort fruits.txt
```

---

## Lab 2

Numeric sorting:

```bash
cat > numbers.txt
```

```
10
5
100
20
1
```

```bash
sort -n numbers.txt
```

---

## Lab 3

Reverse sorting:

```bash
sort -r fruits.txt
```

---

## Lab 4

Sort `/etc/passwd` by UID:

```bash
sort -t ":" -k3 -n /etc/passwd
```Suppose you have:

---

## Lab 5

Create duplicates:

```
apple
apple
banana
banana
banana
orange
```

Remove duplicates:

```bash
sort fruits.txt | uniq
```

---

## Lab 6

Count duplicates:

```bash
sort fruits.txt | uniq -c
```

---

## Lab 7

Display duplicate lines only:

```bash
sort fruits.txt | uniq -d
```

---

## Lab 8

Display unique lines only:

```bash
sort fruits.txt | uniq -u
```

---

## Lab 9

Display top IP addresses from a log:

```bash
cut -d " " -f1 access.log | sort | uniq -c | sort -nr
```

---

# 14. Troubleshooting

## uniq Doesn't Remove Duplicates

Problem:

```bash
uniq file.txt
```

Duplicates remain.

Reason:

`uniq` only removes **adjacent** duplicates.

Solution:

```bash
sort file.txt | uniq
```

---

## Numbers Sorted Incorrectly

Wrong:

```bash
sort numbers.txt
```

Correct:

```bash
sort -n numbers.txt
```

---

## Case-Sensitive Sorting

Use:

```bash
sort -f
```

---

## Wrong Column Sorted

Check:

- Field delimiter (`-t`)
- Field number (`-k`)

Example:

```bash
sort -t ":" -k3 -n /etc/passwd
```

---

# 15. Interview Questions

### What is the `sort` command?

The `sort` command arranges lines of text alphabetically, numerically, or according to specified fields.

---

### What is the `uniq` command?

The `uniq` command removes or reports **adjacent duplicate lines**.

---

### How do you perform numeric sorting?

```bash
sort -n file
```

---

### How do you sort in reverse order?

```bash
sort -r file
```

---

### How do you sort by a specific field?

```bash
sort -t ":" -k3 file
```

---

### Why doesn't `uniq` remove all duplicates?

Because it only removes **consecutive (adjacent)** duplicate lines. Use:

```bash
sort file | uniq
```

---

### How do you count duplicate lines?

```bash
sort file | uniq -c
```

---

### Show duplicate lines only.

```bash
sort file | uniq -d
```

---

### Show unique lines only.

```bash
sort file | uniq -u
```

---

### Difference between `sort -u` and `sort | uniq`?

- `sort -u` sorts the input and removes duplicate lines in a single command.
- `sort | uniq` first sorts the input, then `uniq` removes adjacent duplicates.
- Both often produce the same output, but `sort -u` is usually simpler and can be more efficient.

---

# 16. Quick Revision

| Task | Command |
|------|----------|
| Alphabetical sort | `sort file` |
| Numeric sort | `sort -n` |
| Reverse sort | `sort -r` |
| Ignore case | `sort -f` |
| Sort by field | `sort -k` |
| Set delimiter | `sort -t` |
| Human-readable numbers | `sort -h` |
| Remove duplicates | `sort \| uniq` |
| Count duplicates | `uniq -c` |
| Show duplicates only | `uniq -d` |
| Show unique lines only | `uniq -u` |
| Unique sort | `sort -u` |

---

# Summary

- **sort** organizes text alphabetically, numerically, or by selected fields.
- **uniq** removes or reports **adjacent duplicate lines**.
- For reliable duplicate removal, use the common pipeline:

```bash
sort file | uniq
```

- Together, `sort` and `uniq` are essential tools for **log analysis**, **report generation**, **system administration**, and **DevOps automation**.