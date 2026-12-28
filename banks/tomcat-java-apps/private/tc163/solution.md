```bash
grep -n 'LEGACY_DRIFT_TC163' /opt/tomcat-inventory/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC163|name="jdbc/inventoryDS"|g' /opt/tomcat-inventory/conf/context.xml
grep -n 'context' /opt/tomcat-inventory/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-inventory/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC163`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
