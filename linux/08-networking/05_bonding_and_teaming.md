# 05_Bonding_and_Teaming.md

# Network Bonding & Teaming (Linux Networking)

> **Objective:** Learn how Linux combines multiple network interfaces for **high availability (HA)** and **load balancing**, understand different bond modes, compare Bonding vs Teaming, and perform hands-on labs.

---

# Table of Contents

1. What is Bonding?
2. Why Use Bonding?
3. Bonding Architecture
4. Bond Modes
5. Teaming
6. Bonding vs Teaming
7. Enterprise Use Cases
8. Hands-on Labs
9. Troubleshooting
10. Interview Questions
11. Quick Revision

---

# 1. What is Bonding?

Network Bonding is the process of combining **two or more physical network interfaces (NICs)** into a single logical interface.

The bonded interface behaves like one network interface.

Example

```text
          Bond0
            │
      ┌─────┴─────┐
      │           │
    ens33       ens34
```

If one NIC fails, the other continues working.

---

# Why Use Bonding?

Bonding provides:

- High Availability (HA)
- Fault Tolerance
- Load Balancing
- Increased Bandwidth
- Better Reliability

Example

```text
Without Bonding

Server
   │
 ens33

NIC Failure
↓

Server Offline

----------------------------

With Bonding

Server
   │
 bond0
 │     │
ens33 ens34

ens33 fails

↓

Traffic automatically moves to ens34
```

---

# Bonding Terminology

| Term | Description |
|------|-------------|
| Slave Interface | Physical NIC (ens33, ens34) |
| Master Interface | Logical interface (bond0) |
| Bond Mode | Determines traffic behavior |

---

# Check Bonding Module

```bash
lsmod | grep bonding
```

Load bonding module

```bash
sudo modprobe bonding
```

---

# View Bond Information

```bash
cat /proc/net/bonding/bond0
```

---

# 2. Bond Modes

Linux supports several bonding modes.

---

## Mode 0 – Round Robin

```text
Mode 0
```

Traffic is distributed across all interfaces.

Example

```text
Packet 1 → ens33

Packet 2 → ens34

Packet 3 → ens33

Packet 4 → ens34
```

Advantages

- Load balancing
- Increased bandwidth

Disadvantages

- Requires switch configuration

---

## Mode 1 – Active Backup ⭐ (Most Common)

```text
Mode 1
```

One NIC is active.

The second NIC remains on standby.

Example

```text
bond0

↓

ens33 (Active)

↓

ens34 (Backup)
```

If ens33 fails

↓

ens34 automatically becomes active.

Advantages

- High Availability
- Simple configuration
- Most common in enterprise environments

---

## Mode 2 – XOR

Traffic is distributed based on a hashing algorithm.

Requires switch support.

---

## Mode 3 – Broadcast

Every packet is sent through all interfaces.

Highest redundancy.

Lower performance.

---

## Mode 4 – LACP (802.3ad)

Dynamic Link Aggregation.

Most common in enterprise data centers.

Advantages

- Load balancing
- Fault tolerance
- Better bandwidth

Requires switch support.

---

## Mode 5 – Adaptive Transmit Load Balancing

Load balancing for outgoing traffic only.

No special switch configuration required.

---

## Mode 6 – Adaptive Load Balancing

Balances both incoming and outgoing traffic.

No switch configuration required.

---

# Bond Modes Summary

| Mode | Name | Switch Required |
|------|------|-----------------|
| 0 | Round Robin | Yes |
| 1 | Active Backup | No |
| 2 | XOR | Yes |
| 3 | Broadcast | No |
| 4 | LACP (802.3ad) | Yes |
| 5 | TLB | No |
| 6 | ALB | No |

---

# Which Bond Mode is Most Common?

For Linux servers:

✅ Mode 1 (Active Backup)

For Data Centers:

✅ Mode 4 (LACP)

---

# 3. Teaming

## What is Teaming?

Network Teaming is a newer technology introduced to replace Bonding.

It provides:

- Better performance
- Dynamic management
- Easier configuration
- Improved monitoring

Instead of the kernel managing everything, Teaming uses a user-space daemon called:

```text
teamd
```

---

## Teaming Architecture

```text
           team0
             │
     ┌───────┴────────┐
     │                │
   ens33           ens34
```

---

## Features

- Dynamic configuration
- Better monitoring
- JSON configuration
- Faster failover
- Better scalability

---

# Check Team Interfaces

```bash
teamdctl team0 state
```

---

# 4. Bonding vs Teaming

| Bonding | Teaming |
|----------|----------|
| Older technology | Newer technology |
| Kernel-based | User-space daemon (`teamd`) |
| Less flexible | More flexible |
| Fewer monitoring features | Advanced monitoring |
| Stable | Better performance |

---

# Which Should You Learn?

