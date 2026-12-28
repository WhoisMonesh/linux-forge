```bash
grep -n 'LEGACY_DRIFT_TC273' /etc/systemd/system/tomcat-fraud.service
sed -i 's|LEGACY_DRIFT_TC273|Description=Apache Tomcat for fraud|g' /etc/systemd/system/tomcat-fraud.service
cat /etc/systemd/system/tomcat-fraud.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-fraud.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC273`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
