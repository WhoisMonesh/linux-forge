```bash
grep -n 'LEGACY_DRIFT_TC128' /opt/tomcat-billing/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC128|name="jdbc/billingDS"|g' /opt/tomcat-billing/conf/context.xml
grep -n 'context' /opt/tomcat-billing/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-billing/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC128`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
