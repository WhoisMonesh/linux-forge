**Where to look:** Start by inspecting `/etc/systemd/journald.conf.d/retention.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Check the config with `grep -n` and validate syntax using `nginx -t`, `haproxy -c -f`, or `apachectl configtest`.

---

**Fix strategy:** Inspect `/etc/systemd/journald.conf.d/retention.conf` first to locate the drifted setting. Update the line so it enforces `MaxRetentionSec=14day` without deleting the rest of the file.
