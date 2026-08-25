# GPG Keys

## What is a GPG Key?

A GPG (GNU Privacy Guard) key is used to verify that RPM packages are authentic and have not been modified or tampered with.

---

## Why Are GPG Keys Important?

- Verify package authenticity
- Prevent installation of malicious packages
- Ensure package integrity

---

## Import a GPG Key

```bash
rpm --import RPM-GPG-KEY
```

---

## List Installed GPG Keys

```bash
rpm -qa gpg-pubkey*
```

---

## Disable GPG Check (Not Recommended)

```ini
gpgcheck=0
```

> **Note:** Disabling GPG verification should only be done in testing environments, not in production.