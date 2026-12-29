**Where to look:** Start by inspecting `/etc/systemd/system/app-boot.slice` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/systemd/system/app-boot.slice` first to locate the drifted setting. Update the line so it enforces `Description=Slice boot` without deleting the rest of the file.
