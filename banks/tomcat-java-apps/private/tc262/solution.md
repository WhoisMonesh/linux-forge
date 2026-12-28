```bash
grep -n 'LEGACY_DRIFT_TC262' /etc/systemd/system/tomcat-downloads.service
sed -i 's|LEGACY_DRIFT_TC262|Description=Apache Tomcat for downloads|g' /etc/systemd/system/tomcat-downloads.service
cat /etc/systemd/system/tomcat-downloads.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-downloads.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC262`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
