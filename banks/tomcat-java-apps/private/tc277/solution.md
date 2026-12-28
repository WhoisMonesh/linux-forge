```bash
grep -n 'LEGACY_DRIFT_TC277' /etc/systemd/system/tomcat-grpc.service
sed -i 's|LEGACY_DRIFT_TC277|Description=Apache Tomcat for grpc|g' /etc/systemd/system/tomcat-grpc.service
cat /etc/systemd/system/tomcat-grpc.service
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/tomcat-grpc.service` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC277`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
