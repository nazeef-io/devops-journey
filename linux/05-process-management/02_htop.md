# top & htop Commands

> **Objective:** Learn how to monitor system performance in real time using **top** and **htop**. These tools are essential for Linux Administrators, DevOps Engineers, and SREs to identify CPU, memory, and process-related issues.

---

# Table of Contents

1. What is top?
2. Understanding the top Interface
3. CPU & Memory Monitoring
4. Process Sorting
5. Killing Processes from top
6. Installing & Using htop
7. top vs htop
8. Enterprise Use Cases
9. Hands-on Labs
10. Troubleshooting
11. Interview Questions
12. Quick Revision

---

# 1. What is top?

`top` is a real-time Linux system monitoring tool.

It displays:

- Running processes
- CPU usage
- Memory usage
- Load average
- Process IDs
- Running time
- User information

Unlike `ps`, which shows a snapshot, `top` continuously updates the screen.

---

## Why use top?

It helps identify:

- High CPU usage
- High memory usage
- Hung processes
- System performance issues

Launch top:

```bash
top
```

Exit:

```
q
```

---

# 2. Understanding the top Interface

Example:

```text
top - 10:30:01 up 5 days, 2 users, load average: 0.10,0.20,0.30

Tasks: 210 total, 1 running, 209 sleeping

%Cpu(s): 5 us, 2 sy, 92 id

MiB Mem : 7980 total, 2200 used, 5200 free

PID USER PR NI VIRT RES SHR S %CPU %MEM TIME+ COMMAND
```

---

## Header Information

### Current Time

```text
10:30:01
```

---

### Uptime

```text
up 5 days
```

---

### Logged-in Users

```text
2 users
```

---

### Load Average

```text
0.10 0.20 0.30
```

Represents system load over:

- 1 minute
- 5 minutes
- 15 minutes

A lower load average generally indicates the CPU has more idle capacity, but the interpretation depends on the number of CPU cores.

---

## Tasks

Shows process counts.

Example:

```text
210 total

1 running

209 sleeping
```

---

## CPU Usage

Example:

```text
%Cpu(s)

us
sy
ni
id
wa
hi
si
st
```

Meaning:

| Field | Description |
|--------|-------------|
| us | User CPU time |
| sy | Kernel (system) CPU time |
| ni | Nice processes |
| id | Idle CPU |
| wa | Waiting for I/O |
| hi | Hardware interrupts |
| si | Software interrupts |
| st | Stolen CPU (virtual machines) |

---

## Memory

Example:

```text
7980 MB total

2200 used

5200 free
```

---

## Process Table

Important columns:

| Column | Meaning |
|----------|----------|
| PID | Process ID |
| USER | Owner |
| PR | Priority |
| NI | Nice value |
| VIRT | Virtual memory |
| RES | Resident memory |
| SHR | Shared memory |
| S | State |
| %CPU | CPU usage |
| %MEM | Memory usage |
| TIME+ | CPU time consumed |
| COMMAND | Process name |

---

# 3. CPU & Memory Monitoring

## Monitor CPU Usage

Launch:

```bash
top
```

Look at:

```text
%CPU
```

High values indicate CPU-intensive processes.

---

## Monitor Memory

Look at:

```text
%MEM
```

---

## Display Memory Information

```bash
free -h
```

---

## Check Load Average

```bash
uptime
```

---

## Check CPU Information

```bash
lscpu
```

---

# 4. Process Sorting

Inside `top`:

## Sort by CPU

Press:

```
P
```

---

## Sort by Memory

Press:

```
M
```

---

## Sort by Running Time

Press:

```
T
```

---

## Sort by PID

Press:

```
N
```

---

## Search for Process

Press:

```
L
```

Type process name.

---

# 5. Killing Processes from top

Inside `top`

Press:

```
k
```

---

Enter:

```text
PID
```

Example:

```
2456
```

---

Then choose signal.

Default:

```text
15
```

(SIGTERM)

Force kill:

```text
9
```

(SIGKILL)

---

# Common Signals

| Signal | Meaning |
|----------|----------|
| 15 | SIGTERM (Graceful termination) |
| 9 | SIGKILL (Force kill) |
| 1 | SIGHUP (Reload configuration) |

---

# 6. Installing & Using htop

`htop` is an enhanced version of `top`.

Advantages:

- Colorful interface
- Mouse support
- Easier navigation
- Better process management
- Process tree view

---

## Install on RHEL/CentOS

```bash
sudo dnf install htop
```

---

## Install on Ubuntu

```bash
sudo apt install htop
```

---

Run:

```bash
htop
```

Exit:

```
F10
```

or

```
q
```

---

## Useful Shortcut Keys

