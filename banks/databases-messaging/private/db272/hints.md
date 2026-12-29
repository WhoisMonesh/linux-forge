**Where to look:** Start by inspecting `/etc/elasticsearch/conf.d/downloads.yml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the drop-in config with `grep -n` and check parameter names/units before saving.

---

**Fix strategy:** Inspect `/etc/elasticsearch/conf.d/downloads.yml` first to locate the drifted setting. Update the line so it enforces `network.host: 127.0.0.1` without deleting the rest of the file.
