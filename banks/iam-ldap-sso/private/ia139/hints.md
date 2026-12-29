**Where to look:** Start by inspecting `/etc/sssd/conf.d/cache.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/sssd/conf.d/cache.conf` first to locate the drifted setting. Update the line so it enforces `[domain/cache.internal]` without deleting the rest of the file. Remember to set mode `0600` with `chmod`.
