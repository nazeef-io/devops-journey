# 02_nmcli.md

# NetworkManager & nmcli (Linux Networking)

> **Objective:** Learn how to manage network interfaces using **NetworkManager** and the **nmcli** command-line tool. This is the standard way to configure networking on RHEL, CentOS Stream, Rocky Linux, AlmaLinux, and Fedora.

---

# Table of Contents

1. What is NetworkManager?
2. What is nmcli?
3. Check Network Status
4. View Network Interfaces
5. Configure Static IP
6. Configure DHCP
7. Configure DNS
8. Restart Network Interfaces
9. NetworkManager Configuration Files
10. Hands-on Labs
11. Interview Questions
12. Quick Revision

---

# 1. What is NetworkManager?

## Definition

NetworkManager is a Linux service that manages network connections automatically.

It simplifies network configuration by handling:
- Ethernet
- Wi-Fi
- VLANs
- Bridges
- Bonding
- Teaming
- VPNs

Instead of manually editing configuration files, administrators use **nmcli** or **nmtui**.

---

## Why Use NetworkManager?

- Easy network configuration
- Supports GUI and CLI
- Persistent network settings
- Automatically reconnects interfaces
- Preferred networking tool in RHEL-based distributions

---

## Check NetworkManager Status

```bash
systemctl status NetworkManager
```

Start the service:

```bash
sudo systemctl start NetworkManager
```

Enable it at boot:

```bash
sudo systemctl enable NetworkManager
```

Restart it:

```bash
sudo systemctl restart NetworkManager
```

---

# 2. What is nmcli?

## Definition

**nmcli (NetworkManager Command Line Interface)** is the command-line utility used to configure and manage NetworkManager.

It allows administrators to:
- Configure IP addresses
- Configure DNS
- Configure gateways
- Restart interfaces
- Create connections
- Delete connections

---

## Display Help

```bash
nmcli help
```

Check version:

```bash
nmcli --version
```

---

# 3. Check Network Status

Display all network devices:

```bash
nmcli device status
```

Example Output

```text
DEVICE   TYPE      STATE        CONNECTION
ens33    ethernet  connected    Wired connection 1
lo       loopback  unmanaged    --
```

---

View all saved connections:

```bash
nmcli connection show
```

---

Display active connections:

```bash
nmcli connection show --active
```

---

Show detailed information:

```bash
nmcli device show
```

---

# 4. View Network Interfaces

Show interfaces:

```bash
ip addr
```

or

```bash
nmcli device status
```

Show interface details:

```bash
nmcli device show ens33
```

Replace **ens33** with your interface name.

---

# 5. Configure Static IP

## Step 1 – Find Connection Name

```bash
nmcli connection show
```

Example:

```text
NAME                 DEVICE
Wired connection 1   ens33
```

---

## Step 2 – Configure Static IP

```bash
sudo nmcli connection modify "Wired connection 1" \
ipv4.addresses 192.168.1.100/24 \
ipv4.gateway 192.168.1.1 \
ipv4.method manual
```

---

## Step 3 – Configure DNS

```bash
sudo nmcli connection modify "Wired connection 1" \
ipv4.dns "8.8.8.8 8.8.4.4"
```

---

## Step 4 – Restart Connection

```bash
sudo nmcli connection down "Wired connection 1"
```

```bash
sudo nmcli connection up "Wired connection 1"
```

---

## Verify Configuration

```bash
ip addr
```

```bash
ip route
```

```bash
cat /etc/resolv.conf
```

---

# 6. Configure DHCP

To configure DHCP:

```bash
sudo nmcli connection modify "Wired connection 1" \
ipv4.method auto
```

Restart connection:

```bash
sudo nmcli connection down "Wired connection 1"
```

```bash
sudo nmcli connection up "Wired connection 1"
```

Verify:

```bash
ip addr
```

---

# 7. Configure DNS

View current DNS:

```bash
cat /etc/resolv.conf
```

---

Configure Google DNS:

```bash
sudo nmcli connection modify "Wired connection 1" \
ipv4.dns "8.8.8.8 8.8.4.4"
```

Restart connection:

```bash
nmcli connection down "Wired connection 1"
```

```bash
nmcli connection up "Wired connection 1"
```

Verify:

```bash
cat /etc/resolv.conf
```

---

# 8. Restart Network Interfaces

Bring interface down:

```bash
nmcli device disconnect ens33
```

Bring interface up:

```bash
nmcli device connect ens33
```

---

Restart connection:

```bash
nmcli connection down "Wired connection 1"
```

```bash
nmcli connection up "Wired connection 1"
```

---

Restart NetworkManager:

```bash
sudo systemctl restart NetworkManager
```

---

# 9. NetworkManager Configuration Files

NetworkManager stores connection profiles in:

```text
/etc/NetworkManager/system-connections/
```

NetworkManager main configuration:

```text
/etc/NetworkManager/NetworkManager.conf
```

---

# Hands-on Labs

## Lab 1 – Check Network Status

```bash
nmcli device status
```

---

## Lab 2 – View Saved Connections

```bash
nmcli connection show
```

---

## Lab 3 – Configure a Static IP

Assign:

- IP: **192.168.1.100**
- Gateway: **192.168.1.1**
- DNS: **8.8.8.8**

Restart the connection and verify.

---

## Lab 4 – Switch Back to DHCP

```bash
sudo nmcli connection modify "Wired connection 1" ipv4.method auto
```

Restart the connection.

Verify:

```bash
ip addr
```

---

## Lab 5 – Change DNS

Configure:

```text
1.1.1.1
8.8.8.8
```

Verify:

```bash
cat /etc/resolv.conf
```

---

## Lab 6 – Disconnect and Reconnect Interface

Disconnect:

```bash
nmcli device disconnect ens33
```

Reconnect:

```bash
nmcli device connect ens33
```

---

## Lab 7 – Restart NetworkManager

```bash
sudo systemctl restart NetworkManager
```

Verify:

```bash
systemctl status NetworkManager
```

---

# Interview Questions

### What is NetworkManager?

NetworkManager is a Linux service that manages network interfaces and network connections automatically.

---

### What is nmcli?

nmcli is the command-line tool used to configure and manage NetworkManager.

---

### Which command shows network devices?

```bash
nmcli device status
```

---

### Which command lists saved connections?

```bash
nmcli connection show
```

---

### How do you configure a static IP?

```bash
nmcli connection modify
```

---

### How do you switch to DHCP?

```bash
nmcli connection modify <connection-name> ipv4.method auto
```

---

### Which file stores DNS information?

```text
/etc/resolv.conf
```

---

### How do you restart a network connection?

```bash
nmcli connection down <connection-name>
nmcli connection up <connection-name>
```

---

### How do you restart NetworkManager?

```bash
systemctl restart NetworkManager
```

---

### Where are NetworkManager connection profiles stored?

```text
/etc/NetworkManager/system-connections/
```

---

# Quick Revision

- **NetworkManager** → Manages network connections.
- **nmcli** → Command-line tool for NetworkManager.
- **List devices** → `nmcli device status`
- **List connections** → `nmcli connection show`
- **Configure Static IP** → `nmcli connection modify`
- **Configure DHCP** → `ipv4.method auto`
- **Configure Static IP** → `ipv4.method manual`
- **Restart Connection** → `nmcli connection down/up`
- **Restart Service** → `systemctl restart NetworkManager`
- **DNS File** → `/etc/resolv.conf`
- **Connection Profiles** → `/etc/NetworkManager/system-connections/`