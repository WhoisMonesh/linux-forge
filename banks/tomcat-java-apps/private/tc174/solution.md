```bash
grep -n 'old_tomcat_opt' /opt/tomcat-members/conf/context.xml
sed -i 's|old_tomcat_opt|name="jdbc/membersDS"|g' /opt/tomcat-members/conf/context.xml
grep -n 'context' /opt/tomcat-members/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-members/conf/context.xml` contained a drifted/misconfigured value (`old_tomcat_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
