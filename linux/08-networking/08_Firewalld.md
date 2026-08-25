# 08_Firewalld.md

# Firewalld (Linux Firewall Management)

> **Objective:** Learn how Firewalld works, understand zones, services, ports, rich rules, runtime vs permanent configurations, perform hands-on labs, troubleshoot firewall issues, and prepare for Linux/DevOps interviews.

---

# Table of Contents

1. What is Firewalld?
2. Firewall Concepts
3. Firewalld Architecture
4. Zones
5. Services
6. Ports
7. Rich Rules
8. Runtime vs Permanent
9. Useful Commands
10. Hands-on Labs
11. Troubleshooting
12. Interview Questions
13. Quick Revision

---

# 1. What is Firewalld?

Firewalld is the default firewall management service in RHEL, CentOS, Rocky Linux, AlmaLinux, and Fedora.

It controls incoming and outgoing network traffic based on predefined security rules.

Firewalld is built on top of **nftables** (modern Linux) or **iptables** (older systems).

---

# Why Use Firewalld?

- Protects servers from unauthorized access
- Controls network traffic
- Easy firewall management
- Dynamic rule changes
- Supports zones
- Supports rich rules

---

# Firewall Architecture

```text
                Internet
                    │
                    ▼
             +----------------+
             |   Firewalld    |
             +----------------+
              │            │
      Allow Traffic    Block Traffic
              │
              ▼
          Linux Server
```

---

# Check Firewalld Status

```bash
systemctl status firewalld
```

Start Firewalld

```bash
sudo systemctl start firewalld
```

Enable at Boot

```bash
sudo systemctl enable firewalld
```

Restart

```bash
sudo systemctl restart firewalld
```

---

# 2. Firewall Concepts

A firewall filters network traffic using rules.

It decides whether to:

- Allow
- Reject
- Drop

incoming packets.

---

## Packet Flow

```text
Incoming Packet
        │
        ▼
Firewalld Checks Rules
        │
   ┌────┴─────┐
   │          │
Allow      Block
```

---

# 3. Zones

## What is a Zone?

A **Zone** is a collection of firewall rules that define the trust level of a network.

Different interfaces can belong to different zones.

---

## Default Zones

View available zones:

```bash
firewall-cmd --get-zones
```

Example Output

```text
block
dmz
drop
external
home
internal
public
trusted
work
```

---

## Common Zones

| Zone | Purpose |
|------|----------|
| public | Default zone for most servers |
| home | Trusted home network |
| work | Office network |
| internal | Internal LAN |
| trusted | Allow all traffic |
| drop | Silently drop all packets |
| block | Reject incoming traffic |
| dmz | Public-facing servers |

---

## View Active Zone

```bash
firewall-cmd --get-active-zones
```

---

## View Default Zone

```bash
firewall-cmd --get-default-zone
```

---

## Change Default Zone

```bash
sudo firewall-cmd --set-default-zone=public
```

---

## Assign Interface to Zone

```bash
sudo firewall-cmd --zone=public \
--change-interface=ens33 --permanent
```

Reload:

```bash
sudo firewall-cmd --reload
```

---

# 4. Services

Instead of opening ports manually, Firewalld provides predefined **services**.

Example services:

- SSH
- HTTP
- HTTPS
- DNS
- FTP
- Samba
- NFS

---

## View Available Services

```bash
firewall-cmd --get-services
```

---

## List Allowed Services

```bash
firewall-cmd --list-services
```

---

## Allow SSH

```bash
sudo firewall-cmd --add-service=ssh
```

Permanent

```bash
sudo firewall-cmd \
--add-service=ssh --permanent
```

Reload

```bash
sudo firewall-cmd --reload
```

---

## Remove Service

```bash
sudo firewall-cmd \
--remove-service=ssh
```

---

# 5. Ports

Sometimes applications use custom ports.

You can open ports directly.

---

## Open Port

Example

```bash
sudo firewall-cmd \
--add-port=8080/tcp
```

---

Permanent

```bash
sudo firewall-cmd \
--add-port=8080/tcp --permanent
```

Reload

```bash
sudo firewall-cmd --reload
```

---

## Remove Port

```bash
sudo firewall-cmd \
--remove-port=8080/tcp --permanent
```

Reload

```bash
sudo firewall-cmd --reload
```

---

## List Open Ports

```bash
firewall-cmd --list-ports
```

---

# 6. Rich Rules

## What are Rich Rules?

Rich Rules provide advanced firewall control.

They allow:

- Allow/deny specific IPs
- Logging
- Port restrictions
- Rate limiting

---

## Allow One IP

```bash
sudo firewall-cmd \
--permanent \
--add-rich-rule='rule family="ipv4"
source address="192.168.1.50"
accept'
```

Reload

```bash
sudo firewall-cmd --reload
```

---

## Block One IP

```bash
sudo firewall-cmd \
--permanent \
--add-rich-rule='rule family="ipv4"
source address="192.168.1.50"
drop'
```

---

## Allow HTTP from One IP

