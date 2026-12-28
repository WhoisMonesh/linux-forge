```bash
grep -n 'LEGACY_DRIFT_TC136' /opt/tomcat-cms/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC136|name="jdbc/cmsDS"|g' /opt/tomcat-cms/conf/context.xml
grep -n 'context' /opt/tomcat-cms/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-cms/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC136`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
