**Where to look:** Start by inspecting `/etc/mdadm/conf.d/arch.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/mdadm/conf.d/arch.conf` first to locate the drifted setting. Update the line so it enforces `/dev/md/arch` without deleting the rest of the file.
