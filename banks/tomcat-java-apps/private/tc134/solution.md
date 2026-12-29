```bash
grep -n 'old_tomcat_opt' /opt/tomcat-chat/conf/context.xml
sed -i 's|old_tomcat_opt|name="jdbc/chatDS"|g' /opt/tomcat-chat/conf/context.xml
grep -n 'context' /opt/tomcat-chat/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-chat/conf/context.xml` contained a drifted/misconfigured value (`old_tomcat_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
