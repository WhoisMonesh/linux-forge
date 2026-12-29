```bash
grep -n 'old_tomcat_opt' /opt/tomcat-graphql/conf/context.xml
sed -i 's|old_tomcat_opt|name="jdbc/graphqlDS"|g' /opt/tomcat-graphql/conf/context.xml
grep -n 'context' /opt/tomcat-graphql/conf/context.xml
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-graphql/conf/context.xml` contained a drifted/misconfigured value (`old_tomcat_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
