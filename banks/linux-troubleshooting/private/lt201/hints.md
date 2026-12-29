**Where to look:** Start by inspecting `/etc/sysctl.d/fix-cache.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/sysctl.d/fix-cache.conf` to spot the faulty configuration, then replace it cleanly so `net.ipv4.ip_forward=1` is active.
