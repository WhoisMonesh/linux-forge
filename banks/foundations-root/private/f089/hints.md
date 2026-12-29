**Where to look:** Start by inspecting `/root/t_nologin.txt` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Run `grep nologin /etc/passwd > /root/t_nologin.txt`.
