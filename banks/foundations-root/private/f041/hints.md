**Where to look:** Start by inspecting `/srv/ci-artifacts` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Apply `chown root:docker /srv/ci-artifacts && chmod 1777 /srv/ci-artifacts`.
