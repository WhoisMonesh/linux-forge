**Where to look:** Start by inspecting `/etc/sudoers.d/storage-op` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/sudoers.d/storage-op` first to locate the drifted setting. Update the line so it enforces `storage-op ALL=(ALL) NOPASSWD:/usr/sbin/lvextend` without deleting the rest of the file. Remember to set mode `0440` with `chmod`.
