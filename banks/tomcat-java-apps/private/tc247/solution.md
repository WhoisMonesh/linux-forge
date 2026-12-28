```bash
grep -n 'LEGACY_DRIFT_TC247' /etc/systemd/system/tomcat-auth.service
sed -i 's|LEGACY_DRIFT_TC247|Description=Apache Tomcat for auth|g' /etc/systemd/system/tomcat-auth.service
cat /etc/systemd/system/tomcat-auth.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-auth.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC247`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
