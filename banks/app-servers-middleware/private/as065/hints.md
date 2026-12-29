**Where to look:** Start by inspecting `/etc/traefik/dynamic/events.yml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/traefik/dynamic/events.yml` first to locate the drifted setting. Update the line so it enforces `8565` without deleting the rest of the file.
