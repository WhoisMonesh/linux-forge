```bash
grep -n 'LEGACY_DRIFT_TC180' /opt/tomcat-partner/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC180|name="jdbc/partnerDS"|g' /opt/tomcat-partner/conf/context.xml
grep -n 'context' /opt/tomcat-partner/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-partner/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC180`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
