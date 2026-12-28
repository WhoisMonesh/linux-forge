```bash
grep -n 'LEGACY_DRIFT_TC144' /opt/tomcat-erp/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC144|name="jdbc/erpDS"|g' /opt/tomcat-erp/conf/context.xml
grep -n 'context' /opt/tomcat-erp/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-erp/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC144`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
