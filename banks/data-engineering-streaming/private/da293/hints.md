**Where to look:** Start by inspecting `/opt/data/debezium/grpc.json` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/data/debezium/grpc.json` first to locate the drifted setting. Update the line so it enforces `cdc-grpc` without deleting the rest of the file.
