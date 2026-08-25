# systemctl & systemd

> **Objective:** Learn how Linux manages services using **systemd** and the **systemctl** command. Mastering `systemctl` is essential for Linux Administrators, DevOps Engineers, SREs, and RHCSA/RHCE certification.

---

# Table of Contents

1. What is systemd?
2. systemctl Basics
3. Start, Stop & Restart Services
4. Enable & Disable Services
5. Service Status
6. Reload vs Restart
7. Targets
8. Dependencies
9. Enterprise Use Cases
10. Hands-on Labs
11. Troubleshooting
12. Interview Questions
13. Quick Revision

---

# 1. What is systemd?

## Introduction

**systemd** is the default **init system** and **service manager** used in most modern Linux distributions such as:

- RHEL
- CentOS
- Rocky Linux
- AlmaLinux
- Fedora
- Ubuntu
- Debian

It is the **first userspace process** started by the Linux kernel.

Its Process ID (PID) is always:

```text
PID = 1
```

Verify:

```bash
ps -p 1
```

Example:

```text
PID TTY      TIME CMD
1   ?        00:00 systemd
```

---

## Responsibilities of systemd

systemd is responsible for:

- Booting the operating system
- Starting system services
- Managing background daemons
- Managing targets (runlevels)
- Managing logs (journalctl)
- Handling dependencies
- Mounting file systems
- Starting network services

---

## systemd Architecture

```text
Linux Kernel
      │
      ▼
   systemd (PID 1)
      │
 ┌────┼────┐
 │    │    │
 ▼    ▼    ▼
sshd nginx docker
```

Every service is controlled by systemd.

---

# 2. systemctl Basics

`systemctl` is the command-line tool used to interact with **systemd**.

Syntax:

```bash
systemctl [COMMAND] [SERVICE]
```

Example:

```bash
systemctl status sshd
```

---

## Common Commands

| Command | Description |
|----------|-------------|
| `status` | Display service status |
| `start` | Start a service |
| `stop` | Stop a service |
| `restart` | Restart a service |
| `reload` | Reload configuration |
| `enable` | Start service at boot |
| `disable` | Prevent service from starting at boot |
| `is-active` | Check if running |
| `is-enabled` | Check boot status |
| `list-units` | Show active units |
| `list-unit-files` | Show installed unit files |

---

# 3. Start, Stop & Restart Services

## Start a Service

```bash
sudo systemctl start nginx
```

---

## Stop a Service

```bash
sudo systemctl stop nginx
```

---

## Restart a Service

```bash
sudo systemctl restart nginx
```

---

## Reload a Service

```bash
sudo systemctl reload nginx
```

---

## Reload or Restart

If reload isn't supported:

```bash
sudo systemctl reload-or-restart nginx
```

---

# 4. Enable & Disable Services

## Enable at Boot

```bash
sudo systemctl enable nginx
```

Creates symbolic links so the service starts automatically during boot.

---

## Disable at Boot

```bash
sudo systemctl disable nginx
```

---

## Enable and Start

```bash
sudo systemctl enable --now nginx
```

---

## Disable and Stop

```bash
sudo systemctl disable --now nginx
```

---

## Check Boot Status

```bash
systemctl is-enabled nginx
```

Example:

```text
enabled
```

---

# 5. Service Status

View detailed service information:

```bash
systemctl status nginx
```

Example:

```text
● nginx.service

Loaded: loaded

Active: active (running)

Main PID: 1350

Tasks: 3

Memory: 8M
```

---

## Check if Running

```bash
systemctl is-active nginx
```

Output:

```text
active
```

Possible states:

```text
active

inactive

failed

activating

deactivating
```

---

## List Running Services

```bash
systemctl list-units --type=service
```

---

## List Failed Services

```bash
systemctl --failed
```

---

# 6. Reload vs Restart

## Reload

Reloads the configuration **without stopping the service**.

```bash
systemctl reload nginx
```

Used after modifying configuration files.

Advantages:

- No downtime
- Existing connections remain active
- Faster

---

## Restart

Stops the service completely and starts it again.

```bash
systemctl restart nginx
```

Advantages:

- Applies all changes
- Starts with a clean state

Disadvantages:

- Brief service interruption

---

## Comparison

| Reload | Restart |
|----------|----------|
| Keeps service running | Stops and starts service |
| No downtime | Short downtime |
| Reloads configuration | Reinitializes service |
| Faster | Slower |

---

# 7. Targets

A **target** is a group of systemd units representing a system state.

Targets replace the old SysV runlevels.

---

## Common Targets

| Target | Description |
|----------|-------------|
| `multi-user.target` | Multi-user text mode |
| `graphical.target` | GUI mode |
| `rescue.target` | Rescue mode |
| `emergency.target` | Emergency mode |
| `reboot.target` | Restart system |
| `poweroff.target` | Shut down system |

---

## Check Default Target

```bash
systemctl get-default
```

Example:

```text
graphical.target
```

---

