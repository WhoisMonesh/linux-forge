**Where to look:** Start by inspecting `/opt/tomcat-fix-dashboard/conf/server.xml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/tomcat-fix-dashboard/conf/server.xml` to spot the faulty configuration, then replace it cleanly so `Connector port="8080"` is active.
