```bash
grep -n 'LEGACY_DRIFT_TC298' /etc/systemd/system/tomcat-oauth.service
sed -i 's|LEGACY_DRIFT_TC298|Description=Apache Tomcat for oauth|g' /etc/systemd/system/tomcat-oauth.service
cat /etc/systemd/system/tomcat-oauth.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-oauth.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC298`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
