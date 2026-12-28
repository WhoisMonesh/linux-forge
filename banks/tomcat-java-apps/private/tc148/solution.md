```bash
grep -n 'LEGACY_DRIFT_TC148' /opt/tomcat-files/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC148|name="jdbc/filesDS"|g' /opt/tomcat-files/conf/context.xml
grep -n 'context' /opt/tomcat-files/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-files/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC148`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
