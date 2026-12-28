```bash
grep -n 'LEGACY_DRIFT_TC179' /opt/tomcat-orders/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC179|name="jdbc/ordersDS"|g' /opt/tomcat-orders/conf/context.xml
grep -n 'context' /opt/tomcat-orders/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-orders/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC179`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
