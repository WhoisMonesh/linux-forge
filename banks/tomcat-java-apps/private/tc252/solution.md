```bash
grep -n 'LEGACY_DRIFT_TC252' /etc/systemd/system/tomcat-catalog.service
sed -i 's|LEGACY_DRIFT_TC252|Description=Apache Tomcat for catalog|g' /etc/systemd/system/tomcat-catalog.service
cat /etc/systemd/system/tomcat-catalog.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-catalog.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC252`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
