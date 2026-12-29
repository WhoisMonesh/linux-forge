**Where to look:** Start by inspecting `/opt/logging/k8s-audit.yml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/logging/k8s-audit.yml` first to locate the drifted setting. Update the line so it enforces `name: k8s-audit` without deleting the rest of the file.
