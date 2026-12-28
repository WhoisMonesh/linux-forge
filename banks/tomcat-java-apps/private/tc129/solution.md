```bash
grep -n 'LEGACY_DRIFT_TC129' /opt/tomcat-blog/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC129|name="jdbc/blogDS"|g' /opt/tomcat-blog/conf/context.xml
grep -n 'context' /opt/tomcat-blog/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-blog/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC129`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
