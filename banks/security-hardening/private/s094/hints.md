**Where to look:** Start by inspecting `/etc/security/pwquality.d/cis.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Review permissions and config lines with `ls -la` and `grep -n` before applying the hardened value.

---

**Fix strategy:** Inspect `/etc/security/pwquality.d/cis.conf` first to locate the drifted setting. Update the line so it enforces `minlen = 14` without deleting the rest of the file.
