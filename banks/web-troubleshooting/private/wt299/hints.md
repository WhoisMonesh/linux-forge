**Where to look:** Start by inspecting `/opt/tomcat-fix-dashboard/bin/setenv.sh` on the target host (or check **Staged Lab Files** in the System Inspector).

---

**How to inspect:** Use `grep -n` or `cat` to inspect the existing file and spot the misconfigured or stale line.

---

**Fix strategy:** Inspect `/opt/tomcat-fix-dashboard/bin/setenv.sh` to spot the faulty configuration, then replace it cleanly so `-Xmx1024m` is active.
