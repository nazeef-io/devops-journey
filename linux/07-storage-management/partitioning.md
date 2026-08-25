# Partitioning

## What is Partitioning?

Partitioning is the process of dividing a physical disk into multiple logical sections called **partitions**.

Each partition can have its own:
- File system
- Mount point
- Operating System
- Purpose

Example:

```text
Disk (100 GB)

├── /boot     (1 GB)
├── /         (30 GB)
├── /home     (50 GB)
└── Swap      (19 GB)
```

---

## Why Partition a Disk?

- Better organization
- Improved security
- Easier backup
- Separate operating systems
- Prevent one filesystem from filling the entire disk

---

## Common Commands

List disks:

```bash
lsblk
```

Show disk information:

```bash
fdisk -l
```

Create partitions:

```bash
fdisk /dev/sdb
```

Partition using GPT:

```bash
gdisk /dev/sdb
```

View partition table:

```bash
parted -l
```

---

## Interview Questions

- What is partitioning?
  
  Ans: Partitioning is the process of deviding physical disk into logical section of a disk.
- Difference between MBR and GPT?

Ans: Master boot record(MBR) and GUID partition Table are a way computer organize the partition on a storage drive. mbr is older lagacy standard with 2 tb limits and 4 maximum partition. while gpt is modern with more than 2 tb with 128 partitions.
  
- Which command lists partitions?
  
  Ans: lsblk