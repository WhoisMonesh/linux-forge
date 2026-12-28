```bash
grep -n 'LEGACY_DRIFT_TC158' /opt/tomcat-helpdesk/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC158|name="jdbc/helpdeskDS"|g' /opt/tomcat-helpdesk/conf/context.xml
grep -n 'context' /opt/tomcat-helpdesk/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-helpdesk/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC158`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
