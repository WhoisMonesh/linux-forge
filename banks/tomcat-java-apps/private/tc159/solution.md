```bash
grep -n 'LEGACY_DRIFT_TC159' /opt/tomcat-hr/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC159|name="jdbc/hrDS"|g' /opt/tomcat-hr/conf/context.xml
grep -n 'context' /opt/tomcat-hr/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-hr/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC159`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
