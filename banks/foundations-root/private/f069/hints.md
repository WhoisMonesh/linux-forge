**Where to look:** Start by inspecting `/srv/live/shipping-svc` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Run `ln -sfn /srv/releases/shipping-svc/v2.0.4 /srv/live/shipping-svc`.
