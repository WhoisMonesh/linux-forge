```bash
grep -n 'LEGACY_DRIFT_TC142' /opt/tomcat-downloads/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC142|name="jdbc/downloadsDS"|g' /opt/tomcat-downloads/conf/context.xml
grep -n 'context' /opt/tomcat-downloads/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-downloads/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC142`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
