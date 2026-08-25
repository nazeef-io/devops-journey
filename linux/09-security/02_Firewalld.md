# Firewalld

> **Objective:** Learn how to manage the Linux firewall using **Firewalld**. Understand zones, services, ports, rich rules, port forwarding, runtime vs permanent configurations, and common troubleshooting tasks used in enterprise environments.

---

# Table of Contents

1. What is Firewalld?
2. Firewalld Architecture
3. Zones
4. Services
5. Ports
6. Rich Rules
7. Port Forwarding
8. Runtime vs Permanent Rules
9. firewall-cmd
10. Managing Zones
11. Opening & Closing Ports
12. Enterprise Use Cases
13. Hands-on Labs
14. Troubleshooting
15. Interview Questions
16. Quick Revision

---

# 1. What is Firewalld?

**Firewalld** is the default firewall management service in RHEL, CentOS, Rocky Linux, AlmaLinux, and Fedora.

It provides a dynamic interface to the Linux kernel's **Netfilter/nftables** (or iptables on older systems) without requiring a firewall restart after every change.

Firewalld controls:

- Incoming connections
- Outgoing connections
- Allowed services
- Allowed ports
- Source IP addresses
- Port forwarding
- NAT
- Masquerading

---

## Why Firewalld?

Without a firewall:

```text
Internet
    │
    ▼
Linux Server
```

Every open service is accessible.

With Firewalld:

```text
Internet
    │
    ▼
 Firewalld
    │
 ┌──┴────┐
 │Allow  │
 │Deny   │
 └──┬────┘
    ▼
Linux Server
```

Only authorized traffic reaches the server.

---

# 2. Firewalld Architecture

```text
Internet
     │
     ▼
Firewall Rules
     │
     ▼
Firewalld
     │
     ▼
Kernel (nftables / iptables)
     │
     ▼
Linux Services
```

Manage rules using:

```bash
firewall-cmd
```

---

# 3. Zones

A **zone** is a predefined trust level for network connections.

Different interfaces can belong to different zones.

---

## Default Zones

| Zone | Description |
|------|-------------|
| drop | Drop all incoming packets silently |
| block | Reject incoming connections |
| public | Default zone for public networks |
| external | Used for routers/NAT |
| dmz | Public-facing servers |
| work | Trusted work environment |
| home | Trusted home network |
| internal | Internal LAN |
| trusted | Allow all traffic |

---

## View Default Zone

```bash
firewall-cmd --get-default-zone
```

---

## List All Zones

```bash
firewall-cmd --get-zones
```

---

## View Active Zones

```bash
firewall-cmd --get-active-zones
```

---

## Show Zone Details

```bash
firewall-cmd --zone=public --list-all
```

---

# 4. Services

Instead of opening ports manually, Firewalld allows predefined **services**.

Examples:

| Service | Port |
|---------|------|
| ssh | 22 |
| http | 80 |
| https | 443 |
| dns | 53 |
| ftp | 21 |
| samba | 445 |

---

## List Available Services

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

---

## Remove SSH

```bash
sudo firewall-cmd --remove-service=ssh
```

---

# 5. Ports

Sometimes applications use custom ports.

Open a port:

```bash
sudo firewall-cmd --add-port=8080/tcp
```

---

Open UDP port:

```bash
sudo firewall-cmd --add-port=53/udp
```

---

View open ports:

```bash
firewall-cmd --list-ports
```

---

Remove a port:

```bash
sudo firewall-cmd --remove-port=8080/tcp
```

---

# 6. Rich Rules

Rich Rules provide advanced filtering based on:

- Source IP
- Destination
- Port
- Protocol
- Logging
- Reject/Accept

---

## Allow One IP

```bash
sudo firewall-cmd \
--add-rich-rule='rule family="ipv4" source address="192.168.1.100" accept'
```

---

## Block One IP

```bash
sudo firewall-cmd \
--add-rich-rule='rule family="ipv4" source address="192.168.1.100" reject'
```

---

## Allow SSH From One Network

```bash
sudo firewall-cmd \
--add-rich-rule='rule family="ipv4"
source address="192.168.1.0/24"
service name="ssh"
accept'
```

