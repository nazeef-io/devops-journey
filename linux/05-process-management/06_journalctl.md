# journalctl - System Log Management

> **Objective:** Learn how to use `journalctl` to view, filter, and troubleshoot logs managed by **systemd-journald**. `journalctl` is one of the most important tools for Linux Administrators, DevOps Engineers, and SREs when diagnosing system and service issues.

---

# Table of Contents

1. What is journalctl?
2. Viewing Logs
3. Filtering by Service
4. Filtering by Time
5. Filtering by Priority
6. Following Live Logs
7. Boot Logs
8. Persistent Journals
9. Enterprise Use Cases
10. Hands-on Labs
11. Troubleshooting
12. Interview Questions
13. Quick Revision

---

# 1. What is journalctl?

## Introduction

`journalctl` is a command-line utility used to view logs collected by **systemd-journald**.

Unlike traditional log files stored in `/var/log`, **systemd-journald** collects logs from:

- Linux Kernel
- System Services
- Applications
- Boot Process
- User Processes
- System Messages

---

## Log Flow

```text
Applications
      │
Services (sshd, nginx)
      │
Linux Kernel
      │
      ▼
systemd-journald
      │
      ▼
 journalctl
```

---

## Advantages of journalctl

- Centralized logging
- Powerful filtering
- Search by service
- Search by time
- Search by priority
- View previous boot logs
- Follow logs in real time

---

# 2. Viewing Logs

## View All Logs

```bash
journalctl
```

Displays all system logs.

---

## View Recent Logs

```bash
journalctl -n 20
```

Shows the last **20 log entries**.

---

## View Last 100 Logs

```bash
journalctl -n 100
```

---

## Disable Pager

```bash
journalctl --no-pager
```

---

## Reverse Order (Newest First)

```bash
journalctl -r
```

---

# 3. Filtering by Service

Logs can be filtered by **systemd unit**.

Syntax:

```bash
journalctl -u SERVICE
```

---

## SSH Logs

```bash
journalctl -u sshd
```

Ubuntu:

```bash
journalctl -u ssh
```

---

## Nginx Logs

```bash
journalctl -u nginx
```

---

## Docker Logs

```bash
journalctl -u docker
```

---

## Jenkins Logs

```bash
journalctl -u jenkins
```

---

## View Last 20 Entries for a Service

```bash
journalctl -u nginx -n 20
```

---

# 4. Filtering by Time

## Logs Since Today

```bash
journalctl --since today
```

---

## Since Yesterday

```bash
journalctl --since yesterday
```

---

## Since One Hour Ago

```bash
journalctl --since "1 hour ago"
```

---

## Between Two Times

```bash
journalctl --since "2025-07-20 10:00:00" \
           --until "2025-07-20 12:00:00"
```

---

## Last Boot Until Now

```bash
journalctl -b
```

---

# 5. Filtering by Priority

Linux logs have different severity levels.

| Priority | Level | Description |
|----------|------|-------------|
| 0 | emerg | System unusable |
| 1 | alert | Immediate action required |
| 2 | crit | Critical condition |
| 3 | err | Error messages |
| 4 | warning | Warning |
| 5 | notice | Normal but significant |
| 6 | info | Informational |
| 7 | debug | Debug messages |

---

## Show Errors Only

```bash
journalctl -p err
```

---

## Warnings and Above

```bash
journalctl -p warning
```

---

## Critical Logs

```bash
journalctl -p crit
```

---

## Emergency Logs

```bash
journalctl -p emerg
```

---

# 6. Following Live Logs

Similar to:

```bash
tail -f
```

Use:

```bash
journalctl -f
```

Logs appear in real time.

---

## Follow Service Logs

```bash
journalctl -fu nginx
```

Useful while restarting services.

---

## Example

Terminal 1:

```bash
journalctl -fu sshd
```

Terminal 2:

```bash
sudo systemctl restart sshd
```

Observe new logs immediately.

---

# 7. Boot Logs

View logs from the current boot:

```bash
journalctl -b
```

---

## Previous Boot

```bash
journalctl -b -1
```

---

## Two Boots Ago

```bash
journalctl -b -2
```

---

## List Available Boots

```bash
journalctl --list-boots
```

Example:

```text
-2
-1
0
```

---

# 8. Persistent Journals

By default, some systems store logs only in memory.

To keep logs after reboot, enable persistent storage.

---

## Create Journal Directory

```bash
sudo mkdir -p /var/log/journal
```

---

## Restart journald

```bash
sudo systemctl restart systemd-journald
```

---

## Verify Storage

```bash
journalctl --disk-usage
```

Example:

```text
Archived and active journals take up 120 MB.
```

---

## Vacuum Old Logs

