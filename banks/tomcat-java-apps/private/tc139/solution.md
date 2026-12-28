```bash
grep -n 'LEGACY_DRIFT_TC139' /opt/tomcat-dashboard/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC139|name="jdbc/dashboardDS"|g' /opt/tomcat-dashboard/conf/context.xml
grep -n 'context' /opt/tomcat-dashboard/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-dashboard/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC139`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
