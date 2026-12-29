**Where to look:** Start by inspecting `/etc/systemd/system/sock-cache.socket` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/systemd/system/sock-cache.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9414` without deleting the rest of the file.
