# Core components of a Linux Machine
 
 - Hardware
 - Kernal
 - shell
 - application


```plaintext
+----------------------------------------------------+
| User Applications (Vim, Docker, Apache, etc.)     |
+----------------------------------------------------+
| Shell (Bash, Zsh, Fish, etc.)                     |  <-- Part of the OS
+----------------------------------------------------+
| System Libraries (glibc, libc, OpenSSL, etc.)     |  <-- Part of the OS
+----------------------------------------------------+
| System Utilities (ls, grep, systemctl, etc.)      |  <-- Part of the OS
+----------------------------------------------------+
| Linux Kernel (Process, Memory, FS, Network)       |  <-- Core of the OS
+----------------------------------------------------+
| Hardware (CPU, RAM, Disk, Network, Peripherals)   |
+----------------------------------------------------+
```

### (a) Hardware: 
- The physical component of the computer (cpu, ram, rom, network interfaces,etc)
- The os interact with hardware using device driver.
### (b) Kernal (Core of linux OS):
- The linux kernal is responsible to direclty managing resources, including:
 - **Process Management**: Schedule processess and handle multitasking.
 - **Memory Management**: Allocate and deallocate ram memory effectively.
 - **Device Driver**: It act as bridge between hardware and software.
 - **File system Management**: handle that how data is stored and retreived.
 - **Network Management**: Handle communication between systems.


### (c) Shel (Command line interface - CLI)
 - A command interpretor that allow user to interact with kernal,
 - Examples: bash, zsh, dash
 - Convert user command into system calls for the kernal.

### User application
 - End-user programs like web-browser, devops tools,etc 
 - Applications interact with os using system calls via shell or GUI.







# Linux Memory Management - DevOps Recall Cheat Sheet

## Memory Request Flow

```text
Application
    ↓
System Call
    ↓
Linux Kernel
    ↓
Virtual Memory Allocation
    ↓
Physical RAM (when pages are actually needed)
```

### Key Point

Linux allocates **virtual memory**, not always physical RAM immediately.

---

# Virtual Memory vs Physical Memory

| Virtual Memory                                  | Physical Memory (RAM)                          |
| ----------------------------------------------- | ---------------------------------------------- |
| Logical memory seen by applications             | Actual hardware memory installed in the server |
| Managed by the Linux kernel                     | Physical RAM chips on the motherboard          |
| Each process gets its own virtual address space | Shared system resource                         |
| Can be larger than available RAM                | Limited by installed hardware                  |
| Mapped to physical memory when needed           | Stores active data and running processes       |
| May use swap space when RAM is insufficient     | Much faster than swap                          |

## Example

Suppose a server has:

```text
Physical RAM = 16 GB
Swap         = 4 GB
```

A Java application requests:

```text
20 GB Virtual Memory
```

What happens?

```text
Application
    ↓
Requests 20 GB
    ↓
Kernel Allocates Virtual Memory
    ↓
Uses Physical RAM (16 GB)
    ↓
Uses Swap (4 GB) if needed
```

The application thinks it has access to 20 GB of memory, while the kernel manages where that memory actually resides.

### Easy Interview Answer

**Physical Memory (RAM)** is the actual hardware memory installed in the machine.

**Virtual Memory** is an abstraction provided by the operating system that gives each process its own address space. The kernel maps virtual memory to physical RAM and, if necessary, to swap space.

---

# Linux Kernel Responsibilities

The Linux Kernel manages:

* Process Management
* Memory Management
* File System Management
* Device Drivers
* Network Management

For memory specifically:

* Allocates memory
* Frees memory
* Handles paging
* Handles swapping
* Runs OOM Killer when memory is exhausted

---

# What Happens When RAM Is Full?

## Step 1: Memory Reclaim

Linux attempts to free memory by:

* Dropping filesystem cache
* Reclaiming unused pages

## Step 2: Use Swap

If swap exists:

```text
RAM Full
    ↓
Inactive Pages
    ↓
Moved to Swap
    ↓
RAM Freed
```

## Step 3: OOM Killer

If RAM + Swap are exhausted:

```text
Out Of Memory
    ↓
OOM Killer Activated
    ↓
Kills Processes
```

Check OOM events:

```bash
dmesg | grep -i oom
journalctl -k
```

---

# Swap

## What Is Swap?

Swap is disk space used as an extension of RAM.

Example:

```text
RAM   = 16 GB
Swap  = 4 GB
Total = 20 GB (usable memory space)
```

## Important

* RAM is fast
* Swap is slow
* Heavy swap usage causes performance issues

Check swap:

```bash
swapon --show
free -h
```

---

# Memory Investigation Commands

## Quick Overview

```bash
free -h
```

Shows:

* Total RAM
* Used RAM
* Free RAM
* Swap Usage

---

## Process-Level Memory Usage

```bash
top
```

or

```bash
htop
```

---

## Top Memory Consumers

```bash
ps aux --sort=-%mem
```

---

## Memory & Swap Activity

```bash
vmstat 1
```

Useful fields:

```text
si = swap in
so = swap out
```

Non-zero values indicate active swapping.

---

## Historical Memory Usage

```bash
sar -r
```

---

# Interview Answer (30 Seconds)

"When an application requests memory, it makes a system call to the Linux kernel. The kernel allocates virtual memory and maps it to physical RAM when required. Physical memory is the actual RAM installed in the server, while virtual memory is the logical address space seen by applications. If RAM becomes exhausted, Linux first tries to reclaim memory and then uses swap if available. If both RAM and swap are exhausted, the OOM Killer terminates processes to free memory. To investigate, I would start with free -h, top/htop, vmstat, ps aux --sort=-%mem, and check dmesg for OOM events."



### What is Overcommit?
- The kernel promises more virtual memory to processes than it actually has in RAM + swap, betting they won't all use it at once. 