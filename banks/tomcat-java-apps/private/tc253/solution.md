```bash
grep -n 'LEGACY_DRIFT_TC253' /etc/systemd/system/tomcat-cdn.service
sed -i 's|LEGACY_DRIFT_TC253|Description=Apache Tomcat for cdn|g' /etc/systemd/system/tomcat-cdn.service
cat /etc/systemd/system/tomcat-cdn.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-cdn.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC253`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
