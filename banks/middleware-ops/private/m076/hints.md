**Where to look:** Start by inspecting `/etc/security/limits.d/www.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Check the config with `grep -n` and validate syntax using `nginx -t`, `haproxy -c -f`, or `apachectl configtest`.

---

**Fix strategy:** Inspect `/etc/security/limits.d/www.conf` first to locate the drifted setting. Update the line so it enforces `www-data soft nofile 65536` without deleting the rest of the file.
