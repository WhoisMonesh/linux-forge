```bash
grep -n 'LEGACY_DRIFT_TC174' /opt/tomcat-members/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC174|name="jdbc/membersDS"|g' /opt/tomcat-members/conf/context.xml
grep -n 'context' /opt/tomcat-members/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-members/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC174`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
