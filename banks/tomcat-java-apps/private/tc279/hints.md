**Where to look:** Start by inspecting `/etc/systemd/system/tomcat-hr.service` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Review the file with `grep -n` / `cat` and test Tomcat configuration with `catalina.sh configtest`.

---

**Fix strategy:** Inspect `/etc/systemd/system/tomcat-hr.service` first to locate the drifted setting. Update the line so it enforces `Description=Apache Tomcat for hr` without deleting the rest of the file.
