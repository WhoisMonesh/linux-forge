```bash
grep -n 'LEGACY_DRIFT_TC170' /opt/tomcat-loyalty/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC170|name="jdbc/loyaltyDS"|g' /opt/tomcat-loyalty/conf/context.xml
grep -n 'context' /opt/tomcat-loyalty/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-loyalty/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC170`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
