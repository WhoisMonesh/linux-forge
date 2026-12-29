**Where to look:** Start by inspecting `/opt/idp/backstage/map.yaml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/idp/backstage/map.yaml` first to locate the drifted setting. Update the line so it enforces `owner: team-map` without deleting the rest of the file.
