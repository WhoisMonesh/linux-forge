```bash
grep -n 'LEGACY_DRIFT_TC294' /etc/systemd/system/tomcat-members.service
sed -i 's|LEGACY_DRIFT_TC294|Description=Apache Tomcat for members|g' /etc/systemd/system/tomcat-members.service
cat /etc/systemd/system/tomcat-members.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-members.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC294`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
