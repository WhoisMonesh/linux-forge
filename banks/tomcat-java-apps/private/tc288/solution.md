```bash
grep -n 'LEGACY_DRIFT_TC288' /etc/systemd/system/tomcat-legal.service
sed -i 's|LEGACY_DRIFT_TC288|Description=Apache Tomcat for legal|g' /etc/systemd/system/tomcat-legal.service
cat /etc/systemd/system/tomcat-legal.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-legal.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC288`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
