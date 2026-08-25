# Filesystem Hierarchy Standard (FHS)

## Before going deep into the Filesystem Hierarchy Standard (FHS), let's understand **why it exists**.

Before **FHS**, every UNIX vendor placed files and directories wherever they wanted. As a result, a script that worked on one UNIX system often broke on another because the directory structure was different.

---

## FHS exists to solve these problems

| Purpose | Description |
|---------|-------------|
| **Predictability** | Admins, packages, and scripts can assume configuration files are in `/etc`, regardless of the distribution. |
| **Separation of Concerns** | Every directory has its own responsibility. |
| **Backup / Restore & Upgrades** | If user data lives in `/home` and system files live in `/usr`, you can reinstall the OS without touching user data. |

---

# Understanding the Filesystem Hierarchy (FHS)

## Important System Directories

| Directory | Purpose |
|-----------|---------|
| `/boot` | Stores files needed for booting the system. |
| `/usr` | Contains most user-installed applications and libraries. |
| `/var` | Stores logs and other files that change frequently. |
| `/etc` | Stores system configuration files. |

---

## User and Application-Specific Directories

| Directory | Purpose |
|-----------|---------|
| `/home` | Default location for user home directories. |
| `/srv` | Holds data for services like web servers. |
| `/opt` | Used for installing third-party software. |
| `/root` | Home directory for the root user. |

---

## Special Filesystems (Not "Real" Disk Storage)

| Directory | Description |
|-----------|-------------|
| **`/proc`** | Virtual filesystem generated live by the kernel, exposing running process information and kernel parameters as if they were files.<br>Example: `cat /proc/cpuinfo` |
| **`/sys`** | Similar virtual filesystem (**sysfs**) that exposes kernel device and driver state. |
| **`/dev`** | Device files representing hardware (disks, terminals, null device, etc.). Managed dynamically by **udev**. |

# Quick Revision

| Directory | Remember As |
|-----------|-------------|
| `/boot` | Boot files |
| `/etc` | Configuration files |
| `/usr` | Applications & libraries |
| `/var` | Logs & changing data |
| `/home` | User files |
| `/root` | Root user's home |
| `/srv` | Service data |
| `/opt` | Third-party software |
| `/proc` | Running process information |
| `/sys` | Kernel & device information |
| `/dev` | Hardware devices |

---

> **Memory Tip**
>
> - **/boot** → Boot the system
> - **/etc** → Edit configuration
> - **/usr** → User applications
> - **/var** → Variable data (logs)
> - **/home** → Home directories
> - **/root** → Administrator's home
> - **/opt** → Optional software
> - **/srv** → Services
> - **/proc** → Processes
> - **/sys** → System devices
> - **/dev** → Device filesx`