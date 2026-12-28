```bash
grep -n 'LEGACY_DRIFT_TC176' /opt/tomcat-mobile/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC176|name="jdbc/mobileDS"|g' /opt/tomcat-mobile/conf/context.xml
grep -n 'context' /opt/tomcat-mobile/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-mobile/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC176`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
