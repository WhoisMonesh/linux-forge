**Where to look:** Start by inspecting `/etc/sudoers.d/backup-mgr` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/sudoers.d/backup-mgr` first to locate the drifted setting. Update the line so it enforces `backup-mgr ALL=(ALL) NOPASSWD:/usr/bin/tar` without deleting the rest of the file. Remember to set mode `0440` with `chmod`.
