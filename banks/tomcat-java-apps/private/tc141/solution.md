```bash
mkdir -p /opt/tomcat-docs/conf
cat <<'EOF' > /opt/tomcat-docs/conf/context.xml
<Context>
  <Resource name="jdbc/docsDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/docs" />
</Context>
EOF
```
