# LVM (Logical Volume Manager)

## What is LVM?

LVM allows flexible disk management by combining one or more physical disks into logical storage pools.

Advantages:
- Resize partitions without reboot
- Add storage easily
- Snapshots
- Better storage management

---

## LVM Components

```

Physical Disk → Physical Volume (PV)
↓
Volume Group (VG)
↓
Logical Volume (LV)
↓
Filesystem
↓
Mount Point

```

---

## Common Commands

Create Physical Volume:

```bash
pvcreate /dev/sdb
```

View PVs:

```bash
pvs
```

Create Volume Group:

```bash
vgcreate data_vg /dev/sdb
```

View VGs:

```bash
vgs
```

Create Logical Volume:

```bash
lvcreate -L 10G -n data_lv data_vg
```

View LVs:

```bash
lvs
```

Extend LV:

```bash
lvextend -L +5G /dev/data_vg/data_lv
```

---

## Interview Questions

- What is LVM?

  Ans: Logical volume manage is allows us to manage the one or more physical disk into logical storage pool.
- Difference between PV, VG and LV?
  
  ```bash 
  Ans: Physical volume, volume groups, logical volume are three core component of lvm.
  
  - Physical volume: 
     The actual physical hard disk.
  - volume groups:
      The storage pool.
  - logical volume:
     The virtual partition. LVs are carved out of the VG. They act exactly like traditional partitions where you format filesystems (like ext4 or xfs) and mount them, but they can be resized on the fly or span across multiple physical disks
  ```
  - 
- Why use LVM instead of normal partitions?
 Ans: unlike normal fixed size partitions. LVM abstract storage by creating a flexible layer between physical disks and filesystem.
