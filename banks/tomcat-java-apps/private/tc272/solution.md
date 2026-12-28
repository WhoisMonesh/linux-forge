```bash
grep -n 'LEGACY_DRIFT_TC272' /etc/systemd/system/tomcat-forum.service
sed -i 's|LEGACY_DRIFT_TC272|Description=Apache Tomcat for forum|g' /etc/systemd/system/tomcat-forum.service
cat /etc/systemd/system/tomcat-forum.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-forum.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC272`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
