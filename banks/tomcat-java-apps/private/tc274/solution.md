```bash
grep -n 'LEGACY_DRIFT_TC274' /etc/systemd/system/tomcat-gateway.service
sed -i 's|LEGACY_DRIFT_TC274|Description=Apache Tomcat for gateway|g' /etc/systemd/system/tomcat-gateway.service
cat /etc/systemd/system/tomcat-gateway.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-gateway.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC274`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
