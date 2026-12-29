**Where to look:** Start by inspecting `/opt/sre/runbooks/img.md` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/sre/runbooks/img.md` first to locate the drifted setting. Update the line so it enforces `Runbook: img` without deleting the rest of the file.
