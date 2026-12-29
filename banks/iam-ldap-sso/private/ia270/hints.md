**Where to look:** Start by inspecting `/etc/pam.d/custom-cli` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/pam.d/custom-cli` first to locate the drifted setting. Update the line so it enforces `service: cli` without deleting the rest of the file.
