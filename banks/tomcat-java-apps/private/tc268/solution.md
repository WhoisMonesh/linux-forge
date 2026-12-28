```bash
grep -n 'LEGACY_DRIFT_TC268' /etc/systemd/system/tomcat-files.service
sed -i 's|LEGACY_DRIFT_TC268|Description=Apache Tomcat for files|g' /etc/systemd/system/tomcat-files.service
cat /etc/systemd/system/tomcat-files.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-files.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC268`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
