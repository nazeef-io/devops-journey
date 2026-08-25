## 1. BIOS / UEFI

-   Firmware that runs after power on.
-   Initializes hardware (CPU, RAM, Disk).
-   Performs POST (Power-On Self-Test).
-   Finds a bootable device.
-   Loads **GRUB2**.

> **UEFI** is the modern replacement for BIOS (supports GPT, Secure
> Boot, faster boot).

## 2. GRUB2 (Bootloader)

-   Displays the boot menu.
-   Loads the Linux kernel.
-   Passes kernel parameters.
-   Loads **initramfs**.

**Important file:**

``` bash
/boot/grub2/grub.cfg
```

## 3. Linux Kernel

-   Core of the operating system.
-   Manages CPU, memory, processes, devices, filesystems, and
    networking.

``` bash
uname -r
```

## 4. initramfs

-   Temporary root filesystem loaded into RAM.
-   Loads drivers.
-   Mounts the real root filesystem.
-   Starts `systemd`.

## 5. systemd

-   First userspace process (**PID 1**).
-   Manages services and system startup.

``` bash
systemctl status httpd
systemctl restart httpd
systemctl enable httpd
ps -p 1
```

## 6. Rescue Mode

-   Used for maintenance and recovery.
-   Reset root password.
-   Repair filesystem.
-   Fix GRUB or `/etc/fstab`.

Boot parameter:

``` text
systemd.unit=rescue.target
```

## 7. Emergency Mode

-   Minimal recovery environment.
-   Used for severe boot failures.
-   Very few services are started.

Boot parameter:

``` text
systemd.unit=emergency.target
```

## 8. Kernel Parameters

Examples:

``` text
systemd.unit=rescue.target
systemd.unit=emergency.target
selinux=0
quiet
ro
```

## Boot Sequence

``` text
Power ON
 ↓
BIOS / UEFI
 ↓
GRUB2
 ↓
Linux Kernel
 ↓
initramfs
 ↓
systemd (PID 1)
 ↓
Services
 ↓
Login Prompt
```

## Rescue vs Emergency

  Rescue Mode               Emergency Mode
  ------------------------- ------------------------
  Maintenance mode          Critical recovery mode
  More services             Minimal services
  Root FS usually mounted   Often read-only
  Easier to work in         Severe boot failures

## Important Commands

``` bash
uname -r
ps -p 1
journalctl -b
journalctl -b -1
systemctl get-default
```

## Interview One-Liners

-   **BIOS/UEFI:** Initializes hardware and loads GRUB2.
-   **GRUB2:** Loads the Linux kernel and passes boot parameters.
-   **Kernel:** Core of Linux.
-   **initramfs:** Prepares the system before mounting the real root
    filesystem.
-   **systemd:** Init system (PID 1).
-   **Rescue Mode:** Maintenance and recovery.
-   **Emergency Mode:** Minimal recovery mode.
-   **Kernel Parameters:** Boot options passed from GRUB.