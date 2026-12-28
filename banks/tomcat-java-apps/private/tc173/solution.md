```bash
grep -n 'LEGACY_DRIFT_TC173' /opt/tomcat-media/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC173|name="jdbc/mediaDS"|g' /opt/tomcat-media/conf/context.xml
grep -n 'context' /opt/tomcat-media/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-media/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC173`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
