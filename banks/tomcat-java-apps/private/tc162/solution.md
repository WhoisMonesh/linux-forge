```bash
grep -n 'LEGACY_DRIFT_TC162' /opt/tomcat-ingest/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC162|name="jdbc/ingestDS"|g' /opt/tomcat-ingest/conf/context.xml
grep -n 'context' /opt/tomcat-ingest/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-ingest/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC162`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
