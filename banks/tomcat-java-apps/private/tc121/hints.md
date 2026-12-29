**Where to look:** Start by inspecting `/opt/tomcat-accounts/conf/context.xml` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Review the file with `grep -n` / `cat` and test Tomcat configuration with `catalina.sh configtest`.

---

**Fix strategy:** Inspect `/opt/tomcat-accounts/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/accountsDS"` without deleting the rest of the file.
