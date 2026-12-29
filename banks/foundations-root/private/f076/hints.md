**Where to look:** Start by inspecting `/var/backups/webroot.tar.gz` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Use `tar -czf /var/backups/webroot.tar.gz /var/www/html`.
