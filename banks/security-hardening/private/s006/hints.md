**Where to look:** Start by inspecting `/usr/sbin/nologin` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Review permissions and config lines with `ls -la` and `grep -n` before applying the hardened value.

---

**Fix strategy:** Use `usermod -L -s /usr/sbin/nologin contractor-06`.