## Change Default Target

To text mode:

```bash
sudo systemctl set-default multi-user.target
```

To graphical mode:

```bash
sudo systemctl set-default graphical.target
```

---

## Switch Targets

Without rebooting:

```bash
sudo systemctl isolate multi-user.target
```

---

# 8. Dependencies

Some services require other services to start first.

Example:

```text
nginx

↓

network

↓

systemd
```

---

View dependencies:

```bash
systemctl list-dependencies nginx
```

---

View reverse dependencies:

```bash
systemctl list-dependencies --reverse nginx
```

---

## Why Dependencies Matter

Example:

MySQL depends on:

- Storage
- Networking
- File systems

If one dependency fails, the service may fail to start.

---

# 9. Enterprise Use Cases

## Restart SSH

```bash
sudo systemctl restart sshd
```

---

## Check Nginx Status

```bash
systemctl status nginx
```

---

## Enable Docker

```bash
sudo systemctl enable docker
```

---

## Check Jenkins

```bash
systemctl status jenkins
```

---

## Restart Apache

```bash
sudo systemctl restart httpd
```

---

## View Failed Services

```bash
systemctl --failed
```

---

## Start MariaDB

```bash
sudo systemctl start mariadb
```

---

## Enable Firewalld

```bash
sudo systemctl enable --now firewalld
```

---

# 10. Hands-on Labs

## Lab 1

Check systemd.

```bash
ps -p 1
```

---

## Lab 2

View SSH status.

```bash
systemctl status sshd
```

---

## Lab 3

Start SSH.

```bash
sudo systemctl start sshd
```

---

## Lab 4

Restart SSH.

```bash
sudo systemctl restart sshd
```

---

## Lab 5

Enable SSH.

```bash
sudo systemctl enable sshd
```

---

## Lab 6

Check if SSH is active.

```bash
systemctl is-active sshd
```

---

## Lab 7

List running services.

```bash
systemctl list-units --type=service
```

---

## Lab 8

List failed services.

```bash
systemctl --failed
```

---

## Lab 9

Display dependencies.

```bash
systemctl list-dependencies sshd
```

---

# 11. Troubleshooting

## Service Won't Start

Check:

```bash
systemctl status SERVICE
```

---

## View Logs

```bash
journalctl -u SERVICE
```

---

## Service Fails After Boot

Check:

```bash
systemctl is-enabled SERVICE
```

---

## Unit Not Found

Verify service name:

```bash
systemctl list-unit-files
```

---

## Configuration Changed

Reload:

```bash
systemctl reload SERVICE
```

If reload is unsupported:

```bash
systemctl restart SERVICE
```

---

# 12. Interview Questions

### What is systemd?

systemd is the default **init system** and **service manager** in modern Linux distributions. It starts as **PID 1** and manages services, targets, dependencies, and system startup.

---

### What is `systemctl`?

A command-line tool used to manage services and interact with systemd.

---

### Start a service.

```bash
systemctl start nginx
```

---

### Stop a service.

```bash
systemctl stop nginx
```

---

### Restart a service.

```bash
systemctl restart nginx
```

---

### Enable a service at boot.

```bash
systemctl enable nginx
```

---

### Check service status.

```bash
systemctl status nginx
```

---

### Difference between **reload** and **restart**?

| Reload | Restart |
|----------|----------|
| Reloads configuration | Stops and starts service |
| No downtime | Short downtime |
| Existing connections continue | Connections are interrupted |

---

### What is a target?

A **target** is a collection of systemd units representing a system state (such as text mode or graphical mode).

---

### Check default target.

```bash
systemctl get-default
```

---

### View service dependencies.

```bash
systemctl list-dependencies SERVICE
```

---

# 13. Quick Revision

| Task | Command |
|------|----------|
| Start service | `systemctl start SERVICE` |
| Stop service | `systemctl stop SERVICE` |
| Restart service | `systemctl restart SERVICE` |
| Reload configuration | `systemctl reload SERVICE` |
| Enable at boot | `systemctl enable SERVICE` |
| Disable at boot | `systemctl disable SERVICE` |
| Enable & start | `systemctl enable --now SERVICE` |
| Check status | `systemctl status SERVICE` |
| Check active state | `systemctl is-active SERVICE` |
| Check enabled state | `systemctl is-enabled SERVICE` |
| List running services | `systemctl list-units --type=service` |
| List failed services | `systemctl --failed` |
| Check default target | `systemctl get-default` |
| Change default target | `systemctl set-default TARGET` |
| View dependencies | `systemctl list-dependencies SERVICE` |

---

# Summary

- **systemd** is the default init system and service manager on modern Linux distributions.
- **systemctl** is used to start, stop, restart, enable, disable, and monitor services.
- Understanding **targets**, **dependencies**, and the difference between **reload** and **restart** is crucial for production system management.
- `systemctl` is one of the most frequently used commands by Linux Administrators, DevOps Engineers, and SREs for managing services and troubleshooting systems.