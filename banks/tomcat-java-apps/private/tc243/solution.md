```bash
grep -n 'LEGACY_DRIFT_TC243' /etc/systemd/system/tomcat-analytics.service
sed -i 's|LEGACY_DRIFT_TC243|Description=Apache Tomcat for analytics|g' /etc/systemd/system/tomcat-analytics.service
cat /etc/systemd/system/tomcat-analytics.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-analytics.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC243`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
