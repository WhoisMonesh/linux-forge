```bash
grep -n 'LEGACY_DRIFT_TC291' /etc/systemd/system/tomcat-mail.service
sed -i 's|LEGACY_DRIFT_TC291|Description=Apache Tomcat for mail|g' /etc/systemd/system/tomcat-mail.service
cat /etc/systemd/system/tomcat-mail.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-mail.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC291`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
