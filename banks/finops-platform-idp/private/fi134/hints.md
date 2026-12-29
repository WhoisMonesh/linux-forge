**Where to look:** Start by inspecting `/opt/idp/keda/batch.yaml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/idp/keda/batch.yaml` first to locate the drifted setting. Update the line so it enforces `name: batch-scale` without deleting the rest of the file.
