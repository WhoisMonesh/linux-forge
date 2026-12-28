```bash
grep -n 'LEGACY_DRIFT_TC285' /etc/systemd/system/tomcat-jobs.service
sed -i 's|LEGACY_DRIFT_TC285|Description=Apache Tomcat for jobs|g' /etc/systemd/system/tomcat-jobs.service
cat /etc/systemd/system/tomcat-jobs.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-jobs.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC285`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
