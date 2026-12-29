**Where to look:** Start by inspecting `the target configuration file` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Use `docker run -d --name exporter-02 -p 9102:9100 prom/node-exporter:v1.8.2`.
