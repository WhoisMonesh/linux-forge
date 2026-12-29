**Where to look:** Start by inspecting `/etc/redis/conf.d/dashboard.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the drop-in config with `grep -n` and check parameter names/units before saving.

---

**Fix strategy:** Inspect `/etc/redis/conf.d/dashboard.conf` first to locate the drifted setting. Update the line so it enforces `bind 127.0.0.1` without deleting the rest of the file.
