```bash
grep -n 'LEGACY_DRIFT_TC151' /opt/tomcat-forms/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC151|name="jdbc/formsDS"|g' /opt/tomcat-forms/conf/context.xml
grep -n 'context' /opt/tomcat-forms/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-forms/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC151`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
