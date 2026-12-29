**Where to look:** Start by inspecting `/opt/idp/finops/api.yaml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/idp/finops/api.yaml` first to locate the drifted setting. Update the line so it enforces `team: api` without deleting the rest of the file.
