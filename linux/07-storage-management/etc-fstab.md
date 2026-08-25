# /etc/fstab

## What is /etc/fstab?

`/etc/fstab` is the filesystem table.

It tells Linux which filesystems should be mounted automatically during boot.

---

## View fstab

```bash
cat /etc/fstab
```

Example:

```text
UUID=xxxx-xxxx  /data  xfs  defaults  0 0
```

---

## Test fstab

```bash
mount -a
```

If there is no error, the configuration is correct.

---

## Why is fstab Important?

- Automatic mounting
- Persistent mounts after reboot
- Mount local disks
- Mount NFS shares

---

## Interview Questions

- What is `/etc/fstab`?
- Which command checks for fstab errors?