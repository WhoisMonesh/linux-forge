```bash
grep -n 'LEGACY_DRIFT_TC097' /opt/tomcat-grpc/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC097|-Xmx1536m|g' /opt/tomcat-grpc/bin/setenv.sh
chmod +x /opt/tomcat-grpc/bin/setenv.sh
ls -l /opt/tomcat-grpc/bin/setenv.sh && head -n 25 /opt/tomcat-grpc/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-grpc/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
