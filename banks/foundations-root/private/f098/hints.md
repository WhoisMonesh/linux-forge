**Where to look:** Start by inspecting `/root/t_401.txt` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Run `grep '401' /var/log/nginx/access.log > /root/t_401.txt`.
