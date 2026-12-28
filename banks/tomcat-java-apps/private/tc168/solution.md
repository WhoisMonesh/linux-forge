```bash
grep -n 'LEGACY_DRIFT_TC168' /opt/tomcat-legal/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC168|name="jdbc/legalDS"|g' /opt/tomcat-legal/conf/context.xml
grep -n 'context' /opt/tomcat-legal/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-legal/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC168`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
