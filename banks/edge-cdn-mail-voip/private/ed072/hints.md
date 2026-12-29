**Where to look:** Start by inspecting `/etc/dovecot/conf.d/90-batch.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/dovecot/conf.d/90-batch.conf` first to locate the drifted setting. Update the line so it enforces `namespace batch` without deleting the rest of the file.
