# XFS File System

## What is XFS?

XFS is a high-performance 64-bit journaling filesystem developed by SGI.

It is the default filesystem in RHEL, CentOS, Rocky Linux and AlmaLinux.

---

## Features

- Very fast
- Supports large files
- Journaling
- Online expansion
- Enterprise ready

---

## Create XFS Filesystem

```bash
mkfs.xfs /dev/sdb1
```

Check filesystem:

```bash
xfs_info /dev/sdb1
```

Grow filesystem:

```bash
xfs_growfs /data
```

---

## Limitations

- Cannot shrink
- Must be expanded while mounted

---

## Interview Questions

- What is XFS?
- Can XFS be shrunk?