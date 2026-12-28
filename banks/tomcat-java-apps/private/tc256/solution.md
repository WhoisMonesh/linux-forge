```bash
grep -n 'LEGACY_DRIFT_TC256' /etc/systemd/system/tomcat-cms.service
sed -i 's|LEGACY_DRIFT_TC256|Description=Apache Tomcat for cms|g' /etc/systemd/system/tomcat-cms.service
cat /etc/systemd/system/tomcat-cms.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-cms.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC256`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
