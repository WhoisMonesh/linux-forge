```bash
grep -n 'LEGACY_DRIFT_TC266' /etc/systemd/system/tomcat-export.service
sed -i 's|LEGACY_DRIFT_TC266|Description=Apache Tomcat for export|g' /etc/systemd/system/tomcat-export.service
cat /etc/systemd/system/tomcat-export.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-export.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC266`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
