# Swap

## What is Swap?

Swap is disk space used as virtual memory when RAM becomes full.

It helps prevent applications from crashing due to insufficient memory.

---

## Check Swap

```bash
swapon --show
```

or

```bash
free -h
```

---

## Enable Swap

```bash
swapon /swapfile
```

Disable Swap

```bash
swapoff /swapfile
```

---

## Why Use Swap?

- Prevent Out of Memory (OOM)
- Hibernate support
- Extra virtual memory

---

## Interview Questions

- What is Swap?
- Difference between RAM and Swap?