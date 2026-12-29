**Where to look:** Start by inspecting `/usr/local/bin/docker-clean.sh` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/usr/local/bin/docker-clean.sh` first to locate the drifted setting. Update the line so it enforces `docker ps` without deleting the rest of the file. Remember to make the script executable with `chmod +x`.
