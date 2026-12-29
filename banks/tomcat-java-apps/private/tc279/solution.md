```bash
grep -n 'old_tomcat_opt' /etc/systemd/system/tomcat-hr.service
sed -i 's|old_tomcat_opt|Description=Apache Tomcat for hr|g' /etc/systemd/system/tomcat-hr.service
cat /etc/systemd/system/tomcat-hr.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-hr.service` contained a drifted/misconfigured value (`old_tomcat_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
