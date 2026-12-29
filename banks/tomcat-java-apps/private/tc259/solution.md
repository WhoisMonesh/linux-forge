```bash
grep -n 'old_tomcat_opt' /etc/systemd/system/tomcat-dashboard.service
sed -i 's|old_tomcat_opt|Description=Apache Tomcat for dashboard|g' /etc/systemd/system/tomcat-dashboard.service
cat /etc/systemd/system/tomcat-dashboard.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-dashboard.service` contained a drifted/misconfigured value (`old_tomcat_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
