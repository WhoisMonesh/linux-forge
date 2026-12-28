```bash
grep -n 'LEGACY_DRIFT_TC263' /etc/systemd/system/tomcat-email.service
sed -i 's|LEGACY_DRIFT_TC263|Description=Apache Tomcat for email|g' /etc/systemd/system/tomcat-email.service
cat /etc/systemd/system/tomcat-email.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-email.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC263`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
