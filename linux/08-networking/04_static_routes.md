# 04_Static_Routes.md

# Static Routing in Linux

> **Objective:** Learn routing concepts, default gateways, static routes, persistent routes, troubleshooting, and hands-on labs from a Linux Administrator/DevOps perspective.

---

# Table of Contents

1. What is Routing?
2. Routing Concepts
3. Routing Table
4. Default Gateway
5. Static Routes
6. Persistent Static Routes
7. Useful Commands
8. Hands-on Labs
9. Troubleshooting
10. Interview Questions
11. Quick Revision

---

# 1. What is Routing?

Routing is the process of forwarding network packets from one network to another using a **router** or the Linux kernel's routing table.

Without routing, devices can communicate only within their own network.

Example:

```text
PC1 (192.168.1.10)
        │
        │
        ▼
Router (192.168.1.1)
        │
        │
        ▼
Internet
```

---

# Why Do We Need Routing?

Routing allows communication between different networks.

Example:

```text
Network A
192.168.1.0/24

↓

Router

↓

Network B
10.0.0.0/24
```

Without routing, devices in different networks cannot communicate.

---

# 2. Routing Concepts

Every Linux system maintains a **Routing Table**.

The routing table tells the operating system:

> **"If you want to reach Network X, send packets through Interface Y or Gateway Z."**

---

## Example Routing Table

```text
Destination     Gateway         Interface

192.168.1.0     Direct          ens33
10.10.10.0      192.168.1.1     ens33
default         192.168.1.1     ens33
```

---

## Types of Routes

### Connected Route

Automatically created when an interface receives an IP address.

Example:

```text
192.168.1.0/24 dev ens33
```

---

### Static Route

Manually configured by the administrator.

Example:

```text
10.10.10.0/24 via 192.168.1.1
```

---

### Default Route

Used when no other route matches.

Usually points to the Internet router.

Example:

```text
default via 192.168.1.1
```

---

# 3. Routing Table

Display routing table:

```bash
ip route
```

Example Output

```text
default via 192.168.1.1 dev ens33

192.168.1.0/24 dev ens33 proto kernel scope link src 192.168.1.100
```

---

Older command:

```bash
route -n
```

---

# Understanding the Output

```text
default via 192.168.1.1 dev ens33
```

Meaning

| Field | Meaning |
|--------|----------|
| default | Unknown destinations |
| via | Gateway |
| 192.168.1.1 | Router |
| dev ens33 | Interface |

---

# 4. Default Gateway

## What is a Default Gateway?

A **Default Gateway** is the router that forwards packets to networks outside the local subnet.

Example

```text
PC
192.168.1.100

↓

Gateway

192.168.1.1

↓

Internet
```

Without a default gateway, the system cannot access other networks or the Internet.

---

## View Default Gateway

```bash
ip route
```

Output

```text
default via 192.168.1.1 dev ens33
```

---

## Add Default Gateway

```bash
sudo ip route add default via 192.168.1.1
```

---

## Delete Default Gateway

```bash
sudo ip route del default
```

---

# 5. Static Routes

## What is a Static Route?

A static route is a route manually added by the administrator.

Used when a specific network must be reached through a particular gateway.

---

## Network Diagram

```text
PC
192.168.1.100

↓

Gateway
192.168.1.1

↓

Network
10.10.10.0/24
```

---

## Add Static Route

```bash
sudo ip route add 10.10.10.0/24 via 192.168.1.1
```

Meaning

> To reach **10.10.10.0/24**, send packets to **192.168.1.1**.

---

## Verify

```bash
ip route
```

---

## Delete Route

```bash
sudo ip route del 10.10.10.0/24
```

---

# 6. Persistent Static Routes

Routes added with the `ip route add` command are **temporary**.

They disappear after a reboot.

To make them persistent, configure them using **NetworkManager (nmcli)** or by editing the network configuration.

---

## Add Persistent Route (nmcli)

