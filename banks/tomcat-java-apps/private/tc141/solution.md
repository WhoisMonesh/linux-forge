```bash
grep -n 'LEGACY_DRIFT_TC141' /opt/tomcat-docs/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC141|name="jdbc/docsDS"|g' /opt/tomcat-docs/conf/context.xml
grep -n 'context' /opt/tomcat-docs/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-docs/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC141`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
