```bash
grep -n 'LEGACY_DRIFT_TC138' /opt/tomcat-crm/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC138|name="jdbc/crmDS"|g' /opt/tomcat-crm/conf/context.xml
grep -n 'context' /opt/tomcat-crm/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-crm/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC138`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
