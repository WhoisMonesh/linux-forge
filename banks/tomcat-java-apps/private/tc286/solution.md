```bash
grep -n 'LEGACY_DRIFT_TC286' /etc/systemd/system/tomcat-kiosk.service
sed -i 's|LEGACY_DRIFT_TC286|Description=Apache Tomcat for kiosk|g' /etc/systemd/system/tomcat-kiosk.service
cat /etc/systemd/system/tomcat-kiosk.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-kiosk.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC286`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
