```bash
grep -n 'LEGACY_DRIFT_TC124' /opt/tomcat-api/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC124|name="jdbc/apiDS"|g' /opt/tomcat-api/conf/context.xml
grep -n 'context' /opt/tomcat-api/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-api/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC124`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
