```bash
grep -n 'LEGACY_DRIFT_TC257' /etc/systemd/system/tomcat-config.service
sed -i 's|LEGACY_DRIFT_TC257|Description=Apache Tomcat for config|g' /etc/systemd/system/tomcat-config.service
cat /etc/systemd/system/tomcat-config.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-config.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC257`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
