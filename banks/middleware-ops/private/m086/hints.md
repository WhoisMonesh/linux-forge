**Where to look:** Start by inspecting `/etc/cron.d/api-probe` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Check the config with `grep -n` and validate syntax using `nginx -t`, `haproxy -c -f`, or `apachectl configtest`.

---

**Fix strategy:** Inspect `/etc/cron.d/api-probe` first to locate the drifted setting. Update the line so it enforces `*/5 * * * * root /usr/local/bin/api-probe.sh` without deleting the rest of the file.