For RHCSA/RHCE interviews:

✅ Bonding

For modern enterprise Linux:

✅ Teaming (if still used)

> **Note:** On recent RHEL versions, **Bonding is still widely supported**, while **Teaming is being replaced in many environments by Bonding and NetworkManager features**. Many organizations also use **NIC teaming provided by virtualization platforms or cloud providers**.

---

# Enterprise Use Cases

## High Availability

Database Server

```text
DB Server

↓

bond0

↓

ens33
ens34
```

If one NIC fails

↓

Database remains online.

---

## VMware ESXi

Multiple NICs are bonded to provide redundancy.

---

## Kubernetes Worker Nodes

Multiple NICs improve availability.

---

## Storage Servers

NFS servers often use Bonding.

---

## Database Servers

MySQL

PostgreSQL

Oracle

Use Active Backup mode.

---

## Enterprise Data Centers

LACP (Mode 4) is widely used.

---

# Hands-on Labs

> **Prerequisites:** A VM with **two network adapters** (e.g., `ens33` and `ens34`).

---

## Lab 1

View interfaces.

```bash
ip link
```

---

## Lab 2

Load bonding module.

```bash
sudo modprobe bonding
```

Verify:

```bash
lsmod | grep bonding
```

---

## Lab 3

Create a Bond Interface (using nmcli)

```bash
sudo nmcli connection add type bond ifname bond0 mode active-backup
```

---

## Lab 4

Add Slave Interfaces

```bash
sudo nmcli connection add type ethernet ifname ens33 master bond0
```

```bash
sudo nmcli connection add type ethernet ifname ens34 master bond0
```

---

## Lab 5

Assign an IP Address

```bash
sudo nmcli connection modify bond0 \
ipv4.addresses 192.168.1.200/24 \
ipv4.gateway 192.168.1.1 \
ipv4.method manual
```

Bring the bond up:

```bash
sudo nmcli connection up bond0
```

Verify:

```bash
ip addr show bond0
```

---

## Lab 6

Verify Bond Status

```bash
cat /proc/net/bonding/bond0
```

Observe:

- Bond mode
- Active slave
- Slave interfaces

---

## Lab 7

Failover Test

1. Start a continuous ping:

```bash
ping 8.8.8.8
```

2. Disconnect one NIC (or disable it):

```bash
sudo ip link set ens33 down
```

3. Observe whether connectivity continues.

4. Re-enable the interface:

```bash
sudo ip link set ens33 up
```

---

# Troubleshooting

## Bond Interface Not Created

Check:

```bash
ip link
```

---

## Bonding Module Missing

```bash
lsmod | grep bonding
```

Load it:

```bash
sudo modprobe bonding
```

---

## Slave Interface Missing

View bond status:

```bash
cat /proc/net/bonding/bond0
```

---

## Wrong Mode Configured

Verify:

```bash
cat /proc/net/bonding/bond0
```

---

## IP Address Missing

```bash
ip addr show bond0
```

---

## Connection Not Activated

```bash
nmcli connection show
```

Bring it up:

```bash
sudo nmcli connection up bond0
```

---

# Interview Questions

### What is Network Bonding?

Bonding combines multiple physical NICs into one logical interface for redundancy or increased bandwidth.

---

### Why do companies use Bonding?

- High Availability
- Fault Tolerance
- Load Balancing
- Increased Bandwidth

---

### What is a Slave Interface?

A physical NIC participating in a bond.

Example:

```text
ens33
ens34
```

---

### What is the Master Interface?

The logical bonded interface.

Example:

```text
bond0
```

---

### Which Bond Mode is used most often?

**Mode 1 (Active Backup)**

---

### Which Bond Mode provides load balancing?

**Mode 0 (Round Robin)** and **Mode 4 (LACP)**

---

### Which Bond Mode requires switch support?

- Mode 0
- Mode 2
- Mode 4 (LACP)

---

### What is Teaming?

Teaming is a newer technology that combines multiple NICs using the `teamd` daemon for improved flexibility and monitoring.

---

### Difference between Bonding and Teaming?

- **Bonding:** Kernel-based, older, stable.
- **Teaming:** User-space (`teamd`), more flexible, advanced monitoring.

---

### Which command displays Bond information?

```bash
cat /proc/net/bonding/bond0
```

---

# Quick Revision

- **Bonding** → Combines multiple NICs into one logical interface.
- **Master Interface** → `bond0`
- **Slave Interfaces** → `ens33`, `ens34`
- **Most Common Mode** → Mode 1 (Active Backup)
- **Enterprise Data Centers** → Mode 4 (LACP)
- **Bond Status** → `cat /proc/net/bonding/bond0`
- **Load Module** → `modprobe bonding`
- **Teaming Daemon** → `teamd`
- **Teaming** → More flexible than Bonding, but Bonding remains widely used.