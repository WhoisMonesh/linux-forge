**Where to look:** Start by inspecting `/etc/systemd/system/tomcat-helpdesk.service` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Review the file with `grep -n` / `cat` and test Tomcat configuration with `catalina.sh configtest`.

---

**Fix strategy:** Inspect `/etc/systemd/system/tomcat-helpdesk.service` first to locate the drifted setting. Update the line so it enforces `Description=Apache Tomcat for helpdesk` without deleting the rest of the file.
