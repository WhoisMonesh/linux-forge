**Where to look:** Start by inspecting `/opt/sre/runbooks/hr.md` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/sre/runbooks/hr.md` first to locate the drifted setting. Update the line so it enforces `Runbook: hr` without deleting the rest of the file.
