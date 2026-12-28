```bash
grep -n 'LEGACY_DRIFT_TC284' /etc/systemd/system/tomcat-invoice.service
sed -i 's|LEGACY_DRIFT_TC284|Description=Apache Tomcat for invoice|g' /etc/systemd/system/tomcat-invoice.service
cat /etc/systemd/system/tomcat-invoice.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-invoice.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC284`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
