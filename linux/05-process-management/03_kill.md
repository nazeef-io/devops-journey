# Process Management with kill, killall, pkill & pgrep

> **Objective:** Learn how to find and terminate processes safely in Linux using `kill`, `killall`, `pkill`, and `pgrep`. Understanding Linux signals is essential for system administration, DevOps, and troubleshooting production servers.

---

# Table of Contents

1. What are Signals?
2. Common Linux Signals
3. kill Command
4. killall Command
5. pkill Command
6. pgrep Command
7. Graceful vs Forceful Termination
8. Enterprise Use Cases
9. Hands-on Labs
10. Troubleshooting
11. Interview Questions
12. Quick Revision

---

# 1. What are Signals?

A **signal** is a software interrupt sent to a process to notify it that an event has occurred or to request that it perform a specific action.

Signals are commonly used to:

- Stop a process
- Restart a service
- Reload configuration
- Pause or resume execution
- Notify applications of events

---

## How Signals Work

Example:

```
Administrator
      │
      ▼
 kill -15 2456
      │
      ▼
 Linux Kernel
      │
      ▼
 Process (PID 2456)
```

The kernel delivers the signal to the target process.

---

# 2. Common Linux Signals

| Signal | Number | Description |
|----------|--------|-------------|
| SIGTERM | 15 | Gracefully terminate a process |
| SIGKILL | 9 | Forcefully kill a process |
| SIGHUP | 1 | Reload configuration or restart session |
| SIGINT | 2 | Interrupt (Ctrl + C) |
| SIGSTOP | 19 | Pause a process (cannot be ignored) |
| SIGCONT | 18 | Resume a paused process |
| SIGQUIT | 3 | Quit and generate a core dump |

---

## View All Signals

```bash
kill -l
```

Example output:

```text
1) SIGHUP
2) SIGINT
3) SIGQUIT
9) SIGKILL
15) SIGTERM
18) SIGCONT
19) SIGSTOP
```

---

## SIGTERM (15)

Requests a process to terminate **gracefully**.

```bash
kill -15 PID
```

or

```bash
kill PID
```

(Default signal is SIGTERM.)

The process gets a chance to:

- Save data
- Close files
- Release resources
- Exit cleanly

---

## SIGKILL (9)

Immediately stops a process.

```bash
kill -9 PID
```

The process **cannot**:

- Ignore the signal
- Handle the signal
- Save data before exiting

Use only if SIGTERM fails.

---

## SIGHUP (1)

Traditionally indicated that a terminal session ended.

Today, many daemons interpret it as a request to **reload their configuration**.

Example:

```bash
kill -HUP PID
```

Commonly used with:

- Nginx
- Apache
- SSH
- Syslog

---

## SIGINT (2)

Generated when you press:

```
Ctrl + C
```

Stops the foreground process gracefully.

---

## SIGSTOP & SIGCONT

Pause a process:

```bash
kill -STOP PID
```

Resume it:

```bash
kill -CONT PID
```

---

# 3. kill Command

The `kill` command sends a signal to a process using its **PID**.

---

## Syntax

```bash
kill [signal] PID
```

---

Terminate a process gracefully:

```bash
kill 2456
```

---

Specify a signal:

```bash
kill -15 2456
```

---

Force termination:

```bash
kill -9 2456
```

---

Kill multiple processes:

```bash
kill 1234 2345 3456
```

---

# 4. killall Command

`killall` sends a signal to **all processes with the same name**.

---

## Syntax

```bash
killall process_name
```

---

Example:

```bash
killall firefox
```

Stops every Firefox process owned by the user (or all matching processes if run with sufficient privileges).

---

Force kill:

```bash
killall -9 firefox
```

---

Reload configuration:

```bash
killall -HUP nginx
```

---

# 5. pkill Command

`pkill` kills processes **by matching their name or other attributes**.

---

## Syntax

```bash
pkill process_name
```

---

Example:

```bash
pkill nginx
```

---

Kill by user:

```bash
pkill -u john
```

---

Kill by pattern:

```bash
pkill java
```

---

Force kill:

```bash
pkill -9 java
```

---

# 6. pgrep Command

`pgrep` searches for running processes.

Unlike `ps`, it prints **only matching PIDs** (or optionally names).

---

Find nginx:

```bash
pgrep nginx
```

Output:

```text
1023
1024
```

---

Display PID and process name:

```bash
pgrep -l nginx
```

Output:

```text
1023 nginx
1024 nginx
```

---

Find processes by user:

```bash
pgrep -u root
```

---

Use `pgrep` with `kill`:

```bash
kill $(pgrep nginx)
```

---

