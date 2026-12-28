```bash
grep -n 'LEGACY_DRIFT_TC161' /opt/tomcat-images/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC161|name="jdbc/imagesDS"|g' /opt/tomcat-images/conf/context.xml
grep -n 'context' /opt/tomcat-images/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-images/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC161`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
