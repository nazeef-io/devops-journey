# Repository Troubleshooting

## Common Commands

List enabled repositories:

```bash
dnf repolist
```

View repository details:

```bash
dnf repoinfo
```

Clear DNF cache:

```bash
dnf clean all
```

Rebuild repository cache:

```bash
dnf makecache
```

Check repository configuration:

```bash
cat /etc/yum.repos.d/*.repo
```

---

## Common Repository Issues

- Repository is disabled
- Incorrect `baseurl`
- Missing GPG key
- Internet or DNS issue
- Corrupted cache
- Dependency conflicts
- Repository server unavailable

---

## Troubleshooting Steps

1. Verify repository configuration.
2. Check internet connectivity.
3. Run `dnf clean all`.
4. Run `dnf makecache`.
5. Verify the GPG key is installed.
6. Check DNS resolution.
7. Review DNF error messages carefully.