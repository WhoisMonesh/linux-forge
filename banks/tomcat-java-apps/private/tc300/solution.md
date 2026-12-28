```bash
grep -n 'LEGACY_DRIFT_TC300' /etc/systemd/system/tomcat-partner.service
sed -i 's|LEGACY_DRIFT_TC300|Description=Apache Tomcat for partner|g' /etc/systemd/system/tomcat-partner.service
cat /etc/systemd/system/tomcat-partner.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-partner.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC300`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
