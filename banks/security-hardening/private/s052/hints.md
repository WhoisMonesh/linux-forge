**Where to look:** Start by inspecting `/opt/suid-audit/legacy-ping` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Review permissions and config lines with `ls -la` and `grep -n` before applying the hardened value.

---

**Fix strategy:** Run `chmod 0755 /opt/suid-audit/legacy-ping`.
