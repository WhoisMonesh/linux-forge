**Where to look:** Start by inspecting `/etc/ssh/sshd_config.d/01-banner.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Review permissions and config lines with `ls -la` and `grep -n` before applying the hardened value.

---

**Fix strategy:** Inspect `/etc/ssh/sshd_config.d/01-banner.conf` first to locate the drifted setting. Update the line so it enforces `Banner /etc/issue.net` without deleting the rest of the file.