# 7. Graceful vs Forceful Termination

## Graceful Termination

Signal:

```text
SIGTERM (15)
```

Advantages:

- Saves open files
- Releases resources
- Closes network connections
- Prevents data corruption

Command:

```bash
kill PID
```

---

## Forceful Termination

Signal:

```text
SIGKILL (9)
```

Advantages:

- Immediately stops a process

Disadvantages:

- Unsaved work is lost
- Files may become inconsistent
- Resources are not released cleanly

Command:

```bash
kill -9 PID
```

---

## Best Practice

1. Try:

```bash
kill PID
```

2. Wait a few seconds.

3. If the process does not exit:

```bash
kill -9 PID
```

---

# 8. Enterprise Use Cases

## Stop a Hung Java Application

```bash
pkill java
```

---

## Restart Nginx Configuration

```bash
kill -HUP $(pgrep nginx)
```

---

## Stop All Firefox Processes

```bash
killall firefox
```

---

## Find Jenkins PID

```bash
pgrep -l java
```

---

## Kill High CPU Process

```bash
kill PID
```

---

## Force Stop a Stuck Process

```bash
kill -9 PID
```

---

## Stop All Processes of a User

```bash
pkill -u john
```

---

## Find Apache Processes

```bash
pgrep httpd
```

---

# 9. Hands-on Labs

## Lab 1

Start a background process.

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

Display the process.

```bash
ps -ef | grep sleep
```

---

## Lab 4

Terminate gracefully.

```bash
kill PID
```

---

## Lab 5

Start another process.

```bash
sleep 300 &
```

---

## Lab 6

Force terminate.

```bash
kill -9 PID
```

---

## Lab 7

Start multiple sleep processes.

```bash
sleep 500 &
sleep 500 &
sleep 500 &
```

Terminate them:

```bash
killall sleep
```

---

## Lab 8

Kill by process name.

```bash
pkill sleep
```

---

## Lab 9

Pause and resume a process.

Pause:

```bash
kill -STOP PID
```

Resume:

```bash
kill -CONT PID
```

---

# 10. Troubleshooting

## Operation Not Permitted

You do not own the process.

Use:

```bash
sudo kill PID
```

---

## No Such Process

The PID no longer exists.

Verify:

```bash
ps -p PID
```

---

## Process Won't Stop

Try:

```bash
kill PID
```

Wait a few seconds.

If necessary:

```bash
kill -9 PID
```

---

## Wrong Process Name

Verify:

```bash
pgrep process_name
```

---

# 11. Interview Questions

### What is a signal?

A software interrupt sent to a process to notify it of an event or request an action.

---

### What is the difference between SIGTERM and SIGKILL?

| SIGTERM | SIGKILL |
|----------|----------|
| Signal 15 | Signal 9 |
| Graceful termination | Immediate termination |
| Process can clean up resources | Process cannot handle or ignore the signal |
| Preferred first option | Use only if SIGTERM fails |

---

### What is SIGHUP used for?

To request that many daemon processes reload their configuration without stopping.

---

### How do you terminate a process gracefully?

```bash
kill PID
```

or

```bash
kill -15 PID
```

---

### How do you force kill a process?

```bash
kill -9 PID
```

---

### Difference between `kill` and `killall`?

| kill | killall |
|------|----------|
| Uses PID | Uses process name |
| One or more specific processes | All matching process names |

---

### Difference between `pkill` and `killall`?

- `killall` targets processes by **exact process name**.
- `pkill` matches process names and can also filter by attributes such as user, terminal, or parent process.

---

### What does `pgrep` do?

Searches for running processes and prints their PIDs (or names with `-l`).

---

### How do you display all Linux signals?

```bash
kill -l
```

---

# 12. Quick Revision

| Task | Command |
|------|----------|
| List signals | `kill -l` |
| Graceful terminate | `kill PID` |
| Force kill | `kill -9 PID` |
| Reload configuration | `kill -HUP PID` |
| Kill by name | `killall process` |
| Kill by pattern | `pkill process` |
| Find PID | `pgrep process` |
| Find PID and name | `pgrep -l process` |
| Pause process | `kill -STOP PID` |
| Resume process | `kill -CONT PID` |

---

# Summary

- Linux uses **signals** to communicate with running processes.
- **SIGTERM (15)** should be the first choice because it allows applications to exit cleanly.
- **SIGKILL (9)** should only be used when a process cannot be terminated gracefully.
- `kill`, `killall`, `pkill`, and `pgrep` are essential tools for process management and troubleshooting in Linux.
- Mastering these commands is critical for Linux administration, DevOps, production support, and RHCSA/RHCE interview preparation.