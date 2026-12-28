```bash
grep -n 'LEGACY_DRIFT_TC275' /etc/systemd/system/tomcat-geo.service
sed -i 's|LEGACY_DRIFT_TC275|Description=Apache Tomcat for geo|g' /etc/systemd/system/tomcat-geo.service
cat /etc/systemd/system/tomcat-geo.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-geo.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC275`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
