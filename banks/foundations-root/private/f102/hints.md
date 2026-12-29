**Where to look:** Start by inspecting `/root/t_ipv4_sysctl.txt` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Run `sysctl -a | grep 'net.ipv4' > /root/t_ipv4_sysctl.txt`.