Delete logs older than 7 days:

```bash
sudo journalctl --vacuum-time=7d
```

Limit log size:

```bash
sudo journalctl --vacuum-size=500M
```

---

# 9. Enterprise Use Cases

## Check SSH Login Failures

```bash
journalctl -u sshd
```

---

## Diagnose Nginx Startup Problems

```bash
journalctl -u nginx
```

---

## View Docker Logs

```bash
journalctl -u docker
```

---

## Investigate Boot Failure

```bash
journalctl -b -1
```

---

## Monitor Live Logs During Deployment

```bash
journalctl -fu nginx
```

---

## View Critical Errors

```bash
journalctl -p err
```

---

## Check Jenkins Logs

```bash
journalctl -u jenkins
```

---

## Check Firewalld Logs

```bash
journalctl -u firewalld
```

---

# 10. Hands-on Labs

## Lab 1

View all logs.

```bash
journalctl
```

---

## Lab 2

Display the last 20 logs.

```bash
journalctl -n 20
```

---

## Lab 3

View SSH logs.

```bash
journalctl -u sshd
```

---

## Lab 4

Display logs since today.

```bash
journalctl --since today
```

---

## Lab 5

Display only errors.

```bash
journalctl -p err
```

---

## Lab 6

Follow live logs.

```bash
journalctl -f
```

---

## Lab 7

Restart SSH while watching logs.

Terminal 1:

```bash
journalctl -fu sshd
```

Terminal 2:

```bash
sudo systemctl restart sshd
```

---

## Lab 8

Display previous boot logs.

```bash
journalctl -b -1
```

---

## Lab 9

Check journal disk usage.

```bash
journalctl --disk-usage
```

---

# 11. Troubleshooting

## No Logs Available

Check journal service:

```bash
systemctl status systemd-journald
```

---

## Permission Denied

View system logs:

```bash
sudo journalctl
```

---

## Service Logs Missing

Verify service name:

```bash
systemctl list-units --type=service
```

---

## Logs Lost After Reboot

Enable persistent journals:

```bash
sudo mkdir -p /var/log/journal
sudo systemctl restart systemd-journald
```

---

## Journal Consumes Too Much Disk Space

Check usage:

```bash
journalctl --disk-usage
```

Reduce size:

```bash
sudo journalctl --vacuum-size=500M
```

---

# 12. Interview Questions

### What is `journalctl`?

`journalctl` is a command-line utility used to view logs collected by **systemd-journald**.

---

### Which service stores journal logs?

```text
systemd-journald
```

---

### View all logs.

```bash
journalctl
```

---

### View logs for nginx.

```bash
journalctl -u nginx
```

---

### View logs since today.

```bash
journalctl --since today
```

---

### Show only error messages.

```bash
journalctl -p err
```

---

### Follow logs in real time.

```bash
journalctl -f
```

---

### View current boot logs.

```bash
journalctl -b
```

---

### View previous boot logs.

```bash
journalctl -b -1
```

---

### Difference between `journalctl` and traditional log files?

| journalctl | Traditional Logs |
|------------|------------------|
| Managed by systemd-journald | Stored in `/var/log` |
| Powerful filtering by service, time, and priority | Usually viewed with `cat`, `less`, `grep`, or `tail` |
| Structured metadata | Plain text files |

---

### How do you make journal logs persistent?

```bash
sudo mkdir -p /var/log/journal
sudo systemctl restart systemd-journald
```

---

# 13. Quick Revision

| Task | Command |
|------|----------|
| View all logs | `journalctl` |
| Last 20 logs | `journalctl -n 20` |
| Newest first | `journalctl -r` |
| Service logs | `journalctl -u SERVICE` |
| Since today | `journalctl --since today` |
| Between times | `journalctl --since "TIME" --until "TIME"` |
| Error logs | `journalctl -p err` |
| Warning logs | `journalctl -p warning` |
| Follow logs | `journalctl -f` |
| Follow service logs | `journalctl -fu SERVICE` |
| Current boot | `journalctl -b` |
| Previous boot | `journalctl -b -1` |
| List boots | `journalctl --list-boots` |
| Disk usage | `journalctl --disk-usage` |
| Vacuum logs | `journalctl --vacuum-time=7d` |

---

# Summary

- `journalctl` is the primary tool for viewing logs managed by **systemd-journald**.
- It allows filtering logs by **service**, **time**, **priority**, and **boot session**, making troubleshooting much faster than searching through multiple log files.
- Features like **live log monitoring**, **persistent journals**, and **boot log analysis** make it indispensable for Linux administrators and DevOps engineers.
- Mastering `journalctl` is essential for production troubleshooting, system monitoring, and RHCSA/RHCE interview preparation.