# SELinux (Security-Enhanced Linux)

> **Objective:** Learn how SELinux protects Linux systems by enforcing Mandatory Access Control (MAC). Understand SELinux modes, security contexts, labels, booleans, and troubleshooting techniques commonly used in enterprise Linux environments.

---

# Table of Contents

1. What is SELinux?
2. SELinux Modes
3. SELinux Architecture
4. Security Contexts
5. Labels
6. Common SELinux Commands
7. Changing Contexts (`chcon`)
8. Restoring Default Contexts (`restorecon`)
9. Managing SELinux Policies (`semanage`)
10. SELinux Booleans
11. SELinux Troubleshooting
12. Enterprise Use Cases
13. Hands-on Labs
14. Interview Questions
15. Quick Revision

---

# 1. What is SELinux?

**SELinux (Security-Enhanced Linux)** is a Linux kernel security module that provides **Mandatory Access Control (MAC)**.

Unlike traditional Linux permissions (DAC), SELinux enforces security policies that define **what a process is allowed to access**, even if it runs as the root user.

---

## Why SELinux?

Without SELinux:

- If an attacker compromises a service (e.g., Apache), they may gain access to sensitive files.

With SELinux:

- Even if Apache is compromised, it can only access files explicitly allowed by the SELinux policy.

This limits the damage caused by security breaches.

---

## DAC vs MAC

| DAC (Discretionary Access Control) | MAC (Mandatory Access Control) |
|------------------------------------|--------------------------------|
| Controlled by file owner | Controlled by SELinux policy |
| Root can bypass permissions | Even root is restricted by policy |
| Uses `chmod`, `chown` | Uses security contexts and policies |

---

# 2. SELinux Modes

SELinux can operate in three modes:

| Mode | Description |
|------|-------------|
| **Enforcing** | SELinux policies are enforced. Unauthorized actions are blocked and logged. |
| **Permissive** | Violations are logged but not blocked. Useful for testing. |
| **Disabled** | SELinux is completely turned off. Not recommended for production. |

---

## Check Current Mode

```bash
getenforce
```

Example:

```text
Enforcing
```

---

## Display Detailed Status

```bash
sestatus
```

Example:

```text
SELinux status:                 enabled
Current mode:                   enforcing
Policy from config file:        targeted
```

---

## Temporarily Change Mode

Switch to Permissive:

```bash
sudo setenforce 0
```

Switch back to Enforcing:

```bash
sudo setenforce 1
```

> **Note:** `setenforce` changes the mode temporarily. The change is lost after reboot.

---

## Permanently Change Mode

Edit:

```bash
sudo vi /etc/selinux/config
```

Example:

```text
SELINUX=enforcing
```

Possible values:

```text
SELINUX=enforcing
SELINUX=permissive
SELINUX=disabled
```

Reboot for changes to take effect.

---

# 3. SELinux Architecture

```text
User/Application
        │
        ▼
Linux Permissions (DAC)
        │
        ▼
SELinux Policy (MAC)
        │
        ▼
Kernel
        │
        ▼
File / Process Access
```

Before a process accesses a file:

1. Linux checks traditional permissions.
2. SELinux checks its security policy.
3. Access is granted only if **both** checks allow it.

---

# 4. Security Contexts

Every file, directory, and process has a **security context**.

Format:

```text
user:role:type:level
```

Example:

```text
system_u:object_r:httpd_sys_content_t:s0
```

Meaning:

| Field | Description |
|--------|-------------|
| `user` | SELinux user |
| `role` | SELinux role |
| `type` | Security type (most important) |
| `level` | MLS/MCS security level |

The **type** determines what resources a process can access.

---

# 5. Labels

SELinux labels are the security contexts assigned to files and processes.

---

## View File Labels

```bash
ls -Z
```

Example:

```text
-rw-r--r-- root root system_u:object_r:httpd_sys_content_t:s0 index.html
```

---

## View Process Labels

```bash
ps -Z
```

Example:

```text
system_u:system_r:httpd_t:s0
```

---

# 6. Common SELinux Commands

## Check Current Mode

```bash
getenforce
```

---

## Display SELinux Status

```bash
sestatus
```

---

## View File Contexts

```bash
ls -Z
```

---

## View Process Contexts

```bash
ps -Z
```

---

# 7. Changing Contexts (`chcon`)

The `chcon` command temporarily changes the SELinux context of a file.

### Syntax

```bash
chcon -t TYPE FILE
```

Example:

```bash
sudo chcon -t httpd_sys_content_t /var/www/html/index.html
```

Verify:

```bash
ls -Z /var/www/html/index.html
```

> **Note:** Changes made with `chcon` are **not persistent** and may be lost after a relabel.

---

# 8. Restoring Default Contexts (`restorecon`)

`restorecon` restores the default SELinux context based on the system policy.

Example:

```bash
sudo restorecon -v /var/www/html/index.html
```

Restore an entire directory recursively:

```bash
sudo restorecon -Rv /var/www/html
```

---

# 9. Managing SELinux Policies (`semanage`)

`semanage` is used to manage persistent SELinux policy settings.

---

## View File Context Rules

```bash
sudo semanage fcontext -l
```

---

## Add a Persistent Context

```bash
sudo semanage fcontext -a -t httpd_sys_content_t "/web(/.*)?"
```

Apply the label:

```bash
sudo restorecon -Rv /web
```

---

## List SELinux Ports

