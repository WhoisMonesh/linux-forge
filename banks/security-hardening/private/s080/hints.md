**Where to look:** Start by inspecting `/etc/audit/rules.d/sudoers-d.rules` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Review permissions and config lines with `ls -la` and `grep -n` before applying the hardened value.

---

**Fix strategy:** Inspect `/etc/audit/rules.d/sudoers-d.rules` first to locate the drifted setting. Update the line so it enforces `-w /etc/sudoers.d/ -p wa -k scope` without deleting the rest of the file.
