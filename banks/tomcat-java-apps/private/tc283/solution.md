```bash
grep -n 'LEGACY_DRIFT_TC283' /etc/systemd/system/tomcat-inventory.service
sed -i 's|LEGACY_DRIFT_TC283|Description=Apache Tomcat for inventory|g' /etc/systemd/system/tomcat-inventory.service
cat /etc/systemd/system/tomcat-inventory.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-inventory.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC283`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
