**Where to look:** Start by inspecting `/opt/sre/slos/auth-latency-p95.md` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/sre/slos/auth-latency-p95.md` first to locate the drifted setting. Update the line so it enforces `150ms` without deleting the rest of the file.
