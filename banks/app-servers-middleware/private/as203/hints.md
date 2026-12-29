**Where to look:** Start by inspecting `/etc/pm2/analytics.json` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/pm2/analytics.json` first to locate the drifted setting. Update the line so it enforces `8703` without deleting the rest of the file.
