```bash
grep -n 'LEGACY_DRIFT_TC295' /etc/systemd/system/tomcat-metrics.service
sed -i 's|LEGACY_DRIFT_TC295|Description=Apache Tomcat for metrics|g' /etc/systemd/system/tomcat-metrics.service
cat /etc/systemd/system/tomcat-metrics.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-metrics.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC295`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
