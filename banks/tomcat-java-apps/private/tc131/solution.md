```bash
grep -n 'LEGACY_DRIFT_TC131' /opt/tomcat-cart/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC131|name="jdbc/cartDS"|g' /opt/tomcat-cart/conf/context.xml
grep -n 'context' /opt/tomcat-cart/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-cart/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC131`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
