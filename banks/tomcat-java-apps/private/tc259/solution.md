```bash
grep -n 'LEGACY_DRIFT_TC259' /etc/systemd/system/tomcat-dashboard.service
sed -i 's|LEGACY_DRIFT_TC259|Description=Apache Tomcat for dashboard|g' /etc/systemd/system/tomcat-dashboard.service
cat /etc/systemd/system/tomcat-dashboard.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-dashboard.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC259`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
