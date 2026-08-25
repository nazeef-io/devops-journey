# Ext4 File System

## What is Ext4?

Ext4 is the fourth extended filesystem used by Linux.

It is reliable, stable and widely supported.

---

## Features

- Journaling
- Fast
- Supports large files
- Can expand and shrink

---

## Create Ext4 Filesystem

```bash
mkfs.ext4 /dev/sdb1
```

Check filesystem:

```bash
fsck.ext4 /dev/sdb1
```

Resize filesystem:

```bash
resize2fs /dev/sdb1
```

---

## XFS vs Ext4

| XFS | Ext4 |
|------|------|
| Faster | More flexible |
| Cannot shrink | Can shrink |
| Enterprise workloads | General-purpose filesystem |

---

## Interview Questions

- Difference between XFS and Ext4?
  
  Ans: xfs is a high performing file system which is way faster enterprise ready but can't shrink. on the other hand ext4 is the fourth file system by a linux. it is reliable and used for general purpose.
- Which filesystem supports shrinking?
  
  Ans. Ext4