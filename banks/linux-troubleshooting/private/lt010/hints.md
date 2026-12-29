**Where to look:** Start by inspecting `/etc/ssh/sshd_config.d/fix-batch.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/ssh/sshd_config.d/fix-batch.conf` to spot the faulty configuration, then replace it cleanly so `PermitRootLogin no` is active.
