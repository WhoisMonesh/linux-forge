```bash
grep -n 'LEGACY_DRIFT_TC157' /opt/tomcat-grpc/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC157|name="jdbc/grpcDS"|g' /opt/tomcat-grpc/conf/context.xml
grep -n 'context' /opt/tomcat-grpc/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-grpc/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC157`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
