**Where to look:** Start by inspecting `/opt/logging/auth-events.yml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/logging/auth-events.yml` first to locate the drifted setting. Update the line so it enforces `name: auth-events` without deleting the rest of the file.
