**Where to look:** Start by inspecting `/etc/cron.d/cert-check` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Check the config with `grep -n` and validate syntax using `nginx -t`, `haproxy -c -f`, or `apachectl configtest`.

---

**Fix strategy:** Inspect `/etc/cron.d/cert-check` first to locate the drifted setting. Update the line so it enforces `0 4 * * * root /usr/local/bin/cert-check.sh` without deleting the rest of the file.
