# RPM (Red Hat Package Manager)

## What is RPM?

RPM (Red Hat Package Manager) is the package format and package management tool used in Red Hat-based Linux distributions such as CentOS, RHEL, Rocky Linux, AlmaLinux, and Fedora.

An RPM package contains:
- Software files
- Version information
- Dependencies
- Configuration files
- Installation scripts
- GPG signature

Example:
```text
httpd-2.4.57-5.el9.x86_64.rpm
```

---

## Source RPM vs Binary RPM

| Binary RPM | Source RPM |
|------------|------------|
| Ready to install | Contains source code |
| Extension: `.rpm` | Extension: `.src.rpm` |
| No compilation required | Must be compiled |
| Used by users/admins | Used by developers |

---

## Common RPM Commands

### Install a package

```bash
rpm -ivh package.rpm
```

Options:
- `-i` → Install
- `-v` → Verbose output
- `-h` → Progress bar

---

### Upgrade a package

```bash
rpm -Uvh package.rpm
```

---

### Remove a package

```bash
rpm -e package_name
```

---

### Query installed packages

List all installed packages:

```bash
rpm -qa
```

Check if a package is installed:

```bash
rpm -q nginx
```

Package information:

```bash
rpm -qi nginx
```

List files installed by a package:

```bash
rpm -ql nginx
```

Find which package owns a file:

```bash
rpm -qf /usr/bin/vim
```

---

### Verify Package Integrity

```bash
rpm -V nginx
```

> **No output** means the package has not been modified.

---

## Limitation of RPM

RPM **does not automatically resolve dependencies**.

Example:

```text
Error: Failed dependencies
libssl.so is needed by nginx
```

For automatic dependency resolution, use **DNF/YUM**.