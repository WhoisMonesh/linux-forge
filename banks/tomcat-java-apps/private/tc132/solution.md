```bash
grep -n 'LEGACY_DRIFT_TC132' /opt/tomcat-catalog/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC132|name="jdbc/catalogDS"|g' /opt/tomcat-catalog/conf/context.xml
grep -n 'context' /opt/tomcat-catalog/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-catalog/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC132`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
