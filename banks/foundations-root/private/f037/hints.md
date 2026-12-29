**Where to look:** Start by inspecting `/srv/design` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Apply `chown root:ux-team /srv/design && chmod 2775 /srv/design`.