---

View rich rules:

```bash
firewall-cmd --list-rich-rules
```

---

# 7. Port Forwarding

Forward traffic from one port to another.

Example:

```text
8080
 ↓
80
```

Command:

```bash
sudo firewall-cmd \
--add-forward-port=port=8080:proto=tcp:toport=80
```

---

Forward to another IP:

```bash
sudo firewall-cmd \
--add-forward-port=port=8080:proto=tcp:toaddr=192.168.1.50:toport=80
```

---

List forwarding rules:

```bash
firewall-cmd --list-forward-ports
```

---

# 8. Runtime vs Permanent Rules

Firewalld maintains two configurations.

---

## Runtime Configuration

- Active immediately
- Lost after reboot

Example:

```bash
firewall-cmd --add-service=http
```

---

## Permanent Configuration

- Saved on disk
- Survives reboot
- Requires reload

Example:

```bash
firewall-cmd --permanent --add-service=http
```

Reload:

```bash
sudo firewall-cmd --reload
```

---

## Best Practice

```bash
sudo firewall-cmd \
--permanent \
--add-service=http

sudo firewall-cmd --reload
```

---

# 9. firewall-cmd

The primary command-line tool for Firewalld.

---

## Check Status

```bash
systemctl status firewalld
```

---

## Start Firewalld

```bash
sudo systemctl start firewalld
```

---

## Enable at Boot

```bash
sudo systemctl enable firewalld
```

---

## Reload Rules

```bash
sudo firewall-cmd --reload
```

---

## Reload Without Losing Runtime Rules

```bash
sudo firewall-cmd --runtime-to-permanent
```

---

# 10. Managing Zones

## View Interface Assignments

```bash
firewall-cmd --get-active-zones
```

---

## Assign Interface

```bash
sudo firewall-cmd \
--zone=public \
--change-interface=ens33
```

---

## Change Default Zone

```bash
sudo firewall-cmd \
--set-default-zone=home
```

---

# 11. Opening & Closing Ports

Open HTTP permanently:

```bash
sudo firewall-cmd \
--permanent \
--add-service=http

sudo firewall-cmd --reload
```

---

Open HTTPS:

```bash
sudo firewall-cmd \
--permanent \
--add-service=https
```

---

Open Custom Port:

```bash
sudo firewall-cmd \
--permanent \
--add-port=9000/tcp
```

---

Close Port:

```bash
sudo firewall-cmd \
--permanent \
--remove-port=9000/tcp
```

Reload:

```bash
sudo firewall-cmd --reload
```

---

# 12. Enterprise Use Cases

## Allow SSH

```bash
sudo firewall-cmd \
--permanent \
--add-service=ssh
```

---

## Open Web Server

```bash
sudo firewall-cmd \
--permanent \
--add-service=http
```

---

## Open HTTPS

```bash
sudo firewall-cmd \
--permanent \
--add-service=https
```

---

## Open Jenkins

```bash
sudo firewall-cmd \
--permanent \
--add-port=8080/tcp
```

---

## Open Tomcat

```bash
sudo firewall-cmd \
--permanent \
--add-port=8080/tcp
```

---

## Open MySQL

```bash
sudo firewall-cmd \
--permanent \
--add-service=mysql
```

---

## Allow Only Office IP

Use a Rich Rule:

```bash
sudo firewall-cmd \
--permanent \
--add-rich-rule='rule family="ipv4"
source address="192.168.10.10"
accept'
```

---

# 13. Hands-on Labs

## Lab 1

Check Firewalld status.

```bash
systemctl status firewalld
```

---

## Lab 2

List active zones.

```bash
firewall-cmd --get-active-zones
```

---

## Lab 3

List services.

```bash
firewall-cmd --list-services
```

---

## Lab 4

Open HTTP.

```bash
sudo firewall-cmd \
--permanent \
--add-service=http
```

Reload:

```bash
sudo firewall-cmd --reload
```

---

## Lab 5

Open port 8080.

```bash
sudo firewall-cmd \
--permanent \
--add-port=8080/tcp
```

