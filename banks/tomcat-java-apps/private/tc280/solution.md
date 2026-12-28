```bash
grep -n 'LEGACY_DRIFT_TC280' /etc/systemd/system/tomcat-identity.service
sed -i 's|LEGACY_DRIFT_TC280|Description=Apache Tomcat for identity|g' /etc/systemd/system/tomcat-identity.service
cat /etc/systemd/system/tomcat-identity.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-identity.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC280`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
