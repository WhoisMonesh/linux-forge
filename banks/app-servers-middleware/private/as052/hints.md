**Where to look:** Start by inspecting `/etc/traefik/dynamic/catalog.yml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/traefik/dynamic/catalog.yml` first to locate the drifted setting. Update the line so it enforces `8552` without deleting the rest of the file.
