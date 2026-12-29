**Where to look:** Start by inspecting `/var/www/marketing` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Apply `chown root:www-data /var/www/marketing && chmod 0755 /var/www/marketing`.
