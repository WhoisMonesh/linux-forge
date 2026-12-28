```bash
grep -n 'LEGACY_DRIFT_TC242' /etc/systemd/system/tomcat-admin.service
sed -i 's|LEGACY_DRIFT_TC242|Description=Apache Tomcat for admin|g' /etc/systemd/system/tomcat-admin.service
cat /etc/systemd/system/tomcat-admin.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-admin.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC242`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
