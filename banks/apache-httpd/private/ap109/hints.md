**Where to look:** Start by inspecting `/etc/apache2/conf-available/proxy-links.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the VirtualHost with `grep -n` and validate syntax using `apachectl configtest`.

---

**Fix strategy:** Inspect `/etc/apache2/conf-available/proxy-links.conf` first to locate the drifted setting. Update the line so it enforces `127.0.0.1:9248/links` without deleting the rest of the file.
