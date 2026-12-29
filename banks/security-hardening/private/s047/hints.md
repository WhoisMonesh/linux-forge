**Where to look:** Start by inspecting `the target configuration file` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Review permissions and config lines with `ls -la` and `grep -n` before applying the hardened value.

---

**Fix strategy:** Run `ufw deny 10250/tcp`.
