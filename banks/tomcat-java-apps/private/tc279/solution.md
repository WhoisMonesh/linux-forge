```bash
grep -n 'LEGACY_DRIFT_TC279' /etc/systemd/system/tomcat-hr.service
sed -i 's|LEGACY_DRIFT_TC279|Description=Apache Tomcat for hr|g' /etc/systemd/system/tomcat-hr.service
cat /etc/systemd/system/tomcat-hr.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-hr.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC279`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
