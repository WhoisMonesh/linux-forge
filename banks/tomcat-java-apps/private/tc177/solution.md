```bash
grep -n 'LEGACY_DRIFT_TC177' /opt/tomcat-notify/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC177|name="jdbc/notifyDS"|g' /opt/tomcat-notify/conf/context.xml
grep -n 'context' /opt/tomcat-notify/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-notify/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC177`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
