# Interview Questions

1. What is RPM?
2. What is the difference between RPM and DNF?
3. What is the difference between Source RPM and Binary RPM?
4. Why is DNF preferred over RPM?
5. What is a repository?
6. Where are repository configuration files stored?
7. What is a local repository?
8. Why do companies use local repositories?
9. What is a GPG key?
10. How do you troubleshoot a repository that is not working?

---

# Quick Revision

- **RPM** → Manages individual `.rpm` packages.
- **DNF/YUM** → Installs, updates, and removes software while automatically resolving dependencies.
- **Repository** → Storage location for software packages.
- **Local Repository** → Offline/internal package source.
- **GPG Key** → Verifies package authenticity.
- **Repository Files** → `/etc/yum.repos.d/`
- **Clean Cache** → `dnf clean all`
- **Rebuild Cache** → `dnf makecache`
- **View Repositories** → `dnf repolist`
- **View Package Info** → `dnf info <package>`