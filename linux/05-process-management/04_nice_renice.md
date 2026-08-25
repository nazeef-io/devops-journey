# Process Priorities with nice & renice

> **Objective:** Learn how Linux schedules CPU time using process priorities and how to control process priority with the `nice` and `renice` commands. These concepts are essential for Linux Administrators, DevOps Engineers, and SREs working in production environments.

---

# Table of Contents

1. What are Process Priorities?
2. Nice Values
3. nice Command
4. renice Command
5. Viewing Process Priorities
6. Enterprise Use Cases
7. Hands-on Labs
8. Troubleshooting
9. Interview Questions
10. Quick Revision

---

# 1. What are Process Priorities?

In Linux, multiple processes compete for CPU time. The **CPU Scheduler** decides which process runs first.

A **process priority** determines how much CPU attention a process receives.

- **Higher priority** → Process gets CPU sooner.
- **Lower priority** → Process waits longer.

Linux uses two related concepts:

- **Priority (PR)**
- **Nice Value (NI)**

> The scheduler considers the **nice value** when assigning CPU time to normal (non-real-time) processes.

---

## Example

Suppose three processes are running:

```text
Process A → Backup Script
Process B → Database Server
Process C → Nginx Web Server
```

The database and web server should receive CPU time before the backup script.

You can lower the backup script's priority using:

```bash
nice -n 10 backup.sh
```

---

# 2. Nice Values

The **nice value (NI)** controls the scheduling priority of a process.

Range:

```text
-20  ---------------------- 19
Highest Priority      Lowest Priority
```

| Nice Value | Meaning |
|------------|---------|
| -20 | Highest priority |
| -10 | High priority |
| 0 | Default priority |
| 10 | Lower priority |
| 19 | Lowest priority |

---

## Important Notes

- Default nice value is **0**.
- **Lower nice value = Higher priority.**
- **Higher nice value = Lower priority.**
- Only the **root** user can assign **negative nice values** (increase priority).

---

## Visual Representation

```text
Priority

High
 ^
 |
 |-20
 |-10
 |  0 (Default)
 | 10
 | 19
 |
 +--------------------> Low
```

---

# 3. nice Command

The `nice` command starts a **new process** with a specified nice value.

## Syntax

```bash
nice -n NICE_VALUE command
```

---

### Start a Process with Default Priority

```bash
nice sleep 300
```

Uses the default nice value (usually `0`).

---

### Start a Process with Lower Priority

```bash
nice -n 10 sleep 300
```

The process will receive less CPU preference.

---

### Start a Process with Lowest Priority

```bash
nice -n 19 sleep 300
```

---

### Start a Process with Higher Priority (Root Only)

```bash
sudo nice -n -10 sleep 300
```

---

### Verify

```bash
ps -o pid,ni,cmd
```

---

# 4. renice Command

`renice` changes the **nice value of an already running process**.

---

## Syntax

```bash
renice NICE_VALUE PID
```

---

### Example

Start a process:

```bash
sleep 500 &
```

Find the PID:

```bash
pgrep sleep
```

Change its nice value:

```bash
renice 10 -p PID
```

---

### Increase Priority (Root Only)

```bash
sudo renice -5 -p PID
```

---

### Change Multiple Processes

```bash
renice 15 -p 1234 2345 3456
```

---

### Change All Processes of a User

```bash
sudo renice 10 -u john
```

---

# 5. Viewing Process Priorities

## Using ps

Display priority and nice value:

```bash
ps -eo pid,user,pri,ni,cmd
```

Example:

```text
PID USER PRI NI CMD
101 root 20 0 sshd
220 john 20 5 java
350 john 20 10 backup.sh
```

---

## Using top

Run:

```bash
top
```

Look for columns:

```text
PR
NI
```

Example:

```text
PID USER PR NI COMMAND
101 root 20 0 sshd
220 john 20 10 java
```

---

## Using htop

Run:

```bash
htop
```

The **PR** and **NI** columns show process priority and nice value.

---

## Check a Specific Process

```bash
ps -o pid,pri,ni,cmd -p PID
```

---