```bash
sudo firewall-cmd \
--permanent \
--add-rich-rule='rule family="ipv4"
source address="192.168.1.50"
service name="http"
accept'
```

---

## View Rich Rules

```bash
firewall-cmd --list-rich-rules
```

---

# 7. Runtime vs Permanent

Firewalld maintains two configurations.

## Runtime Configuration

- Active immediately
- Lost after reboot
- Good for testing

Example

```bash
sudo firewall-cmd --add-service=http
```

---

## Permanent Configuration

- Saved on disk
- Survives reboot
- Requires reload

Example

```bash
sudo firewall-cmd \
--add-service=http --permanent
```

Reload

```bash
sudo firewall-cmd --reload
```

---

# Runtime vs Permanent

| Runtime | Permanent |
|----------|-----------|
| Temporary | Persistent |
| Lost after reboot | Survives reboot |
| No reload needed | Reload required |

---

# Useful Commands

Status

```bash
systemctl status firewalld
```

Active Zone

```bash
firewall-cmd --get-active-zones
```

List Services

```bash
firewall-cmd --list-services
```

List Ports

```bash
firewall-cmd --list-ports
```

Reload

```bash
firewall-cmd --reload
```

List Everything

```bash
firewall-cmd --list-all
```

---

# Hands-on Labs

## Lab 1

Check Firewalld status.

```bash
systemctl status firewalld
```

---

## Lab 2

Display all zones.

```bash
firewall-cmd --get-zones
```

---

## Lab 3

View active zone.

```bash
firewall-cmd --get-active-zones
```

---

## Lab 4

Allow HTTP.

```bash
sudo firewall-cmd \
--add-service=http --permanent
```

Reload

```bash
sudo firewall-cmd --reload
```

Verify

```bash
firewall-cmd --list-services
```

---

## Lab 5

Open Port 8080.

```bash
sudo firewall-cmd \
--add-port=8080/tcp --permanent
```

Reload

```bash
sudo firewall-cmd --reload
```

Verify

```bash
firewall-cmd --list-ports
```

---

## Lab 6

Create a Rich Rule.

Allow only

```text
192.168.1.50
```

to access SSH.

```bash
sudo firewall-cmd \
--permanent \
--add-rich-rule='rule family="ipv4"
source address="192.168.1.50"
service name="ssh"
accept'
```

Reload

```bash
sudo firewall-cmd --reload
```

---

## Lab 7

Display everything.

```bash
firewall-cmd --list-all
```

---

# Troubleshooting

## Firewalld Not Running

```bash
systemctl status firewalld
```

Start it

```bash
sudo systemctl start firewalld
```

---

## Changes Not Working

Did you reload?

```bash
firewall-cmd --reload
```

---

## SSH Not Accessible

Verify

```bash
firewall-cmd --list-services
```

Ensure:

```text
ssh
```

is allowed.

---

## Port Still Closed

Verify:

```bash
ss -tuln
```

The application must also be listening on that port.

---

## Wrong Zone

Check:

```bash
firewall-cmd --get-active-zones
```

Your interface may be assigned to a different zone than expected.

---

## View Current Configuration

```bash
firewall-cmd --list-all
```

---

# Interview Questions

### What is Firewalld?

Firewalld is the default firewall management service on RHEL-based Linux systems.

---

### What is a Zone?

A zone is a collection of firewall rules representing a trust level for a network.

---

### Which is the default zone?

Usually

```text
public
```

(Verify using `firewall-cmd --get-default-zone`, as administrators may change it.)

---

### Difference between a Service and a Port?

- **Service** → A predefined group of one or more ports and protocols (e.g., `ssh`, `http`).
- **Port** → A specific TCP or UDP port number (e.g., `8080/tcp`).

---

### How do you allow HTTP?

```bash
firewall-cmd --add-service=http --permanent
firewall-cmd --reload
```

---

### How do you open Port 8080?

```bash
firewall-cmd --add-port=8080/tcp --permanent
firewall-cmd --reload
```

---

### What is a Rich Rule?

A Rich Rule provides advanced firewall filtering based on IP addresses, services, ports, logging, and other conditions.

---

### Difference between Runtime and Permanent?

- **Runtime:** Active immediately but lost after reboot.
- **Permanent:** Saved across reboots; requires `firewall-cmd --reload` to become active.

---

### Which command reloads Firewalld?

```bash
firewall-cmd --reload
```

---

### How do you view all firewall settings?

```bash
firewall-cmd --list-all
```

---

# Quick Revision

- **Firewalld** → Default firewall on RHEL-based Linux.
- **Service Name** → `firewalld`
- **Configuration Tool** → `firewall-cmd`
- **Default Zone** → Usually `public`
- **View Zones** → `firewall-cmd --get-zones`
- **Active Zone** → `firewall-cmd --get-active-zones`
- **Allow Service** → `--add-service`
- **Open Port** → `--add-port`
- **Rich Rules** → Advanced firewall filtering
- **Runtime** → Temporary
- **Permanent** → Persistent (`--permanent`)
- **Apply Permanent Changes** → `firewall-cmd --reload`
- **List Everything** → `firewall-cmd --list-all`