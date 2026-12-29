**Where to look:** Start by inspecting `/etc/sudoers.d/pkg-updater` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/sudoers.d/pkg-updater` first to locate the drifted setting. Update the line so it enforces `pkg-updater ALL=(ALL) NOPASSWD:/usr/bin/apt` without deleting the rest of the file. Remember to set mode `0440` with `chmod`.
