```bash
grep -n 'LEGACY_DRIFT_TC289' /etc/systemd/system/tomcat-links.service
sed -i 's|LEGACY_DRIFT_TC289|Description=Apache Tomcat for links|g' /etc/systemd/system/tomcat-links.service
cat /etc/systemd/system/tomcat-links.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-links.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC289`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
