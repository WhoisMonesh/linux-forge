```bash
grep -n 'LEGACY_DRIFT_TC282' /etc/systemd/system/tomcat-ingest.service
sed -i 's|LEGACY_DRIFT_TC282|Description=Apache Tomcat for ingest|g' /etc/systemd/system/tomcat-ingest.service
cat /etc/systemd/system/tomcat-ingest.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-ingest.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC282`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
