```bash
grep -n 'LEGACY_DRIFT_TC127' /opt/tomcat-auth/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC127|name="jdbc/authDS"|g' /opt/tomcat-auth/conf/context.xml
grep -n 'context' /opt/tomcat-auth/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-auth/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC127`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
