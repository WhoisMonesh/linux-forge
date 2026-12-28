```bash
grep -n 'LEGACY_DRIFT_TC270' /etc/systemd/system/tomcat-flags.service
sed -i 's|LEGACY_DRIFT_TC270|Description=Apache Tomcat for flags|g' /etc/systemd/system/tomcat-flags.service
cat /etc/systemd/system/tomcat-flags.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-flags.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC270`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
