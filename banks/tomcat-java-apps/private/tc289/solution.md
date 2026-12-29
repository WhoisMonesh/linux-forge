```bash
grep -n 'old_tomcat_opt' /etc/systemd/system/tomcat-links.service
sed -i 's|old_tomcat_opt|Description=Apache Tomcat for links|g' /etc/systemd/system/tomcat-links.service
cat /etc/systemd/system/tomcat-links.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-links.service` contained a drifted/misconfigured value (`old_tomcat_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
