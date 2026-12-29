**Where to look:** Start by inspecting `/opt/idp/finops/hook.yaml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/idp/finops/hook.yaml` first to locate the drifted setting. Update the line so it enforces `team: hook` without deleting the rest of the file.
