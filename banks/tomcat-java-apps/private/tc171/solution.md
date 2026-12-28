```bash
grep -n 'LEGACY_DRIFT_TC171' /opt/tomcat-mail/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC171|name="jdbc/mailDS"|g' /opt/tomcat-mail/conf/context.xml
grep -n 'context' /opt/tomcat-mail/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-mail/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC171`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
