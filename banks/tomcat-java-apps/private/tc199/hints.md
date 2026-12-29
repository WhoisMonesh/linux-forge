**Where to look:** Start by inspecting `/opt/tomcat-dashboard/conf/tomcat-users.xml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Review the file with `grep -n` / `cat` and test Tomcat configuration with `catalina.sh configtest`.

---

**Fix strategy:** Inspect `/opt/tomcat-dashboard/conf/tomcat-users.xml` first to locate the drifted setting. Update the line so it enforces `username="deploy-dashboard"` without deleting the rest of the file. Remember to set mode `0600` with `chmod`.
