**Where to look:** Start by inspecting `/usr/local/bin/restic-alert.sh` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/usr/local/bin/restic-alert.sh` first to locate the drifted setting. Update the line so it enforces `restic backup /srv/alert` without deleting the rest of the file. Remember to make the script executable with `chmod +x`.
