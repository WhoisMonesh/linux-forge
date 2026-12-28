```bash
grep -n 'LEGACY_DRIFT_TC292' /etc/systemd/system/tomcat-maps.service
sed -i 's|LEGACY_DRIFT_TC292|Description=Apache Tomcat for maps|g' /etc/systemd/system/tomcat-maps.service
cat /etc/systemd/system/tomcat-maps.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-maps.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC292`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
