```bash
grep -n 'old_tomcat_opt' /opt/tomcat-assets/conf/context.xml
sed -i 's|old_tomcat_opt|name="jdbc/assetsDS"|g' /opt/tomcat-assets/conf/context.xml
grep -n 'context' /opt/tomcat-assets/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-assets/conf/context.xml` contained a drifted/misconfigured value (`old_tomcat_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
