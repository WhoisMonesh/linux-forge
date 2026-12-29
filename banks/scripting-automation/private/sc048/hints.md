**Where to look:** Start by inspecting `/opt/scripts/healthcheck/mercury.sh` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/scripts/healthcheck/mercury.sh` first to locate the drifted setting. Update the line so it enforces `curl -sf http://localhost/healthz` without deleting the rest of the file. Remember to make the script executable with `chmod +x`.
