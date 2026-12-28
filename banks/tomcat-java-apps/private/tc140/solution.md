```bash
grep -n 'LEGACY_DRIFT_TC140' /opt/tomcat-data/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC140|name="jdbc/dataDS"|g' /opt/tomcat-data/conf/context.xml
grep -n 'context' /opt/tomcat-data/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-data/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC140`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
