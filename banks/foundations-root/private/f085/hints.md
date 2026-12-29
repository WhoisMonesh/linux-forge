**Where to look:** Start by inspecting `/root/nginx.sha256` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Run `sha256sum /etc/nginx/nginx.conf > /root/nginx.sha256`.
