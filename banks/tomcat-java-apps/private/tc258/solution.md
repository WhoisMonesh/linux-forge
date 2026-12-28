```bash
grep -n 'LEGACY_DRIFT_TC258' /etc/systemd/system/tomcat-crm.service
sed -i 's|LEGACY_DRIFT_TC258|Description=Apache Tomcat for crm|g' /etc/systemd/system/tomcat-crm.service
cat /etc/systemd/system/tomcat-crm.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-crm.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC258`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
