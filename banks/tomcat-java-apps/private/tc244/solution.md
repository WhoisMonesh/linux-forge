```bash
grep -n 'LEGACY_DRIFT_TC244' /etc/systemd/system/tomcat-api.service
sed -i 's|LEGACY_DRIFT_TC244|Description=Apache Tomcat for api|g' /etc/systemd/system/tomcat-api.service
cat /etc/systemd/system/tomcat-api.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-api.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC244`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
