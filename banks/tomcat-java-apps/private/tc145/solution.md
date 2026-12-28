```bash
grep -n 'LEGACY_DRIFT_TC145' /opt/tomcat-events/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC145|name="jdbc/eventsDS"|g' /opt/tomcat-events/conf/context.xml
grep -n 'context' /opt/tomcat-events/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-events/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC145`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
