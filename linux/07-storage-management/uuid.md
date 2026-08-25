# UUID

## What is UUID?

UUID (Universally Unique Identifier) is a unique identifier assigned to a partition.

Unlike device names (`/dev/sda1`), UUIDs remain consistent even if disk order changes.

---

## View UUIDs

```bash
blkid
```

Example:

```text
UUID="7b6f-1234"
```

---

## Why Use UUID?

- Reliable disk identification
- Prevents boot failures
- Used in `/etc/fstab`

---

## Interview Questions

- What is UUID?
- Why use UUID instead of `/dev/sda1`?