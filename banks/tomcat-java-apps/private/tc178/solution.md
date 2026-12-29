```bash
grep -n 'old_tomcat_opt' /opt/tomcat-oauth/conf/context.xml
sed -i 's|old_tomcat_opt|name="jdbc/oauthDS"|g' /opt/tomcat-oauth/conf/context.xml
grep -n 'context' /opt/tomcat-oauth/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-oauth/conf/context.xml` contained a drifted/misconfigured value (`old_tomcat_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
