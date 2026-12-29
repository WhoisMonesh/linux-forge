**Where to look:** Start by inspecting `/etc/cron.d/cache-warm` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Check the config with `grep -n` and validate syntax using `nginx -t`, `haproxy -c -f`, or `apachectl configtest`.

---

**Fix strategy:** Inspect `/etc/cron.d/cache-warm` first to locate the drifted setting. Update the line so it enforces `*/30 * * * * root /usr/local/bin/cache-warm.sh` without deleting the rest of the file.
