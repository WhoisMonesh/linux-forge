**Where to look:** Start by inspecting `/etc/cloudflared/conf.d/mesh.yml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/etc/cloudflared/conf.d/mesh.yml` first to locate the drifted setting. Update the line so it enforces `mesh.edge.example.com` without deleting the rest of the file.
