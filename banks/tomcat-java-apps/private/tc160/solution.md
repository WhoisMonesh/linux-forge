```bash
grep -n 'LEGACY_DRIFT_TC160' /opt/tomcat-identity/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC160|name="jdbc/identityDS"|g' /opt/tomcat-identity/conf/context.xml
grep -n 'context' /opt/tomcat-identity/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-identity/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC160`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
