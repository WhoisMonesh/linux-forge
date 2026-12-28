```bash
grep -n 'LEGACY_DRIFT_TC134' /opt/tomcat-chat/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC134|name="jdbc/chatDS"|g' /opt/tomcat-chat/conf/context.xml
grep -n 'context' /opt/tomcat-chat/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-chat/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC134`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
