```bash
grep -n 'old_tomcat_opt' /opt/tomcat-email/conf/context.xml
sed -i 's|old_tomcat_opt|name="jdbc/emailDS"|g' /opt/tomcat-email/conf/context.xml
grep -n 'context' /opt/tomcat-email/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-email/conf/context.xml` contained a drifted/misconfigured value (`old_tomcat_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
