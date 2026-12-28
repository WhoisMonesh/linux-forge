```bash
grep -n 'LEGACY_DRIFT_TC250' /etc/systemd/system/tomcat-booking.service
sed -i 's|LEGACY_DRIFT_TC250|Description=Apache Tomcat for booking|g' /etc/systemd/system/tomcat-booking.service
cat /etc/systemd/system/tomcat-booking.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-booking.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC250`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
