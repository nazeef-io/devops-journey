# Local Repository

## What is a Local Repository?

A local repository is a repository stored on:
- Local disk
- Mounted ISO
- Internal company server

It allows package installation **without an internet connection**.

---

## Why Do Companies Use Local Repositories?

- Better security
- No internet required
- Faster package installation
- Saves bandwidth
- Standardized package versions
- Supports offline servers

---

## Repository Configuration Files

Repository files are stored in:

```text
/etc/yum.repos.d/
```

---

## Example Repository Configuration

```ini
[BaseOS]
name=Local BaseOS
baseurl=file:///mnt/cdrom/BaseOS
enabled=1
gpgcheck=0
```

---

## Build Repository Cache

```bash
dnf clean all
dnf makecache
```

---

## View Available Repositories

```bash
dnf repolist
```