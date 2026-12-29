**Where to look:** Start by inspecting `/srv/engineering` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Apply `chown root:eng-team /srv/engineering && chmod 2770 /srv/engineering`.
