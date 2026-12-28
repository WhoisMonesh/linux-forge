```bash
grep -n 'LEGACY_DRIFT_TC149' /opt/tomcat-finance/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC149|name="jdbc/financeDS"|g' /opt/tomcat-finance/conf/context.xml
grep -n 'context' /opt/tomcat-finance/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-finance/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC149`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
