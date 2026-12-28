```bash
grep -n 'LEGACY_DRIFT_TC290' /etc/systemd/system/tomcat-loyalty.service
sed -i 's|LEGACY_DRIFT_TC290|Description=Apache Tomcat for loyalty|g' /etc/systemd/system/tomcat-loyalty.service
cat /etc/systemd/system/tomcat-loyalty.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-loyalty.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC290`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