```bash
sudo semanage port -l
```

---

## Add a Port

Example:

```bash
sudo semanage port -a -t http_port_t -p tcp 8080
```

---

# 10. SELinux Booleans

Booleans allow administrators to enable or disable specific SELinux behaviors **without modifying policies**.

---

## View All Booleans

```bash
getsebool -a
```

---

## View a Specific Boolean

```bash
getsebool httpd_enable_homedirs
```

---

## Enable a Boolean Temporarily

```bash
sudo setsebool httpd_enable_homedirs on
```

---

## Enable Permanently

```bash
sudo setsebool -P httpd_enable_homedirs on
```

---

## Common Booleans

| Boolean | Purpose |
|----------|---------|
| `httpd_enable_homedirs` | Allow Apache to serve user home directories |
| `httpd_can_network_connect` | Allow Apache to make outbound network connections |
| `ftpd_full_access` | Give FTP server broader access |

---

# 11. SELinux Troubleshooting

## Check Current Mode

```bash
getenforce
```

---

## View SELinux Logs

```bash
sudo journalctl | grep AVC
```

or

```bash
sudo ausearch -m avc
```

---

## Temporarily Disable Enforcement

```bash
sudo setenforce 0
```

If the application works, the issue is likely related to SELinux policy.

---

## Restore Default Labels

```bash
sudo restorecon -Rv /var/www/html
```

---

## Check File Context

```bash
ls -Z
```

---

## Verify Booleans

```bash
getsebool -a
```

---

# 12. Enterprise Use Cases

### Configure a Web Server

Assign the correct context:

```bash
sudo chcon -t httpd_sys_content_t /var/www/html/index.html
```

---

### Host Website on a Custom Directory

```bash
sudo semanage fcontext -a -t httpd_sys_content_t "/web(/.*)?"
sudo restorecon -Rv /web
```

---

### Allow Apache to Use Port 8080

```bash
sudo semanage port -a -t http_port_t -p tcp 8080
```

---

### Allow Apache Outbound Connections

```bash
sudo setsebool -P httpd_can_network_connect on
```

---

### Investigate Access Denied Errors

```bash
journalctl | grep AVC
```

---

# 13. Hands-on Labs

## Lab 1

Check SELinux mode.

```bash
getenforce
```

---

## Lab 2

Display detailed status.

```bash
sestatus
```

---

## Lab 3

View file contexts.

```bash
ls -Z /var/www/html
```

---

## Lab 4

View process contexts.

```bash
ps -Z
```

---

## Lab 5

Change a file context.

```bash
sudo chcon -t httpd_sys_content_t test.html
```

---

## Lab 6

Restore default context.

```bash
sudo restorecon -v test.html
```

---

## Lab 7

List SELinux booleans.

```bash
getsebool -a
```

---

## Lab 8

Enable a boolean permanently.

```bash
sudo setsebool -P httpd_can_network_connect on
```

---

## Lab 9

View SELinux logs.

```bash
journalctl | grep AVC
```

---

# 14. Interview Questions

### What is SELinux?

SELinux is a Linux security module that enforces **Mandatory Access Control (MAC)** to protect the system from unauthorized access.

---

### Difference between DAC and MAC?

| DAC | MAC |
|------|-----|
| Controlled by file owner | Controlled by security policy |
| Root can bypass permissions | Even root is restricted |
| Uses Linux permissions | Uses SELinux policies |

---

### What are the three SELinux modes?

- Enforcing
- Permissive
- Disabled

---

### Check SELinux status.

```bash
sestatus
```

---

### Check current mode.

```bash
getenforce
```

---

### View SELinux labels.

```bash
ls -Z
```

---

### View process contexts.

```bash
ps -Z
```

---

### Difference between `chcon` and `restorecon`?

| chcon | restorecon |
|--------|------------|
| Temporarily changes a file's context | Restores the default context defined by policy |
| Changes may be lost after relabel | Persistent according to policy |

---

### What is `semanage`?

A tool used to manage persistent SELinux policy settings, including file contexts, ports, and booleans.

---

### What are SELinux Booleans?

Boolean switches that enable or disable optional SELinux policy behavior without rewriting the policy.

---

# 15. Quick Revision

| Task | Command |
|------|----------|
| Check mode | `getenforce` |
| Display status | `sestatus` |
| View file labels | `ls -Z` |
| View process labels | `ps -Z` |
| Change context | `chcon -t TYPE FILE` |
| Restore default context | `restorecon -Rv PATH` |
| List file contexts | `semanage fcontext -l` |
| List ports | `semanage port -l` |
| Add port | `semanage port -a -t http_port_t -p tcp PORT` |
| List booleans | `getsebool -a` |
| Set boolean | `setsebool -P BOOLEAN on` |
| View SELinux logs | `journalctl | grep AVC` |

---

# Summary

- **SELinux** provides **Mandatory Access Control (MAC)**, adding an extra layer of security beyond standard Linux file permissions.
- It operates in **Enforcing**, **Permissive**, or **Disabled** mode.
- Every file and process has a **security context** (label) that determines what it can access.
- Tools such as `getenforce`, `sestatus`, `ls -Z`, `ps -Z`, `chcon`, `restorecon`, `semanage`, and `setsebool` are essential for managing and troubleshooting SELinux.
- Understanding SELinux is critical for securing enterprise Linux systems and is a common topic in RHCSA/RHCE exams and Linux administration interviews.