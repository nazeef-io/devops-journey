# 03_Hostname_DNS.md

# Hostname & DNS (Linux Networking)

> **Objective:** Learn how Linux systems identify themselves on a network, how DNS works, how hostname resolution happens, and how to troubleshoot DNS issues.

---

# Table of Contents

1. What is Hostname?
2. hostname Command
3. /etc/hostname
4. /etc/hosts
5. DNS Concepts
6. DNS Resolution Process
7. /etc/resolv.conf
8. dig Command
9. nslookup Command
10. host Command
11. DNS Troubleshooting
12. Hands-on Labs
13. Interview Questions
14. Quick Revision

---

# 1. What is Hostname?

A **hostname** is the unique name assigned to a Linux machine on a network.

Think of it as the **computer's name**.

Example:

```text
server01
```

Instead of remembering

```
192.168.1.100
```

we use

```
server01
```

---

## Why Use Hostnames?

- Easy identification
- Easier server management
- Used in SSH
- Used in DNS
- Used in monitoring systems

---

## View Current Hostname

```bash
hostname
```

or

```bash
hostnamectl
```

Example:

```
server01
```

---

## Change Hostname

Temporarily

```bash
sudo hostname server01
```

Permanent

```bash
sudo hostnamectl set-hostname server01
```

Verify

```bash
hostnamectl
```

---

# 2. /etc/hostname

## What is /etc/hostname?

This file stores the **permanent hostname** of the Linux system.

View it:

```bash
cat /etc/hostname
```

Example

```text
server01
```

Edit

```bash
sudo vi /etc/hostname
```

or

```bash
sudo nano /etc/hostname
```

---

# 3. /etc/hosts

## What is /etc/hosts?

Before contacting a DNS server, Linux first checks the local file:

```text
/etc/hosts
```

It maps IP addresses to hostnames.

Example

```text
127.0.0.1 localhost
192.168.1.100 server01
192.168.1.101 database01
```

Meaning

```
server01
↓

192.168.1.100
```

---

## Why Use /etc/hosts?

- Local hostname resolution
- Testing
- Small environments
- Works without DNS

---

View file

```bash
cat /etc/hosts
```

Edit

```bash
sudo vi /etc/hosts
```

---

# 4. DNS Concepts

## What is DNS?

DNS stands for

**Domain Name System**

DNS converts:

```
google.com
```

into

```
142.250.xxx.xxx
```

Without DNS, we would have to remember IP addresses instead of names.

---

## Why Do We Need DNS?

Instead of typing

```
142.250.190.14
```

we simply type

```
google.com
```

DNS performs the translation.

---

## DNS Flow

```
User

↓

google.com

↓

DNS Resolver

↓

DNS Server

↓

Returns IP Address

↓

Browser Connects
```

---

## Common DNS Record Types

| Record | Purpose |
|----------|----------|
| A | Hostname → IPv4 |
| AAAA | Hostname → IPv6 |
| MX | Mail Server |
| CNAME | Alias |
| NS | Name Server |
| TXT | Verification/SPF |

---

# 5. /etc/resolv.conf

## What is /etc/resolv.conf?

This file tells Linux **which DNS server to use**.

View file

```bash
cat /etc/resolv.conf
```

Example

```text
nameserver 8.8.8.8
nameserver 1.1.1.1
```

Meaning

```
Primary DNS
↓

8.8.8.8

Secondary DNS
↓

1.1.1.1
```

---

## Change DNS

Example

```text
nameserver 8.8.8.8
```

or configure permanently using **nmcli**.

---

# 6. dig Command

## What is dig?

**dig (Domain Information Groper)** is the most powerful DNS troubleshooting command.

Install (if needed)

```bash
sudo dnf install bind-utils
```

Lookup

```bash
dig google.com
```

Lookup A record

```bash
dig google.com A
```

Lookup MX record

```bash
dig gmail.com MX
```

Short output

```bash
dig +short google.com
```

Reverse lookup

