**Where to look:** Start by inspecting `/etc/apache2/sites-available/inventory-ssl.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the VirtualHost with `grep -n` and validate syntax using `apachectl configtest`.

---

**Fix strategy:** Inspect `/etc/apache2/sites-available/inventory-ssl.conf` first to locate the drifted setting. Update the line so it enforces `SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1` without deleting the rest of the file.
