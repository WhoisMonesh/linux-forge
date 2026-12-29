**Where to look:** Start by inspecting `/etc/fail2ban/jail.d/sshd.local` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Review permissions and config lines with `ls -la` and `grep -n` before applying the hardened value.

---

**Fix strategy:** Inspect `/etc/fail2ban/jail.d/sshd.local` first to locate the drifted setting. Update the line so it enforces `maxretry = 3` without deleting the rest of the file.
