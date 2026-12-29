```bash
grep -n 'old_tomcat_opt' /opt/tomcat-inventory/conf/context.xml
sed -i 's|old_tomcat_opt|name="jdbc/inventoryDS"|g' /opt/tomcat-inventory/conf/context.xml
grep -n 'context' /opt/tomcat-inventory/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-inventory/conf/context.xml` contained a drifted/misconfigured value (`old_tomcat_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
