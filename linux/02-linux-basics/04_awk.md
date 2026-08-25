# awk Command

> **Objective:** Learn the `awk` command to process, analyze, and manipulate structured text. `awk` is one of the most powerful Linux text-processing tools and is heavily used by Linux Administrators, DevOps Engineers, SREs, and Automation Engineers.

---

# Table of Contents

1. What is awk?
2. awk Syntax
3. Fields ($1, $2, ...)
4. Built-in Variables (NR, NF)
5. Printing Columns
6. Pattern Matching
7. Conditions
8. Arithmetic Operations
9. BEGIN and END Blocks
10. Common Options
11. Enterprise Use Cases
12. Hands-on Labs
13. Troubleshooting
14. Interview Questions
15. Quick Revision

---

# 1. What is awk?

`awk` is a powerful **text-processing and reporting tool** used to:

- Extract columns
- Search for patterns
- Perform calculations
- Generate reports
- Filter logs
- Parse CSV and structured files

Unlike `cut`, `awk` understands **fields**, **conditions**, **variables**, and **arithmetic operations**.

---

## Why use awk?

Suppose you have:

```text
John 50000
Alice 70000
Bob 60000
```

Display only names:

```bash
awk '{print $1}' employees.txt
```

Output

```text
John
Alice
Bob
```

Display only salaries:

```bash
awk '{print $2}' employees.txt
```

Output

```text
50000
70000
60000
```

---

# 2. awk Syntax

Basic syntax:

```bash
awk 'pattern { action }' file
```

General syntax:

```bash
awk 'condition { print }' filename
```

Example

```bash
awk '{print}' file.txt
```
50000

70000

60000
Prints every line.

---

# 3. Fields ($1, $2, ...)

By default, `awk` splits each line into **fields** separated by whitespace.

Example file

```text
John Developer 50000
Alice Manager 70000
Bob Engineer 60000
```

| Field | Value |
|-------|-------|
| $1 | John |
| $2 | Developer |
| $3 | 50000 |

---

Print first field

```bash
awk '{print $1}' employees.txt
```

Output

```text
John
Alice
Bob
```

---

Print second field

```bash
awk '{print $2}'
```50000

70000

60000

---

Print multiple fields

```bash
awk '{print $1, $3}'
```

Output

```text
John 50000
Alice 70000
Bob 60000
```

---

Print entire line

```bash
awk '{print $0}'
```

`$0` represents the **entire line**.

---

# 4. Built-in Variables (NR, NF)

## NR (Number of Records)
50000

70000

60000
Represents the current line number.

Example

```bash
awk '{print NR, $0}' employees.txt
```

Output

```text
1 John Developer 50000
2 Alice Manager 70000
3 Bob Engineer 60000
```

---

## NF (Number of Fields)

Displays the number of fields in the current record.

```bash
awk '{print NF}' employees.txt
```

Output

```text
3
3
3
```

---

Print last field

```bash
awk '{print $NF}' employees.txt
```

Output

```text
50000
70000
60000
```

---

Print first and last fields

```bash
awk '{print $1,$NF}'
```

---

### Other Useful Variables

| Variable | Description |
|----------|-------------|
| `$0` | Entire line |
| `$1` | First field |
| `$2` | Second field |
| `NR` | Current record number |
| `NF` | Number of fields |
| `FS` | Input field separator |
| `OFS` | Output field separator |

---

# 5. Printing Columns

Default separator is whitespace.

For CSV files:

```text
John,IT,50000
Alice,HR,70000
```

Specify delimiter:

```bash
awk -F "," '{print $1}' employees.csv
```

Output

```text
John
Alice
```

---

Print Name and Salary

```bash
awk -F "," '{print $1,$3}' employees.csv
```

---

Change output separator

```bash
awk -F "," 'BEGIN{OFS=" | "} {print $1,$2,$3}' employees.csv
```

Output

```text
John | IT | 50000
Alice | HR | 70000
```

---

# 6. Pattern Matching

Display lines matching a pattern.

```bash
awk '/root/' /etc/passwd
```

---

Display users using bash shell

```bash
awk '/bash/' /etc/passwd
```

---

Match by field

```bash
awk '$3 > 60000' employees.txt
```

---

Display managers

```bash
awk '$2=="Manager"' employees.txt
```

---

# 7. Conditions

Greater than

```bash
awk '$3 > 50000'
```

Less than

```bash
awk '$3 < 50000'
```

Equal

```bash
awk '$2=="Developer"'
```

Not equal

```bash
awk '$2!="Manager"'
```

AND

```bash
awk '$3>50000 && $2=="Manager"'
```

OR

```bash
awk '$2=="HR" || $2=="IT"'
```

---

# 8. Arithmetic Operations

Calculate totals

```bash
awk '{sum+=$3} END{print sum}'
```

---

Average

```bash
awk '{sum+=$3} END{print sum/NR}'
```

---

Multiply

