**Where to look:** Start by inspecting `/opt/tomcat-inventory/conf/server.xml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Review the file with `grep -n` / `cat` and test Tomcat configuration with `catalina.sh configtest`.

---

**Fix strategy:** Inspect `/opt/tomcat-inventory/conf/server.xml` first to locate the drifted setting. Update the line so it enforces `port="8442"` without deleting the rest of the file.