```bash
dig -x 8.8.8.8
```

---

# 7. nslookup

Lookup hostname

```bash
nslookup google.com
```

Lookup IP

```bash
nslookup 8.8.8.8
```

Specify DNS server

```bash
nslookup google.com 8.8.8.8
```

---

# 8. host Command

Simple DNS lookup.

Example

```bash
host google.com
```

Reverse lookup

```bash
host 8.8.8.8
```

---

# Comparison

| Command | Purpose |
|----------|----------|
| dig | Detailed DNS information |
| nslookup | DNS lookup |
| host | Simple lookup |

---

# DNS Troubleshooting

## Step 1

Check IP

```bash
ip addr
```

---

## Step 2

Check Gateway

```bash
ip route
```

---

## Step 3

Check DNS

```bash
cat /etc/resolv.conf
```

---

## Step 4

Ping Google DNS

```bash
ping 8.8.8.8
```

If this fails

➡ Network issue

---

## Step 5

Ping Domain

```bash
ping google.com
```

If IP works but hostname fails

➡ DNS issue

---

## Step 6

Use dig

```bash
dig google.com
```

---

## Step 7

Check hostname

```bash
hostnamectl
```

---

# Hands-on Labs

## Lab 1

Display hostname.

```bash
hostname
```

---

## Lab 2

Display detailed hostname information.

```bash
hostnamectl
```

---

## Lab 3

Change hostname permanently.

```bash
sudo hostnamectl set-hostname devops-server
```

Verify

```bash
hostnamectl
```

---

## Lab 4

View hostname file.

```bash
cat /etc/hostname
```

---

## Lab 5

View hosts file.

```bash
cat /etc/hosts
```

Add

```text
192.168.1.100 devops-server
```

Test

```bash
ping devops-server
```

---

## Lab 6

View DNS server.

```bash
cat /etc/resolv.conf
```

---

## Lab 7

Query Google DNS.

```bash
dig google.com
```

---

## Lab 8

Query using nslookup.

```bash
nslookup google.com
```

---

## Lab 9

Use host.

```bash
host google.com
```

---

## Lab 10

Perform reverse lookup.

```bash
host 8.8.8.8
```

---

# Interview Questions

### What is a hostname?

A hostname is the unique name assigned to a Linux system for identification on a network.

---

### Which file stores the hostname?

```text
/etc/hostname
```

---

### Which file maps IP addresses to hostnames?

```text
/etc/hosts
```

---

### What is DNS?

DNS (Domain Name System) translates domain names into IP addresses.

---

### Which file stores DNS server information?

```text
/etc/resolv.conf
```

---

### Difference between `/etc/hosts` and DNS?

`/etc/hosts` is a local file used for hostname resolution.

DNS is a centralized service that resolves hostnames over the network.

---

### Which command changes the hostname permanently?

```bash
hostnamectl set-hostname server01
```

---

### Difference between `dig`, `nslookup`, and `host`?

- **dig** → Detailed DNS information and troubleshooting.
- **nslookup** → Query DNS records.
- **host** → Simple hostname and reverse lookups.

---

### How do you troubleshoot a DNS issue?

1. Check IP address.
2. Check default gateway.
3. Check `/etc/resolv.conf`.
4. Ping `8.8.8.8`.
5. Ping a domain name.
6. Use `dig` or `nslookup`.
7. Verify `/etc/hosts` and hostname configuration.

---

# Quick Revision

- **Hostname** → Computer name.
- **Change Hostname** → `hostnamectl set-hostname`
- **Hostname File** → `/etc/hostname`
- **Hosts File** → `/etc/hosts`
- **DNS** → Converts names to IP addresses.
- **DNS Config File** → `/etc/resolv.conf`
- **dig** → Detailed DNS lookup.
- **nslookup** → DNS query tool.
- **host** → Simple DNS lookup.
- **Local Resolution** → `/etc/hosts`
- **Remote Resolution** → DNS Server.
```