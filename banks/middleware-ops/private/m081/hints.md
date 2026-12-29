**Where to look:** Start by inspecting `/etc/cron.d/db-dump` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Check the config with `grep -n` and validate syntax using `nginx -t`, `haproxy -c -f`, or `apachectl configtest`.

---

**Fix strategy:** Inspect `/etc/cron.d/db-dump` first to locate the drifted setting. Update the line so it enforces `0 1 * * * root /usr/local/bin/db-dump.sh` without deleting the rest of the file.