---

## Lab 6

List open ports.

```bash
firewall-cmd --list-ports
```

---

## Lab 7

Add a Rich Rule.

```bash
sudo firewall-cmd \
--add-rich-rule='rule family="ipv4"
source address="192.168.1.100"
accept'
```

---

## Lab 8

Configure Port Forwarding.

```bash
sudo firewall-cmd \
--add-forward-port=port=8080:proto=tcp:toport=80
```

---

## Lab 9

Reload Firewalld.

```bash
sudo firewall-cmd --reload
```

---

# 14. Troubleshooting

## Firewalld Not Running

Check:

```bash
systemctl status firewalld
```

Start:

```bash
sudo systemctl start firewalld
```

---

## Rules Lost After Reboot

Use:

```bash
--permanent
```

Reload:

```bash
firewall-cmd --reload
```

---

## Port Still Closed

Verify:

```bash
firewall-cmd --list-ports
```

Also ensure:

- The application is listening (`ss -tulnp`)
- SELinux is not blocking the service
- Network routing and cloud security groups (if applicable) allow the traffic

---

## Wrong Zone

Check:

```bash
firewall-cmd --get-active-zones
```

---

# 15. Interview Questions

### What is Firewalld?

Firewalld is a dynamic firewall management service that controls network access using zones, services, ports, and rules.

---

### What command manages Firewalld?

```bash
firewall-cmd
```

---

### What is a Zone?

A zone is a predefined trust level that determines which network traffic is allowed for assigned interfaces or sources.

---

### Difference between Service and Port?

| Service | Port |
|----------|------|
| Named predefined rule (e.g., `http`) | Numeric TCP/UDP port (e.g., `80/tcp`) |
| Easier to manage | Used for custom applications |

---

### Runtime vs Permanent?

| Runtime | Permanent |
|----------|-----------|
| Active immediately | Saved across reboots |
| Lost after reboot | Requires `firewall-cmd --reload` after changes |

---

### Open Port 8080.

```bash
sudo firewall-cmd \
--permanent \
--add-port=8080/tcp

sudo firewall-cmd --reload
```

---

### Open HTTP Service.

```bash
sudo firewall-cmd \
--permanent \
--add-service=http

sudo firewall-cmd --reload
```

---

### List Active Zones.

```bash
firewall-cmd --get-active-zones
```

---

### What is a Rich Rule?

A Rich Rule provides advanced filtering based on conditions such as source IP, destination, ports, protocols, logging, and actions (accept/reject).

---

### Reload Firewalld.

```bash
sudo firewall-cmd --reload
```

---

# 16. Quick Revision

| Task | Command |
|------|---------|
| Check status | `systemctl status firewalld` |
| Start Firewalld | `systemctl start firewalld` |
| Enable at boot | `systemctl enable firewalld` |
| List zones | `firewall-cmd --get-zones` |
| Active zones | `firewall-cmd --get-active-zones` |
| Default zone | `firewall-cmd --get-default-zone` |
| List services | `firewall-cmd --list-services` |
| List ports | `firewall-cmd --list-ports` |
| Open service | `firewall-cmd --permanent --add-service=http` |
| Open port | `firewall-cmd --permanent --add-port=8080/tcp` |
| Remove service | `firewall-cmd --permanent --remove-service=http` |
| Remove port | `firewall-cmd --permanent --remove-port=8080/tcp` |
| Rich rules | `firewall-cmd --list-rich-rules` |
| Reload firewall | `firewall-cmd --reload` |

---

# Summary

- **Firewalld** is the default firewall manager on modern RHEL-based Linux systems.
- It uses **zones** to apply different trust levels to network interfaces and **services** to simplify firewall management.
- Administrators can open or close **ports**, create **rich rules** for advanced filtering, and configure **port forwarding**.
- Always understand the difference between **runtime** and **permanent** configurations, and remember to reload the firewall after permanent changes.
- Mastering Firewalld is essential for securing enterprise Linux servers and is a common topic in RHCSA/RHCE exams, DevOps roles, and Linux administration interviews.