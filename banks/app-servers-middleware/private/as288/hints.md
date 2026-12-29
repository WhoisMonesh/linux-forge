**Where to look:** Start by inspecting `/etc/varnish/vcl.d/billing.vcl` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/varnish/vcl.d/billing.vcl` first to locate the drifted setting. Update the line so it enforces `8788` without deleting the rest of the file.
