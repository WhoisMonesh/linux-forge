```bash
grep -n 'LEGACY_DRIFT_TC269' /etc/systemd/system/tomcat-finance.service
sed -i 's|LEGACY_DRIFT_TC269|Description=Apache Tomcat for finance|g' /etc/systemd/system/tomcat-finance.service
cat /etc/systemd/system/tomcat-finance.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-finance.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC269`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
