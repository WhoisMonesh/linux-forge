```bash
grep -n 'LEGACY_DRIFT_TC152' /opt/tomcat-forum/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC152|name="jdbc/forumDS"|g' /opt/tomcat-forum/conf/context.xml
grep -n 'context' /opt/tomcat-forum/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-forum/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC152`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