```bash
sudo nmcli connection modify "Wired connection 1" +ipv4.routes "10.10.10.0/24 192.168.1.1"
```

Restart the connection:

```bash
nmcli connection down "Wired connection 1"
```

```bash
nmcli connection up "Wired connection 1"
```

---

## Verify

```bash
ip route
```

---

# Useful Commands

Show routing table

```bash
ip route
```

Show interface addresses

```bash
ip addr
```

Show interfaces

```bash
ip link
```

Display gateway

```bash
ip route | grep default
```

Ping gateway

```bash
ping 192.168.1.1
```

Trace packet path

```bash
tracepath google.com
```

or

```bash
traceroute google.com
```

---

# Hands-on Labs

## Lab 1

View routing table.

```bash
ip route
```

---

## Lab 2

Display default gateway.

```bash
ip route | grep default
```

---

## Lab 3

Delete default gateway.

```bash
sudo ip route del default
```

Try:

```bash
ping 8.8.8.8
```

Observe what happens.

Restore the gateway:

```bash
sudo ip route add default via 192.168.1.1
```

---

## Lab 4

Add a static route.

```bash
sudo ip route add 10.10.10.0/24 via 192.168.1.1
```

Verify:

```bash
ip route
```

Delete it:

```bash
sudo ip route del 10.10.10.0/24
```

---

## Lab 5

Configure a persistent route using **nmcli**.

Verify after restarting the connection.

---

## Lab 6

Ping your gateway.

```bash
ping 192.168.1.1
```

---

## Lab 7

Trace the route to Google.

```bash
tracepath google.com
```

or

```bash
traceroute google.com
```

---

# Troubleshooting

## Problem 1

### Cannot access the Internet

Check:

```bash
ip route
```

Is there a default gateway?

---

## Problem 2

### Cannot reach another subnet

Check:

```bash
ip route
```

Verify that a route exists for the destination network.

---

## Problem 3

### Gateway unreachable

Ping the gateway.

```bash
ping 192.168.1.1
```

---

## Problem 4

### Interface is down

```bash
ip link
```

Bring it up:

```bash
sudo ip link set ens33 up
```

---

## Problem 5

### Wrong IP address

Check:

```bash
ip addr
```

---

## Problem 6

### DNS issue

Test:

```bash
ping 8.8.8.8
```

If this works but:

```bash
ping google.com
```

fails, the problem is DNS, not routing.

---

# Interview Questions

### What is routing?

Routing is the process of forwarding packets between different networks.

---

### What is a routing table?

A routing table contains routes that tell the Linux kernel where to send network packets.

---

### What is the default gateway?

The default gateway is the router used to reach destinations outside the local network.

---

### How do you display the routing table?

```bash
ip route
```

---

### How do you add a static route?

```bash
ip route add 10.10.10.0/24 via 192.168.1.1
```

---

### How do you delete a static route?

```bash
ip route del 10.10.10.0/24
```

---

### Are routes added with `ip route` permanent?

No.

They are temporary and disappear after reboot.

---

### How do you make a route persistent?

Configure it using **NetworkManager (nmcli)** or the network configuration files.

---

### Which command displays the default gateway?

```bash
ip route | grep default
```

---

### Difference between a connected route and a static route?

- **Connected Route:** Created automatically when an interface is assigned an IP address.
- **Static Route:** Manually configured by the administrator.

---

# Quick Revision

- **Routing** → Forwarding packets between networks.
- **Routing Table** → `ip route`
- **Default Gateway** → Router to external networks.
- **Connected Route** → Automatically created.
- **Static Route** → Manually added.
- **Add Route** → `ip route add`
- **Delete Route** → `ip route del`
- **Temporary Routes** → Lost after reboot.
- **Persistent Routes** → Configure with `nmcli`.
- **Gateway Check** → `ip route | grep default`
- **Troubleshooting** → `ip addr`, `ip link`, `ip route`, `ping`, `tracepath`