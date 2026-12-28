```bash
grep -n 'LEGACY_DRIFT_TC299' /etc/systemd/system/tomcat-orders.service
sed -i 's|LEGACY_DRIFT_TC299|Description=Apache Tomcat for orders|g' /etc/systemd/system/tomcat-orders.service
cat /etc/systemd/system/tomcat-orders.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-orders.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC299`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