| Key | Action |
|------|---------|
| F3 | Search |
| F4 | Filter |
| F5 | Tree View |
| F6 | Sort |
| F7 | Decrease Priority |
| F8 | Increase Priority |
| F9 | Kill Process |
| F10 | Quit |

---

# 7. top vs htop

| Feature | top | htop |
|----------|-----|------|
| Installed by default | ✅ | ❌ (Usually installed separately) |
| Real-time monitoring | ✅ | ✅ |
| Color interface | ❌ | ✅ |
| Mouse support | ❌ | ✅ |
| Tree View | ❌ | ✅ |
| Easy sorting | Limited | Excellent |
| Interactive process management | Basic | Advanced |
| User-friendly | Moderate | Excellent |

---

# 8. Enterprise Use Cases

## Find High CPU Process

```bash
top
```

Sort:

```
P
```

---

## Find High Memory Usage

```
M
```

---

## Monitor Java Application

```bash
top
```

Search:

```
L
```

```
java
```

---

## Kill Hung Process

```
k
```

---

## Monitor Database Server

```bash
top
```

Watch:

- MySQL
- PostgreSQL

---

## Monitor Jenkins

```bash
top
```

Find:

```
java
```

---

## Monitor Docker Host

```bash
top
```

Look for:

```
dockerd
```

---

## View Process Tree

```bash
htop
```

Press:

```
F5
```

---

# 9. Hands-on Labs

## Lab 1

Start `top`.

```bash
top
```

---

## Lab 2

Sort by CPU.

Press:

```
P
```

---

## Lab 3

Sort by memory.

Press:

```
M
```

---

## Lab 4

Find highest CPU process.

```bash
top
```

---

## Lab 5

Search for SSH process.

Press:

```
L
```

Type:

```
sshd
```

---

## Lab 6

Kill a process.

Press:

```
k
```

Enter PID.

---

## Lab 7

Install `htop`.

RHEL:

```bash
sudo dnf install htop
```

Ubuntu:

```bash
sudo apt install htop
```

---

## Lab 8

Open `htop`.

```bash
htop
```

---

## Lab 9

View process tree.

Press:

```
F5
```

---

# 10. Troubleshooting

## top Command Not Found

Install package:

```bash
sudo dnf install procps-ng
```

Ubuntu:

```bash
sudo apt install procps
```

---

## htop Not Found

Install:

```bash
sudo dnf install htop
```

---

## High CPU Usage

Sort:

```
P
```

Identify the process.

---

## High Memory Usage

Sort:

```
M
```

Check `%MEM`.

---

## Process Cannot Be Killed

Use:

```bash
kill -9 PID
```

Use `SIGKILL` only if the process does not terminate gracefully with `SIGTERM`.

---

# 11. Interview Questions

### What is `top`?

A real-time Linux system monitoring tool that displays CPU, memory, and running processes.

---

### Difference between `ps` and `top`?

| ps | top |
|----|-----|
| Snapshot | Real-time |
| Static output | Continuously updates |
| Used in scripts | Used for monitoring |

---

### How do you sort by CPU?

Press:

```
P
```

---

### Sort by memory?

Press:

```
M
```

---

### Kill a process from `top`.

Press:

```
k
```

---

### What is `htop`?

An enhanced, interactive version of `top`.

---

### Difference between `top` and `htop`?

- `top` is installed by default on most Linux distributions and provides basic real-time monitoring.
- `htop` offers a color interface, mouse support, tree view, easier sorting, and more interactive process management.

---

### What does Load Average indicate?

The average number of runnable or waiting tasks over the last:

- 1 minute
- 5 minutes
- 15 minutes

---

### What does `%CPU` represent?

The percentage of CPU time currently being used by a process.

---

### What does `%MEM` represent?

The percentage of physical memory (RAM) being used by a process.

---

# 12. Quick Revision

| Task | Command / Key |
|------|---------------|
| Start monitoring | `top` |
| Open htop | `htop` |
| Quit | `q` / `F10` |
| Sort CPU | `P` |
| Sort Memory | `M` |
| Sort Time | `T` |
| Sort PID | `N` |
| Search | `L` (`top`) / `F3` (`htop`) |
| Kill Process | `k` (`top`) / `F9` (`htop`) |
| Tree View | `F5` (`htop`) |

---

# Summary

- **top** provides real-time monitoring of CPU, memory, processes, and system load.
- **htop** is a more user-friendly alternative with color output, mouse support, and interactive features.
- These tools are essential for identifying **performance bottlenecks**, **resource-intensive processes**, and **system health issues**.
- Mastering `top` and `htop` is a key skill for Linux administration, DevOps, production troubleshooting, and RHCSA/RHCE interview preparation.