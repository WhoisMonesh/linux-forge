**Where to look:** Start by inspecting `/opt/scripts/backup/kernel.sh` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/scripts/backup/kernel.sh` first to locate the drifted setting. Update the line so it enforces `tar -czf /var/backups/kernel.tar.gz /etc` without deleting the rest of the file. Remember to make the script executable with `chmod +x`.
