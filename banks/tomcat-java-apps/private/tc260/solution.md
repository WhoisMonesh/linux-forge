```bash
grep -n 'LEGACY_DRIFT_TC260' /etc/systemd/system/tomcat-data.service
sed -i 's|LEGACY_DRIFT_TC260|Description=Apache Tomcat for data|g' /etc/systemd/system/tomcat-data.service
cat /etc/systemd/system/tomcat-data.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-data.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC260`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
