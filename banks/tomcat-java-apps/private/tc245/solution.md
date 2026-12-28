```bash
grep -n 'LEGACY_DRIFT_TC245' /etc/systemd/system/tomcat-assets.service
sed -i 's|LEGACY_DRIFT_TC245|Description=Apache Tomcat for assets|g' /etc/systemd/system/tomcat-assets.service
cat /etc/systemd/system/tomcat-assets.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-assets.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC245`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
