```bash
grep -n 'LEGACY_DRIFT_TC246' /etc/systemd/system/tomcat-audit.service
sed -i 's|LEGACY_DRIFT_TC246|Description=Apache Tomcat for audit|g' /etc/systemd/system/tomcat-audit.service
cat /etc/systemd/system/tomcat-audit.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-audit.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC246`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
