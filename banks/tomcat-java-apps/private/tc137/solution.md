```bash
grep -n 'LEGACY_DRIFT_TC137' /opt/tomcat-config/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC137|name="jdbc/configDS"|g' /opt/tomcat-config/conf/context.xml
grep -n 'context' /opt/tomcat-config/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-config/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC137`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
