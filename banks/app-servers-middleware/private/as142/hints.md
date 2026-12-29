**Where to look:** Start by inspecting `/etc/gunicorn.d/downloads.py` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/gunicorn.d/downloads.py` first to locate the drifted setting. Update the line so it enforces `8642` without deleting the rest of the file.
