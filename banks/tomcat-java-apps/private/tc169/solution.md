```bash
grep -n 'LEGACY_DRIFT_TC169' /opt/tomcat-links/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC169|name="jdbc/linksDS"|g' /opt/tomcat-links/conf/context.xml
grep -n 'context' /opt/tomcat-links/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-links/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC169`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
