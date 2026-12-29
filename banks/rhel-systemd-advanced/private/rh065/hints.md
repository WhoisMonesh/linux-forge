**Where to look:** Start by inspecting `/etc/systemd/system/watch-alert.path` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/systemd/system/watch-alert.path` first to locate the drifted setting. Update the line so it enforces `PathChanged=/opt/watch/alert` without deleting the rest of the file.
