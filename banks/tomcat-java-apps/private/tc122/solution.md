```bash
grep -n 'LEGACY_DRIFT_TC122' /opt/tomcat-admin/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC122|name="jdbc/adminDS"|g' /opt/tomcat-admin/conf/context.xml
grep -n 'context' /opt/tomcat-admin/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-admin/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC122`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
