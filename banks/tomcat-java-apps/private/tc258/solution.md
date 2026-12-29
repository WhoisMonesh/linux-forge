```bash
grep -n 'old_tomcat_opt' /etc/systemd/system/tomcat-crm.service
sed -i 's|old_tomcat_opt|Description=Apache Tomcat for crm|g' /etc/systemd/system/tomcat-crm.service
cat /etc/systemd/system/tomcat-crm.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-crm.service` contained a drifted/misconfigured value (`old_tomcat_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
