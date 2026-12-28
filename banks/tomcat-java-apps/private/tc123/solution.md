```bash
grep -n 'LEGACY_DRIFT_TC123' /opt/tomcat-analytics/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC123|name="jdbc/analyticsDS"|g' /opt/tomcat-analytics/conf/context.xml
grep -n 'context' /opt/tomcat-analytics/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-analytics/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC123`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