# 6. Enterprise Use Cases

## Lower Backup Priority

Run nightly backups without affecting production services:

```bash
nice -n 15 rsync -av /data /backup
```

---

## Reduce Priority of Compression Jobs

```bash
nice -n 19 tar -czf backup.tar.gz /var/log
```

---

## Increase Priority of Database (Root Only)

```bash
sudo renice -5 -p PID
```

---

## Adjust Jenkins Build Priority

```bash
renice 10 -p PID
```

---

## Run Long Scripts with Low Priority

```bash
nice -n 15 ./cleanup.sh
```

---

## Monitor Priority

```bash
top
```

or

```bash
ps -eo pid,pri,ni,cmd
```

---

# 7. Hands-on Labs

## Lab 1

Start a process.

```bash
sleep 300 &
```

---

## Lab 2

Find its PID.

```bash
pgrep sleep
```

---

## Lab 3

View its priority.

```bash
ps -o pid,pri,ni,cmd -p PID
```

---

## Lab 4

Start a process with nice value **10**.

```bash
nice -n 10 sleep 300
```

---

## Lab 5

Start another process with nice value **19**.

```bash
nice -n 19 sleep 300
```

---

## Lab 6

Change an existing process to nice value **5**.

```bash
renice 5 -p PID
```

---

## Lab 7

View priority in `top`.

```bash
top
```

Check:

```text
PR
NI
```

---

## Lab 8

View priority in `htop`.

```bash
htop
```

---

## Lab 9

Compare processes with different nice values.

```bash
ps -eo pid,pri,ni,cmd
```

Observe the **NI** column.

---

# 8. Troubleshooting

## Permission Denied

Increasing priority (negative nice values) requires root.

Example:

```bash
sudo renice -5 -p PID
```

---

## Process Not Found

Verify PID:

```bash
ps -p PID
```

---

## Priority Not Changed

Check:

- Correct PID
- Required permissions
- Process is still running

---

## View Current Nice Value

```bash
ps -o pid,ni,cmd
```

---

# 9. Interview Questions

### What is a process priority?

It determines how the Linux scheduler allocates CPU time among processes.

---

### What is a nice value?

A value ranging from **-20** to **19** that influences the scheduling priority of a process.

---

### What is the default nice value?

```text
0
```

---

### Which nice value has the highest priority?

```text
-20
```

---

### Which nice value has the lowest priority?

```text
19
```

---

### What does the `nice` command do?

Starts a **new process** with a specified nice value.

Example:

```bash
nice -n 10 command
```

---

### What does the `renice` command do?

Changes the nice value of an **already running process**.

Example:

```bash
renice 10 -p PID
```

---

### Can a normal user assign a negative nice value?

No. Only the **root** user can assign negative nice values (increase priority).

---

### How do you view process priorities?

```bash
ps -eo pid,pri,ni,cmd
```

or

```bash
top
```

or

```bash
htop
```

---

### Difference between `nice` and `renice`?

| nice | renice |
|------|---------|
| Starts a new process with a specified nice value | Changes the nice value of an existing process |
| Used before the process starts | Used after the process is already running |

---

# 10. Quick Revision

| Task | Command |
|------|----------|
| Start process with default priority | `nice command` |
| Start process with NI 10 | `nice -n 10 command` |
| Start process with NI 19 | `nice -n 19 command` |
| Change running process priority | `renice 10 -p PID` |
| Increase priority (root) | `sudo renice -5 -p PID` |
| View priorities | `ps -eo pid,pri,ni,cmd` |
| Monitor priorities | `top` |
| Interactive monitoring | `htop` |

---

# Summary

- Linux uses **process priorities** to determine CPU scheduling order.
- The **nice value** ranges from **-20 (highest priority)** to **19 (lowest priority)**.
- Use **`nice`** to start a new process with a specific priority.
- Use **`renice`** to change the priority of a running process.
- Proper use of priorities ensures critical services remain responsive while background jobs consume fewer CPU resources.
- Understanding `nice` and `renice` is an important skill for Linux administration, DevOps, performance tuning, and RHCSA/RHCE interview preparation.