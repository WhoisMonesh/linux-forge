**Where to look:** Start by inspecting `/root/t_bash_accts.txt` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Run `grep '/bin/bash' /etc/passwd > /root/t_bash_accts.txt`.
