**Where to look:** Start by inspecting `/etc/hosts` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Run `grep pg-primary.internal /etc/hosts` to find the stale IP, then update it to `10.20.30.119` using `sed -i`.
