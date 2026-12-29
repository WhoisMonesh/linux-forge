**Where to look:** Start by inspecting `/etc/php/8.3/fpm/pool.d/downloads.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/php/8.3/fpm/pool.d/downloads.conf` first to locate the drifted setting. Update the line so it enforces `8762` without deleting the rest of the file.
