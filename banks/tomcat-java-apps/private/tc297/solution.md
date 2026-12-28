```bash
grep -n 'LEGACY_DRIFT_TC297' /etc/systemd/system/tomcat-notify.service
sed -i 's|LEGACY_DRIFT_TC297|Description=Apache Tomcat for notify|g' /etc/systemd/system/tomcat-notify.service
cat /etc/systemd/system/tomcat-notify.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-notify.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC297`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
