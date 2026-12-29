**Where to look:** Start by inspecting `/usr/local/bin/nginx-reload.sh` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/usr/local/bin/nginx-reload.sh` first to locate the drifted setting. Update the line so it enforces `nginx -t` without deleting the rest of the file. Remember to make the script executable with `chmod +x`.
