```bash
grep -n 'old_tomcat_opt' /opt/tomcat-ingest/conf/context.xml
sed -i 's|old_tomcat_opt|name="jdbc/ingestDS"|g' /opt/tomcat-ingest/conf/context.xml
grep -n 'context' /opt/tomcat-ingest/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-ingest/conf/context.xml` contained a drifted/misconfigured value (`old_tomcat_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
