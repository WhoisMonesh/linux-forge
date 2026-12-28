```bash
grep -n 'LEGACY_DRIFT_TC147' /opt/tomcat-feed/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC147|name="jdbc/feedDS"|g' /opt/tomcat-feed/conf/context.xml
grep -n 'context' /opt/tomcat-feed/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-feed/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC147`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
