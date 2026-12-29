**Where to look:** Start by inspecting `/etc/cron.d/ldap-sync` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Check the config with `grep -n` and validate syntax using `nginx -t`, `haproxy -c -f`, or `apachectl configtest`.

---

**Fix strategy:** Inspect `/etc/cron.d/ldap-sync` first to locate the drifted setting. Update the line so it enforces `15 2 * * * root /usr/local/bin/ldap-sync.sh` without deleting the rest of the file.
