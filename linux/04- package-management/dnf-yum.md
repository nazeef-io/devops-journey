# DNF / YUM

## What is DNF?

DNF (Dandified YUM) is the default package manager in modern RHEL-based Linux distributions.

YUM is the older package manager, while DNF is its improved replacement.

DNF automatically:
- Resolves dependencies
- Downloads packages
- Installs software
- Updates packages
- Removes packages
- Manages repositories

---

## Common DNF Commands

Install a package:

```bash
dnf install nginx
```

Remove a package:

```bash
dnf remove nginx
```

Update all packages:

```bash
dnf update
```

Search for a package:

```bash
dnf search docker
```

View package information:

```bash
dnf info nginx
```

List installed packages:

```bash
dnf list installed
```

List enabled repositories:

```bash
dnf repolist
```

View repository details:

```bash
dnf repoinfo
```

Clean cache:

```bash
dnf clean all
```

Rebuild cache:

```bash
dnf makecache
```

View transaction history:

```bash
dnf history
```

---

## RPM vs DNF

| RPM | DNF |
|------|-----|
| Installs local RPM files | Installs packages from repositories |
| No dependency resolution | Automatically resolves dependencies |
| Limited package management | Complete package management |

> **Remember:** Use RPM for manual package management and DNF/YUM for everyday administration.