**Where to look:** Start by inspecting `/root/t_sorted_groups.txt` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Run `cut -d: -f1 /etc/group | sort > /root/t_sorted_groups.txt`.
