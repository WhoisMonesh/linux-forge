**Where to look:** Start by inspecting `/srv/live/billing-svc` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Run `ln -sfn /srv/releases/billing-svc/v1.9.0 /srv/live/billing-svc`.
