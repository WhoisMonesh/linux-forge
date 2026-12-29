**Where to look:** Start by inspecting `/srv/live/checkout-svc` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Run `ln -sfn /srv/releases/checkout-svc/v4.2.3 /srv/live/checkout-svc`.
