**Where to look:** Start by inspecting `/etc/sudoers.d/fw-operator` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/sudoers.d/fw-operator` first to locate the drifted setting. Update the line so it enforces `fw-operator ALL=(ALL) NOPASSWD:/usr/sbin/ufw` without deleting the rest of the file. Remember to set mode `0440` with `chmod`.
