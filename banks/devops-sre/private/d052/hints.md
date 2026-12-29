**Where to look:** Start by inspecting `/root/incidents/inc-traceroute.txt` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Create `/root/incidents` and redirect output to `/root/incidents/inc-traceroute.txt`.
