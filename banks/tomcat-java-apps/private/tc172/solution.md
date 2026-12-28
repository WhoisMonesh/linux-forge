```bash
grep -n 'LEGACY_DRIFT_TC172' /opt/tomcat-maps/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC172|name="jdbc/mapsDS"|g' /opt/tomcat-maps/conf/context.xml
grep -n 'context' /opt/tomcat-maps/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-maps/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC172`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
