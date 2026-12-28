```bash
grep -n 'LEGACY_DRIFT_TC248' /etc/systemd/system/tomcat-billing.service
sed -i 's|LEGACY_DRIFT_TC248|Description=Apache Tomcat for billing|g' /etc/systemd/system/tomcat-billing.service
cat /etc/systemd/system/tomcat-billing.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-billing.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC248`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
