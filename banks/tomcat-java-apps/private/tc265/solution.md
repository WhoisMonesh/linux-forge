```bash
grep -n 'LEGACY_DRIFT_TC265' /etc/systemd/system/tomcat-events.service
sed -i 's|LEGACY_DRIFT_TC265|Description=Apache Tomcat for events|g' /etc/systemd/system/tomcat-events.service
cat /etc/systemd/system/tomcat-events.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-events.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC265`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
