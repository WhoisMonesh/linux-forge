**Where to look:** Start by inspecting `/etc/rabbitmq/conf.d/analytics.conf` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the drop-in config with `grep -n` and check parameter names/units before saving.

---

**Fix strategy:** Inspect `/etc/rabbitmq/conf.d/analytics.conf` first to locate the drifted setting. Update the line so it enforces `listeners.tcp.default = 5672` without deleting the rest of the file.
