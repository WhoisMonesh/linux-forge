```bash
grep -n 'old_tomcat_opt' /opt/tomcat-kiosk/conf/context.xml
sed -i 's|old_tomcat_opt|name="jdbc/kioskDS"|g' /opt/tomcat-kiosk/conf/context.xml
grep -n 'context' /opt/tomcat-kiosk/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-kiosk/conf/context.xml` contained a drifted/misconfigured value (`old_tomcat_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
