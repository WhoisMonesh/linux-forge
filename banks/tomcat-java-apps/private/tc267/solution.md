```bash
grep -n 'LEGACY_DRIFT_TC267' /etc/systemd/system/tomcat-feed.service
sed -i 's|LEGACY_DRIFT_TC267|Description=Apache Tomcat for feed|g' /etc/systemd/system/tomcat-feed.service
cat /etc/systemd/system/tomcat-feed.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-feed.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC267`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
