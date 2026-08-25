# Mounting

## What is Mounting?

Mounting is the process of attaching a filesystem to a directory so users can access it.

Example:

```text
/dev/sdb1
      │
      ▼
   /data
```

---

## Mount Filesystem

```bash
mount /dev/sdb1 /data
```

Unmount Filesystem

```bash
umount /data
```

View mounted filesystems

```bash
mount
```

or

```bash
df -h
```

---

## Interview Questions

- What is mounting?
- Difference between mount and unmount?