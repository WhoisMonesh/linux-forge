```bash
mkdir -p /opt/tomcat-graphql/conf
cat <<'EOF' > /opt/tomcat-graphql/conf/context.xml
<Context>
  <Resource name="jdbc/graphqlDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/graphql" />
</Context>
EOF
```
