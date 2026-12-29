**Where to look:** Start by inspecting `/etc/nginx/conf.d/cache.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Check the config with `grep -n` and validate syntax using `nginx -t`, `haproxy -c -f`, or `apachectl configtest`.

---

**Fix strategy:** Inspect `/etc/nginx/conf.d/cache.conf` first to locate the drifted setting. Update the line so it enforces `proxy_cache_path /var/cache/nginx` without deleting the rest of the file.
