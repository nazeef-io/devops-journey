# 01_IP_Configuration.md

# IP Configuration (Linux Networking)

> **Objective:** Learn IPv4 fundamentals, IP addressing, CIDR notation, Linux networking commands, and troubleshooting from a DevOps/Linux Administrator perspective.

---

# Table of Contents

1. What is an IP Address?
2. IPv4 Fundamentals
3. Public vs Private IP
4. Static vs Dynamic IP
5. CIDR Notation
6. Linux `ip` Command
7. `ip addr`
8. `ip link`
9. `ip route`
10. Network Troubleshooting
11. Hands-on Labs
12. Interview Questions
13. Quick Revision

---

# 1. What is an IP Address?

An IP (Internet Protocol) address is a unique identifier assigned to a device on a network. It allows devices to communicate with each other.

Think of it like a house address.

- House Address → Home
- IP Address → Computer

Without an IP address, devices cannot communicate over a network.

Example:

```text
192.168.1.10
```

---

# 2. IPv4 Fundamentals

IPv4 is a **32-bit** address divided into **4 octets**.

Example:

```text
192.168.10.25
```

Each octet ranges from:

```text
0 - 255
```

Example:

```
192 .168 .10 .25
 |     |    |   |
Octet Octet Octet Octet
```

---

## IPv4 Classes (Basic Knowledge)

| Class | Range | Default Mask |
|--------|-------|--------------|
| A | 1 - 126 | 255.0.0.0 |
| B | 128 - 191 | 255.255.0.0 |
| C | 192 - 223 | 255.255.255.0 |

> Modern networking uses **CIDR** instead of classes, but interviewers may still ask about them.

---

# Private IP Ranges

These addresses are used inside private networks.

| Range | CIDR |
|--------|------|
| 10.0.0.0 | /8 |
| 172.16.0.0 – 172.31.255.255 | /12 |
| 192.168.0.0 – 192.168.255.255 | /16 |

---

# Public vs Private IP

| Public IP | Private IP |
|------------|------------|
| Internet accessible | Internal network only |
| Assigned by ISP | Assigned by Router/Admin |
| Globally unique | Can be reused |

Example:

Public:

```
103.22.44.15
```

Private:

```
192.168.1.100
```

---

# 3. Static vs Dynamic IP

## Static IP

A manually assigned IP address.

Advantages:

- Never changes
- Good for servers
- Stable

Example:

```
192.168.1.50
```

---

## Dynamic IP

Automatically assigned using DHCP.

Advantages

- Easy management
- Automatic assignment

Disadvantages

- May change after reboot.

---

# Static vs Dynamic

| Static | Dynamic |
|----------|---------|
| Manual | Automatic |
| Permanent | Temporary |
| Best for Servers | Best for Clients |

---

# 4. CIDR Notation

CIDR = Classless Inter-Domain Routing

Instead of writing:

```
255.255.255.0
```

we write

```
/24
```

Examples

| CIDR | Subnet Mask |
|-------|-------------|
| /8 |255.0.0.0 |
| /16 |255.255.0.0 |
| /24 |255.255.255.0 |
| /25 |255.255.255.128 |
| /26 |255.255.255.192 |

Example

```
192.168.1.100/24
```

means

```
IP Address
192.168.1.100

Subnet Mask
255.255.255.0
```

---

# Important Networking Terms

Network Address

```
192.168.1.0
```

Broadcast Address

```
192.168.1.255
```

Gateway

```
192.168.1.1
```

Host

```
192.168.1.100
```

---

# 5. Linux ip Command

The `ip` command is the modern networking tool.

Older command:

```
ifconfig
```

Modern command:

```bash
ip
```

---

# ip addr

Shows IP addresses assigned to interfaces.

```bash
ip addr
```

Shortcut

```bash
ip a
```

Example Output

```
2: ens33
    inet 192.168.1.100/24
```

Assign temporary IP

```bash
sudo ip addr add 192.168.1.50/24 dev ens33
```

Delete IP

```bash
sudo ip addr del 192.168.1.50/24 dev ens33
```

---

# ip link

Shows network interfaces.

```bash
ip link
```

Bring interface up

```bash
sudo ip link set ens33 up
```

Bring interface down

```bash
sudo ip link set ens33 down
```

---

# ip route

Display routing table

```bash
ip route
```

Example

```
default via 192.168.1.1 dev ens33
```

Add default gateway

```bash
sudo ip route add default via 192.168.1.1
```

Delete gateway

```bash
sudo ip route del default
```

---

# Useful Commands

Current IP

```bash
hostname -I
```

Show interfaces

```bash
ip a
```

Show routes

```bash
ip route
```

Show MAC Address

```bash
ip link
```

---

# Network Troubleshooting

## Check Interface

```bash
ip link
```

---

## Check IP

```bash
ip addr
```

---

## Check Gateway

```bash
ip route
```

---

## Test Connectivity

```bash
ping 8.8.8.8
```

---

## Test DNS

```bash
ping google.com
```

If

```
ping 8.8.8.8
```

works but

```
ping google.com
```

fails

➡ DNS issue.

---

## Check Open Ports

```bash
ss -tuln
```

---

## Check Network Statistics

```bash
ip -s link
```

---

# Hands-on Labs

## Lab 1

Display your IP Address.

```bash
ip addr
```

---

## Lab 2

Display routing table.

```bash
ip route
```

---

## Lab 3

Bring interface down.

```bash
sudo ip link set ens33 down
```

Bring it back.

```bash
sudo ip link set ens33 up
```

---

## Lab 4

Assign temporary IP.

```bash
sudo ip addr add 192.168.1.200/24 dev ens33
```

Verify

```bash
ip addr
```

Remove it.

```bash
sudo ip addr del 192.168.1.200/24 dev ens33
```

---

## Lab 5

Ping gateway.

```bash
ping 192.168.1.1
```

---

## Lab 6

Ping Google DNS.

```bash
ping 8.8.8.8
```

---

## Lab 7

Display network statistics.

```bash
ip -s link
```

---

# Interview Questions

### What is an IP address?

A unique address used to identify a device on a network.

---

### Difference between Static and Dynamic IP?

Static IP is manually assigned and remains fixed.

Dynamic IP is automatically assigned by DHCP and may change.

---

### What is CIDR?

CIDR (Classless Inter-Domain Routing) is a method of representing an IP address and its subnet mask using a suffix like `/24`.

---

### Difference between `ifconfig` and `ip`?

`ifconfig` is an older networking tool.

`ip` is the modern replacement and supports advanced networking features.

---

### How do you display your IP address?

```bash
ip addr
```

---

### How do you display routing information?

```bash
ip route
```

---

### How do you bring a network interface down?

```bash
ip link set ens33 down
```

---

### Which command shows network interfaces?

```bash
ip link
```

---

### Which command shows network statistics?

```bash
ip -s link
```

---

# Quick Revision

- IPv4 = 32-bit address
- Private IP = Internal network
- Public IP = Internet
- Static IP = Manual
- Dynamic IP = DHCP
- `/24` = `255.255.255.0`
- `ip addr` = Show IP addresses
- `ip link` = Show/manage interfaces
- `ip route` = Show routing table
- `ping` = Test connectivity
- `ss -tuln` = Show listening ports
- `hostname -I` = Display current IP