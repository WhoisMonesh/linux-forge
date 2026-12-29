**Where to look:** Start by inspecting `/opt/tomcat-invoice/bin/setenv.sh` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Review the file with `grep -n` / `cat` and test Tomcat configuration with `catalina.sh configtest`.

---

**Fix strategy:** Inspect `/opt/tomcat-invoice/bin/setenv.sh` first to locate the drifted setting. Update the line so it enforces `-Xmx1280m` without deleting the rest of the file. Remember to make the script executable with `chmod +x`.
