**Where to look:** Start by inspecting `/etc/kafka/configs/inventory.properties` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Inspect the drop-in config with `grep -n` and check parameter names/units before saving.

---

**Fix strategy:** Inspect `/etc/kafka/configs/inventory.properties` first to locate the drifted setting. Update the line so it enforces `log.retention.hours=168` without deleting the rest of the file.
