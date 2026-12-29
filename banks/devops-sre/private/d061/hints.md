**Where to look:** Start by inspecting `the target configuration file` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Use `docker run -d --name edge-nginx-1 -p 8181:80 nginx:1.27-alpine`.
