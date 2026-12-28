```bash
grep -n 'LEGACY_DRIFT_TC175' /opt/tomcat-metrics/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC175|name="jdbc/metricsDS"|g' /opt/tomcat-metrics/conf/context.xml
grep -n 'context' /opt/tomcat-metrics/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-metrics/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC175`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
