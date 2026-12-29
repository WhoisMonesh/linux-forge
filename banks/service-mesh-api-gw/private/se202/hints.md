**Where to look:** Start by inspecting `/etc/kong/routes/calc.yaml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/kong/routes/calc.yaml` first to locate the drifted setting. Update the line so it enforces `name: calc-svc` without deleting the rest of the file.
