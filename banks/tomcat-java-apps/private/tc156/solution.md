```bash
grep -n 'LEGACY_DRIFT_TC156' /opt/tomcat-graphql/conf/context.xml
sed -i 's|LEGACY_DRIFT_TC156|name="jdbc/graphqlDS"|g' /opt/tomcat-graphql/conf/context.xml
grep -n 'context' /opt/tomcat-graphql/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-graphql/conf/context.xml` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC156`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
