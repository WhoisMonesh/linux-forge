```bash
grep -n 'LEGACY_DRIFT_TC154' /opt/tomcat-gateway/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC154|name="jdbc/gatewayDS"|g' /opt/tomcat-gateway/conf/context.xml
grep -n 'context' /opt/tomcat-gateway/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-gateway/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC154`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