```bash
awk '{print $1,$3*12}'
```

Annual salary from monthly salary.

---

Increment

```bash
awk '{$3=$3+5000; print}'
```

---

# 9. BEGIN and END Blocks

## BEGIN

Runs **before** reading the file.

```bash
awk 'BEGIN{print "Employee Report"}'
```

---

## END

Runs **after** processing the file.

```bash
awk 'END{print "Completed"}'
```

---

Example

```bash
awk '
BEGIN {print "Employees"}
{print $1}
END {print "Done"}
' employees.txt
```

Output

```text
Employees
John
Alice
Bob
Done
```

---

# 10. Common Options

| Option | Description |
|---------|-------------|
| `-F` | Input field separator |
| `-v` | Define variable |
| `-f` | Read awk program from file |
| `-W version` | Show version (implementation dependent) |

---

Examples

Custom delimiter

```bash
awk -F ":" '{print $1}' /etc/passwd
```

Variable

```bash
awk -v dept="IT" '$2==dept'
```

Script file

```bash
awk -f script.awk file.txt
```

---

# 11. Enterprise Use Cases

## Display Usernames

```bash
awk -F ":" '{print $1}' /etc/passwd
```

---

## Show UID

```bash
awk -F ":" '{print $1,$3}' /etc/passwd
```

---

## Calculate Disk Usage

```bash
df -h | awk '{print $5}'
```

---

## Parse Docker Output

```bash
docker ps | awk '{print $1,$2}'
```

---

## Find High CPU Processes

```bash
ps aux | awk '$3>50'
```

---

## Analyze Apache Logs

```bash
awk '{print $1}' access.log
```

---

## Sum File Sizes

```bash
ls -l | awk '{sum+=$5} END{print sum}'
```

---

## Extract IP Addresses

```bash
awk '{print $1}' access.log
```

---

# 12. Hands-on Labs

## Lab 1

Display usernames.

```bash
awk -F ":" '{print $1}' /etc/passwd
```

---

## Lab 2

Display UID.

```bash
awk -F ":" '{print $1,$3}' /etc/passwd
```

---

## Lab 3

Create employee file.

```text
John IT 50000
Alice HR 70000
Bob IT 60000
```

Print names.

```bash
awk '{print $1}' employees.txt
```

---

## Lab 4

Print salaries.

```bash
awk '{print $3}' employees.txt
```

---

## Lab 5

Print employees earning above 55000.

```bash
awk '$3>55000'
```

---

## Lab 6

Calculate total salary.

```bash
awk '{sum+=$3} END{print sum}'
```

---

## Lab 7

Display line numbers.

```bash
awk '{print NR,$0}'
```

---

## Lab 8

Display last field.

```bash
awk '{print $NF}'
```

---

## Lab 9

Print only IT employees.

```bash
awk '$2=="IT"'
```

---

# 13. Troubleshooting

## Wrong Columns

Check delimiter.

```bash
awk -F ","
```

---

## No Output

Verify field number.

Example

```bash
$5
```

may not exist.

---

## Incorrect Calculations

Ensure numeric field contains numbers.

---

## CSV Not Working

Specify delimiter.

```bash
awk -F ","
```

---

# 14. Interview Questions

### What is awk?

A text-processing tool used to extract, filter, manipulate, and report structured data.

---

### What does `$0` represent?

The **entire current line**.

---

### What is `$1`?

The **first field**.

---

### What is `NR`?

The current **record (line) number**.

---

### What is `NF`?

The number of fields in the current record.

---

### How do you specify a delimiter?

```bash
awk -F ":"
```

---

### Print usernames from `/etc/passwd`.

```bash
awk -F ":" '{print $1}' /etc/passwd
```

---

### Calculate total salary.

```bash
awk '{sum+=$3} END{print sum}'
```

---

### Difference between `cut` and `awk`?

| cut | awk |
|------|-----|
| Simple field extraction | Full text-processing language |
| Fixed fields | Conditions, variables, calculations |
| Faster for simple tasks | More powerful and flexible |

---

### What are BEGIN and END blocks?

- **BEGIN** executes before input is processed.
- **END** executes after all input has been processed.

---

# 15. Quick Revision

| Task | Command |
|------|----------|
| Print line | `$0` |
| First field | `$1` |
| Second field | `$2` |
| Last field | `$NF` |
| Line number | `NR` |
| Number of fields | `NF` |
| Field separator | `-F` |
| BEGIN block | `BEGIN {}` |
| END block | `END {}` |
| Sum values | `sum+=$3` |
| Print conditionally | `$3>50000` |

---

# Summary

- `awk` is one of the most powerful Linux text-processing tools.
- It can **extract fields, filter records, perform calculations, and generate reports**.
- It is extensively used for **log analysis**, **system monitoring**, **CSV processing**, and **automation**.
- Mastering `awk` is essential for Linux administration, DevOps, shell scripting, and RHCSA/RHCE interview preparation.