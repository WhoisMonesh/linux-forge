```bash
grep -n 'LEGACY_DRIFT_TC293' /etc/systemd/system/tomcat-media.service
sed -i 's|LEGACY_DRIFT_TC293|Description=Apache Tomcat for media|g' /etc/systemd/system/tomcat-media.service
cat /etc/systemd/system/tomcat-media.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-media.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC293`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
