**Where to look:** Start by inspecting `/opt/sre/runbooks/auth.md` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/sre/runbooks/auth.md` first to locate the drifted setting. Update the line so it enforces `Runbook: auth` without deleting the rest of the file.
