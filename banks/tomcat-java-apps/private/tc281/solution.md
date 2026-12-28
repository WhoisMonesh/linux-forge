```bash
grep -n 'LEGACY_DRIFT_TC281' /etc/systemd/system/tomcat-images.service
sed -i 's|LEGACY_DRIFT_TC281|Description=Apache Tomcat for images|g' /etc/systemd/system/tomcat-images.service
cat /etc/systemd/system/tomcat-images.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-images.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC281`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
